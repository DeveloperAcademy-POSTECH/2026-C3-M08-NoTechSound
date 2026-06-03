//
//  MatchingManager.swift
//  Voice-Matcher
//
//  Created by Jess on 6/3/26.
//

import Foundation
import Combine

@MainActor
class MatchingManager: ObservableObject {
    
    // MARK: - Published Properties
    @Published var currentIndex: Int = -1           // 현재 단계에서 매칭된 마지막 단어 인덱스
    @Published var currentStageIndex: Int = 0       // 현재 진행 중인 단계 (0부터 시작)
    
    // MARK: - Target Words
    let targetStages: [[String]] = [
        //1단계
        ["안녕", "하세요"],
        //2단계
        ["만나서", "반가워요"],
        //3단계
        // ["안녕", "하세요"],
        //4단계
        // ["만나서", "반가워요"]
    ]
    
    // MARK: - Computed Properties
    
    /// 현재 단계의 모든 단어를 매칭했는가
    var isCurrentStageComplete: Bool {
        currentIndex == targetStages[currentStageIndex].count - 1
    }
    
    /// 마지막 단계인가
    var isLastStage: Bool {
        currentStageIndex == targetStages.count - 1
    }
    
    // MARK: - Public Methods
    
    /// 인식된 텍스트와 targetWords를 앞에서부터 순서대로 매칭
    /// 띄어쓰기 오류를 허용하기 위해 공백 제거 후 비교 :: 산 토끼 = 산토끼
    func checkMatching(recognizedText: String) -> Int {
        let cleanedRecognized = recognizedText
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "\n", with: "")
        
        let currentStageWords = targetStages[currentStageIndex]
        var cumulativeTarget = ""
        var matchedIndex = -1
        
        for (index, word) in currentStageWords.enumerated() {
            let cleanedWord = word.replacingOccurrences(of: " ", with: "")
            cumulativeTarget += cleanedWord
            
            if cleanedRecognized.contains(cumulativeTarget) {
                matchedIndex = index
            } else {
                break
            }
        }
        
        return matchedIndex
    }
    
    /// 다음 단계로 이동
    func goToNextStage() {
        guard !isLastStage else { return }
        currentStageIndex += 1
        currentIndex = -1
    }
    
    /// 현재 단계 초기화
    func resetCurrentStage() {
        currentIndex = -1
    }
}
