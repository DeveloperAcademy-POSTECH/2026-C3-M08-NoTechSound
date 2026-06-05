//
//  4. WaveformManager.swift
//  Voice-Matcher
//
//  Created by Jess on 6/4/26.
//


import Foundation
import AVFoundation

@MainActor
@Observable
class WaveformManager {
    
    // MARK: - Properties
    private let barCount: Int = 50
    var audioSamples: [Float] = []
    
    
    init() {
        audioSamples = Array(repeating: 0.0, count: 50)
    }
    // MARK: - Public Methods
    
    /// 버퍼에서 진폭 계산 후 샘플 저장
    func process(buffer: AVAudioPCMBuffer) {
        guard let channelData = buffer.floatChannelData?[0] else { return }
        let frameLength = Int(buffer.frameLength)
        let rms = sqrt((0..<frameLength).map { channelData[$0] * channelData[$0] }.reduce(0, +) / Float(frameLength))
        
            audioSamples.removeFirst()
            audioSamples.append(rms)

    }
    
    /// 샘플 초기화
    func reset() {
        audioSamples = Array(repeating: 0.0, count: barCount)
    }
}
