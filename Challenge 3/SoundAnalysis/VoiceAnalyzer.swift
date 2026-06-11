//
//  VoiceAnalyzer.swift
//  Challenge 3
//
//  Created by 이서연 on 6/11/26.
//

import Foundation

struct VoiceSimilarityOutput {
    let artistNames: [String]
    let reliabilities: [Int]
}

final class VoiceSimilarityAnalyzer {
    private let preprocessor = AudioPreprocessor()
    private let classifier = SoundClassificationAnalyzer()

    func analyzeMergedRecording() async throws -> VoiceSimilarityOutput {
        let mergedRecordingURL = FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("merged_recording.wav")

        return try await analyze(wavURL: mergedRecordingURL)
    }
    
    func analyze(wavURL: URL) async throws -> VoiceSimilarityOutput {
        let preprocessedURL = try await preprocessor.preprocessAudioFile(at: wavURL)
        let analysis = try await classifier.classifyAudioFile(at: preprocessedURL)
        let topScores = analysis.averageScores.prefix(3)

        return VoiceSimilarityOutput(
            artistNames: topScores.map { $0.label },
            reliabilities: topScores.map { Int(round($0.confidence * 100)) }
        )
    }
}
