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
    var currentStageWords: [String] = []
    
    // MARK: - Computed Properties
    
    /// 현재 단계의 모든 단어를 매칭했는가
    var isCurrentStageComplete: Bool {
        currentIndex == currentStageWords.count - 1
    }
    
    /// 마지막 단계인가
  //  var isLastStage: Bool {
  //      currentStageIndex == targetStages.count - 1
  //  }
  // RecordingViewModel에서 판단하는 걸로 넘어감
    
    
    // MARK: - Public Methods
    
    /// 인식된 텍스트와 targetWords를 앞에서부터 순서대로 매칭

    func checkMatching(recognizedText: String) -> Int {
        
        // 내가 말한 텍스트 → 공백 제거 (음성인식이 띄어쓰기를 틀릴 수 있어서)
        let cleanedRecognized = recognizedText
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "\n", with: "")

        // 목표 단어 → 공백 제거 (targetStages에 혹시 공백이 섞여 있을 수 있어서)
        let words = currentStageWords
        //var accumulatedText = ""
        var matchedIndex = -1
        
        for (index, word) in words.enumerated() {
                let cleanedWord = word.replacingOccurrences(of: " ", with: "")
                
                // 각 단어 음절 중 몇 개가 인식 텍스트에 포함되는지 확인
                let wordChars = Array(cleanedWord)
                let recognizedChars = Array(cleanedRecognized)
                let threshold = max(1, Int(ceil(Double(wordChars.count) * 0.5)))
                let matchCount = wordChars.filter { recognizedChars.contains($0) }.count
                
                if matchCount >= threshold {
                    matchedIndex = index
                } else {
                    break
                }
            }
            return matchedIndex
    }
    
    /// 다음 단계로 이동
    func goToNextStage() {
       // guard !isLastStage else { return }
        // RecordingViewModel에서 판단하는 걸로 넘어감
        currentStageIndex += 1
        currentIndex = -1
    }
}
