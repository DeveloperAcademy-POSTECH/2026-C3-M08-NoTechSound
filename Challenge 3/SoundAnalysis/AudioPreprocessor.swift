//
//  AudioPreprocessor.swift
//  Notech_analysis
//
//  Created by OpenAI on 6/9/26.
//

import Foundation
@preconcurrency import AVFoundation

enum AudioPreprocessorError: Error {
    case cannotCreateConverter
    case cannotCreateBuffer
    case cannotAccessSamples
}

private enum AudioVolumeConstants {
    nonisolated static let targetRMSDBFS = -23.0
    nonisolated static let peakCeilingDBFS = -2.0

    nonisolated static var targetRMS: Float {
        Float(pow(10.0, targetRMSDBFS / 20.0))
    }

    nonisolated static var peakCeiling: Float {
        Float(pow(10.0, peakCeilingDBFS / 20.0))
    }
}

private enum AudioSilenceTrimConstants {
    nonisolated static let thresholdDBFS = -45.0
    nonisolated static let windowDuration = 0.02
    nonisolated static let paddingDuration = 0.1

    nonisolated static var threshold: Float {
        Float(pow(10.0, thresholdDBFS / 20.0))
    }
}

final class AudioPreprocessor {
    nonisolated func preprocessAudioFile(at inputURL: URL) async throws -> URL {
        try await Task.detached(priority: .userInitiated) {
            try Self.preprocessAudioFileSynchronously(at: inputURL)
        }.value
    }

    nonisolated private static func preprocessAudioFileSynchronously(at inputURL: URL) throws -> URL {
        let outputURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("notech-preprocessed-\(UUID().uuidString)")
            .appendingPathExtension("m4a")

        let inputFile = try AVAudioFile(forReading: inputURL)
        let inputFormat = inputFile.processingFormat
        let outputFormat = AVAudioFormat(
            commonFormat: .pcmFormatFloat32,
            sampleRate: 16_000,
            channels: 1,
            interleaved: false
        )!

        guard let inputBuffer = AVAudioPCMBuffer(
            pcmFormat: inputFormat,
            frameCapacity: AVAudioFrameCount(inputFile.length)
        ) else {
            throw AudioPreprocessorError.cannotCreateBuffer
        }
        try inputFile.read(into: inputBuffer)

        let frameRatio = outputFormat.sampleRate / inputFormat.sampleRate
        let outputFrameCapacity = AVAudioFrameCount(Double(inputBuffer.frameLength) * frameRatio) + 1_024

        guard let outputBuffer = AVAudioPCMBuffer(
            pcmFormat: outputFormat,
            frameCapacity: outputFrameCapacity
        ) else {
            throw AudioPreprocessorError.cannotCreateBuffer
        }

        guard let converter = AVAudioConverter(from: inputFormat, to: outputFormat) else {
            throw AudioPreprocessorError.cannotCreateConverter
        }

        var didProvideInput = false
        var conversionError: NSError?
        converter.convert(to: outputBuffer, error: &conversionError) { _, status in
            if didProvideInput {
                status.pointee = .noDataNow
                return nil
            }

            didProvideInput = true
            status.pointee = .haveData
            return inputBuffer
        }

        if let conversionError {
            throw conversionError
        }

        let trimmedBuffer = try trimLeadingAndTrailingSilence(from: outputBuffer)
        try normalizeVolume(to: trimmedBuffer)

        let outputFile = try AVAudioFile(
            forWriting: outputURL,
            settings: [
                AVFormatIDKey: kAudioFormatMPEG4AAC,
                AVSampleRateKey: 16_000,
                AVNumberOfChannelsKey: 1
            ]
        )
        try outputFile.write(from: trimmedBuffer)

        return outputURL
    }

    nonisolated private static func trimLeadingAndTrailingSilence(from buffer: AVAudioPCMBuffer) throws -> AVAudioPCMBuffer {
        guard let channelData = buffer.floatChannelData else {
            throw AudioPreprocessorError.cannotAccessSamples
        }

        let channelCount = Int(buffer.format.channelCount)
        let frameLength = Int(buffer.frameLength)
        guard channelCount > 0, frameLength > 0 else {
            return buffer
        }

        let sampleRate = buffer.format.sampleRate
        let windowFrameCount = max(1, Int(sampleRate * AudioSilenceTrimConstants.windowDuration))
        let paddingFrameCount = Int(sampleRate * AudioSilenceTrimConstants.paddingDuration)

        func rms(startFrame: Int, endFrame: Int) -> Float {
            var sumSquares = 0.0
            var sampleCount = 0

            for channelIndex in 0..<channelCount {
                let samples = channelData[channelIndex]

                for frameIndex in startFrame..<endFrame {
                    let sample = samples[frameIndex]
                    sumSquares += Double(sample * sample)
                }

                sampleCount += endFrame - startFrame
            }

            guard sampleCount > 0 else {
                return 0
            }

            return Float(sqrt(sumSquares / Double(sampleCount)))
        }

        var firstSoundFrame: Int?
        var windowStart = 0
        while windowStart < frameLength {
            let windowEnd = min(windowStart + windowFrameCount, frameLength)
            if rms(startFrame: windowStart, endFrame: windowEnd) >= AudioSilenceTrimConstants.threshold {
                firstSoundFrame = windowStart
                break
            }
            windowStart += windowFrameCount
        }

        guard let firstSoundFrame else {
            return buffer
        }

        var lastSoundFrame = frameLength
        windowStart = max(0, frameLength - windowFrameCount)
        while windowStart > 0 {
            let windowEnd = min(windowStart + windowFrameCount, frameLength)
            if rms(startFrame: windowStart, endFrame: windowEnd) >= AudioSilenceTrimConstants.threshold {
                lastSoundFrame = windowEnd
                break
            }
            windowStart = max(0, windowStart - windowFrameCount)
        }

        let trimStart = max(0, firstSoundFrame - paddingFrameCount)
        let trimEnd = min(frameLength, lastSoundFrame + paddingFrameCount)
        let trimmedFrameLength = trimEnd - trimStart
        guard trimmedFrameLength > 0, trimmedFrameLength < frameLength else {
            return buffer
        }

        guard let trimmedBuffer = AVAudioPCMBuffer(
            pcmFormat: buffer.format,
            frameCapacity: AVAudioFrameCount(trimmedFrameLength)
        ) else {
            throw AudioPreprocessorError.cannotCreateBuffer
        }

        trimmedBuffer.frameLength = AVAudioFrameCount(trimmedFrameLength)
        guard let trimmedChannelData = trimmedBuffer.floatChannelData else {
            throw AudioPreprocessorError.cannotAccessSamples
        }

        for channelIndex in 0..<channelCount {
            let sourceSamples = channelData[channelIndex]
            let targetSamples = trimmedChannelData[channelIndex]

            for frameIndex in 0..<trimmedFrameLength {
                targetSamples[frameIndex] = sourceSamples[trimStart + frameIndex]
            }
        }

        return trimmedBuffer
    }

    nonisolated private static func normalizeVolume(to buffer: AVAudioPCMBuffer) throws {
        guard let channelData = buffer.floatChannelData else {
            throw AudioPreprocessorError.cannotAccessSamples
        }

        let channelCount = Int(buffer.format.channelCount)
        let frameLength = Int(buffer.frameLength)
        guard channelCount > 0, frameLength > 0 else {
            return
        }

        var sumSquares = 0.0
        var peak: Float = 0
        var sampleCount = 0

        for channelIndex in 0..<channelCount {
            let samples = channelData[channelIndex]

            for frameIndex in 0..<frameLength {
                let sample = samples[frameIndex]
                sumSquares += Double(sample * sample)
                peak = max(peak, abs(sample))
            }

            sampleCount += frameLength
        }

        guard sampleCount > 0, peak > 0 else {
            return
        }

        let rms = sqrt(sumSquares / Double(sampleCount))
        guard rms > 0 else {
            return
        }

        var gain = AudioVolumeConstants.targetRMS / Float(rms)
        if peak * gain > AudioVolumeConstants.peakCeiling {
            gain = AudioVolumeConstants.peakCeiling / peak
        }

        for channelIndex in 0..<channelCount {
            let samples = channelData[channelIndex]

            for frameIndex in 0..<frameLength {
                let sample = samples[frameIndex] * gain
                samples[frameIndex] = min(
                    max(sample, -AudioVolumeConstants.peakCeiling),
                    AudioVolumeConstants.peakCeiling
                )
            }
        }
    }
}
