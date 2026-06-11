//
//  SoundClassifier.swift
//  Notech_analysis
//
//  Created by OpenAI on 6/8/26.
//

import AVFoundation
import CoreML
import Foundation
import SoundAnalysis

struct SoundClassificationScore: Identifiable {
    let label: String
    let confidence: Double

    var id: String { label }
    var percentage: Double { confidence * 100 }
}

struct SoundClassificationWindowResult: Identifiable {
    let index: Int
    let startTime: Double
    let endTime: Double
    let scores: [SoundClassificationScore]

    var id: Int { index }
}

struct SoundClassificationAnalysis {
    let windows: [SoundClassificationWindowResult]

    var averageScores: [SoundClassificationScore] {
        var sums: [String: Double] = [:]

        for window in windows {
            for score in window.scores {
                sums[score.label, default: 0] += score.confidence
            }
        }

        return sums
            .map { label, sum in
                SoundClassificationScore(label: label, confidence: sum / Double(windows.count))
            }
            .sorted { lhs, rhs in
                lhs.confidence > rhs.confidence
            }
    }
}

final class SoundClassificationAnalyzer {
    nonisolated func classifyAudioFile(at audioURL: URL) async throws -> SoundClassificationAnalysis {
        try await Task.detached(priority: .userInitiated) {
            try Self.classifyAudioFileSynchronously(at: audioURL)
        }.value
    }

    nonisolated private static func classifyAudioFileSynchronously(at audioURL: URL) throws -> SoundClassificationAnalysis {
        let modelURL = Bundle.main.url(forResource: "Notech_010_peoplechanged_12", withExtension: "mlmodelc")!
        let model = try MLModel(contentsOf: modelURL)
        let request = try SNClassifySoundRequest(mlModel: model)
        request.windowDuration = CMTimeMakeWithSeconds(5.0, preferredTimescale: 48_000)
        request.overlapFactor = 0.8

        let observer = SoundClassificationObserver()
        let analyzer = try SNAudioFileAnalyzer(url: audioURL)
        try analyzer.add(request, withObserver: observer)
        analyzer.analyze()

        return SoundClassificationAnalysis(windows: observer.windows)
    }
}

private final class SoundClassificationObserver: NSObject, SNResultsObserving {
    nonisolated(unsafe) private(set) var windows: [SoundClassificationWindowResult] = []

    nonisolated override init() {
        super.init()
    }

    nonisolated func request(_ request: SNRequest, didProduce result: SNResult) {
        guard let result = result as? SNClassificationResult else {
            return
        }

        let startTime = CMTimeGetSeconds(result.timeRange.start)
        let endTime = startTime + CMTimeGetSeconds(result.timeRange.duration)
        let scores = result.classifications.map { classification in
            SoundClassificationScore(
                label: classification.identifier,
                confidence: classification.confidence
            )
        }

        windows.append(
            SoundClassificationWindowResult(
                index: windows.count + 1,
                startTime: startTime,
                endTime: endTime,
                scores: scores
            )
        )
    }

    nonisolated func request(_ request: SNRequest, didFailWithError error: Error) {}
    nonisolated func requestDidComplete(_ request: SNRequest) {}
}
