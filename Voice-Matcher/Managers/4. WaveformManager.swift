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
    // 화면에 표시할 막대 개수 (고정값)
    
    var audioSamples: [Float] = Array(repeating: 0.0, count: 50)
    // 막대 높이 각 데이터 목록 (소리 크기 0.0~1.0)


    
    // MARK: - Public Methods
    
    /// 버퍼에서 진폭 계산 후 샘플 저장
    func process(buffer: AVAudioPCMBuffer) {
        guard let channelData = buffer.floatChannelData?[0] else { return }
        let frameLength = Int(buffer.frameLength)
        // buffer 안의 소리 데이터 개수
        
        let rms = sqrt((0..<frameLength).map { channelData[$0] * channelData[$0] }.reduce(0, +) / Float(frameLength))
        // rms: 소리 데이터 전체를 압축하는 공식 (제곱 -> 합 -> 평균 -> 제곱근)
        // root mean squre --> 양수 음수가 섞인 소리 데이터에서 진짜 크기를 구하는 수학 공식
        // 원래 있던 공식을 코드로 옮긴 것
        
        
        audioSamples.removeFirst()  // 가장 오래된 막대 데이터 제거
        audioSamples.append(rms)    // 새로운 소리 크기 추가
        // 항상 50개를 유지하면서 새 소리가 왼쪽에서 오른쪽으로 흘러가는 것처럼 보이게 하는 것.
        // 막대의 각각의 값은 모두 buffer가 rms 처리 된거
        
    }
    
    /// 샘플 초기화 모든 막대를 0으로
    func reset() {
        audioSamples = Array(repeating: 0.0, count: barCount)
    }
}
