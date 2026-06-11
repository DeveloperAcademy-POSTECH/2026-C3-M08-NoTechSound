import Observation
import Foundation

import Speech       // 음성인식 권한이 허용되었는지 확인하기 위해
import AVFoundation // 마이크 권한이 허용되었는지 확인하기 위해

@Observable
class RecordingViewModel {
    var speechMatcher = SpeechMatcherManager()

    init() {
        // 무음 감지 시 녹음 상태 초기화 및 isSilenceDetected 활성화
        speechMatcher.recordingManager.onSilenceDetected = {
            Task { @MainActor in
                self.isSilenceDetected = true  // 무음 감지 상태
                self.recordStarted = false // 녹음 중지
            }
        }
        
        // 추가: 매칭 인덱스 업데이트 콜백
        // 녹음 중 실시간으로 매칭된 단어 인덱스가 업데이트될 때마다, 현재 문장의 matchedWordIndex를 갱신
        speechMatcher.onMatchingUpdated = { matchedIndex in
            Task { @MainActor in
                self.sentences[self.currentIndex].matchedWordIndex = matchedIndex
            }
        }
        
        speechMatcher.onStageComplete = {
            Task { @MainActor in
                self.stopRecording()  // 마지막 단어가 입력되면 녹음 완료 버튼과 동일한 동작
            }
        }
        
    }
    
    
    var sentences: [RecordableSentence] = [
        RecordableSentence(
                displaySentence: "커피를 너무 많이 마셨나봐요\n심장이 막 두근대고",
                displayWords: [
                    ["커피를", "너무", "많이", "마셨나봐요"],
                    ["심장이", "막", "두근대고"]
                ],
                recognitionWords: ["커피를", "너무", "많이", "마셨나봐요", "심장이", "막", "두근대고"]
            ),
            RecordableSentence(
                displaySentence: "네가 없는 거리에는\n내가 할 일이 없어서",
                displayWords: [
                    ["네가", "없는", "거리에는"],
                    ["내가", "할", "일이", "없어서"]
                ],
                recognitionWords: ["네가", "없는", "거리에는", "내가", "할", "일이", "없어서"]
            ),
            RecordableSentence(
                displaySentence: "그대여 아무 걱정 하지 말아요",
                displayWords: [
                    ["그대여", "아무", "걱정", "하지", "말아요"]
                ],
                recognitionWords: ["그대여", "아무", "걱정", "하지", "말아요"]
            ),
            RecordableSentence(
                displaySentence: "많은 날이 지나고\n나의 마음 지쳐갈 때",
                displayWords: [
                    ["많은", "날이", "지나고"],
                    ["나의", "마음", "지쳐갈", "때"]
                ],
                recognitionWords: ["많은", "날이", "지나고", "나의", "마음", "지쳐갈", "때"]
            ),
            RecordableSentence(
                displaySentence: "좋았던 날들과\n흩어진 날들이 생각나",
                displayWords: [
                    ["좋았던", "날들과"],
                    ["흩어진", "날들이", "생각나"]
                ],
                recognitionWords: ["좋았던", "날들과", "흩어진", "날들이", "생각나"]
            )
    ]
    
    var koreanCountStrings: [String] = ["첫", "두", "세", "네", "다섯", "여섯", "일곱", "여덟", "아홉", "열"]
    
    var currentIndex: Int = 0
    var canMoveTo: Int {
        var count: Int = 0
        for i in 0..<sentences.count {
            if sentences[i].isRecorded {
                count += 1
            }
        }
        return count
    }
    var totalCount: Int { sentences.count }
    var currentSentence: RecordableSentence { sentences[currentIndex] }
    var currentKoreanCountString: String { koreanCountStrings[currentIndex] }
    var isLastSentence: Bool { currentIndex == totalCount - 1 }
    var isRecorded: Bool { sentences[currentIndex].isRecorded }
    var recordStarted: Bool = false
    var recordPending: Bool = false
    var isPlaying: Bool = false

    var showPermissionDeniedAlert: Bool = false   // 권한 없을 때 Alert 표시 여부
    var isSilenceDetected: Bool = false     // 10초 이상 침묵 감지 여부

    
    
    enum IndicatorStatus {
        case recording, completed, pending
    }
    
    func getStatus(at index: Int) -> IndicatorStatus {
        if recordStarted {
            return .recording
        } else if isRecorded {
            return .completed
        } else {
            return .pending
        }
    }
    
    func highlightSentence(at index: Int) {
        for i in 0..<sentences.count {
            sentences[i].isHighlighted = (i == index)
        }
    }
    
    func startRecording() {
        // print("녹음 시작")
        Task { @MainActor in    // 권한 확인 후 없으면 설정으로 이동하는 Alert
            
            let speechGranted = await withCheckedContinuation { continuation in
                SFSpeechRecognizer.requestAuthorization { status in
                    continuation.resume(returning: status == .authorized)
                }
            }
            
            let micGranted = await AVAudioApplication.requestRecordPermission()
            
            
            if speechGranted && micGranted {
                recordStarted = true
                sentences[currentIndex].isHighlighted = true
                
                speechMatcher.matchingManager.currentStageWords = sentences[currentIndex].recognitionWords
                // 현재 단계 매칭 단어 주입

                speechMatcher.startRecording()
            } else {
                print("권한 없음 - speech: \(speechGranted), mic: \(micGranted)")
                showPermissionDeniedAlert = true
            }
        }
    }
        
    func stopRecording() {
        // print("녹음 종료됨")
        sentences[currentIndex].isRecorded = true // 문제 없이 녹음이 종료되었을 경우 실행, 그렇지 않은 경우 다른 로직 필요
        recordStarted = false
        recordPending = true
        speechMatcher.stopRecording()
    }
    
    func toNextSentence() {
       // print("다음 문장으로 넘어감")
        currentIndex += 1
        highlightSentence(at: currentIndex)
        recordPending = sentences[currentIndex].isRecorded
        speechMatcher.goToNextStage()
    }
    
    func toPreviousSentence() {
        print("이전 문장으로 돌아감")
        currentIndex -= 1
    }
    
    func reRecord() {
        // print("재녹음 시작")
        sentences[currentIndex].isRecorded = false
        sentences[currentIndex].matchedWordIndex = -1 // 매칭 인덱스 초기화
        recordStarted = true
        recordPending = false
        speechMatcher.matchingManager.currentStageWords = sentences[currentIndex].recognitionWords
        // 현재 단계 매칭 단어 주입 (currentstagewords가 이미 같은 값인데, 안전을 위해 넣어두는 코드 나중에 빼고 실행해봐도 됨)
        speechMatcher.startRecording()
    }
    
    func analyze() {
        let recordingURLs = speechMatcher.allRecordingURLs()
        print("ML 전달 준비 완료: \(recordingURLs)")
        // TODO: ML 팀원 코드 연결 예정
        // TODO: ML 분석 완료 후 아래 호출할 것 (개인정보 보호, 다쓴 녹음 파일 삭제)
        // speechMatcher.recordingManager.clearAllRecordings()

        
        
    }
}
