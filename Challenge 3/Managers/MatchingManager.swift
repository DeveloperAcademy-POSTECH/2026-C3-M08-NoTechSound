//
//  MatchingManager.swift
//  Voice-Matcher
//
//  Created by Jess on 6/3/26.
//

import Foundation

@MainActor
@Observable
class MatchingManager {
    
    // MARK: - Published Properties
    var currentIndex: Int = -1           // 현재 단계에서 매칭된 마지막 단어 인덱스
    var currentStageIndex: Int = 0       // 현재 진행 중인 단계 (0부터 시작)
    
    // MARK: - Target Words
    let targetStages: [[String]] = [
        // 1단계
        ["커피를", "너무", "많이", "마셨나봐요", "심장이", "막", "두근대고"],
        // 2단계
        ["네가", "없는", "거리에는", "내가", "할", "일이", "없어서"],
        // 3단계
        ["그대여", "아무", "걱정", "하지", "말아요"],
        // 4단계
        ["많은", "날이", "지나고", "나의", "마음", "지쳐갈", "때"],
        // 5단계
        ["좋았던", "날들과", "흩어진", "날들이", "생각나"]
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

    func checkMatching(recognizedText: String) -> Int {
        
        // 내가 말한 텍스트 → 공백 제거 (음성인식이 띄어쓰기를 틀릴 수 있어서)
        let cleanedRecognized = recognizedText
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "\n", with: "")

        // 목표 단어 → 공백 제거 (targetStages에 혹시 공백이 섞여 있을 수 있어서)
        let currentStageWords = targetStages[currentStageIndex]
        var accumulatedText = ""
        var matchedIndex = -1
        
        for (index, word) in currentStageWords.enumerated() {
            let cleanedWord = word.replacingOccurrences(of: " ", with: "")
            accumulatedText += cleanedWord
            
            if cleanedRecognized.contains(accumulatedText) {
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
}
