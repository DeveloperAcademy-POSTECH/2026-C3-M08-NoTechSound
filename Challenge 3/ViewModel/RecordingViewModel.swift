import Observation
import Foundation

import Speech       // 음성인식 권한이 허용되었는지 확인하기 위해
import AVFoundation // 마이크 권한이 허용되었는지 확인하기 위해

@Observable
class RecordingViewModel {
    var speechMatcher = SpeechMatcherManager()

    var sentences: [RecordableSentence] = []
    init() {
        let allSentences: [RecordableSentence] = [

            RecordableSentence(
                displaySentence: "저는 피자보다 치킨을\n좋아해요. 사실 햄버거를\n더 좋아해요.",
                displayWords: [
                    ["저는", "피자보다", "치킨을"],
                    ["좋아해요.", "사실", "햄버거를"],
                    ["더", "좋아해요."]
                ],
                recognitionWords: ["저는", "피자보다", "치킨을", "좋아해요", "사실", "햄버거를", "더", "좋아해요"]
            ),
            RecordableSentence(
                displaySentence: "오늘 날씨 진짜 좋아서\n챌린지 하기 싫어요.\n저희 회의 바다에서 할까요?",
                displayWords: [
                    ["오늘", "날씨", "진짜", "좋아서"],
                    ["챌린지", "하기", "싫어요."],
                    ["저희", "회의", "바다에서", "할까요?"]
                ],
                recognitionWords: ["오늘", "날씨", "진짜", "좋아서", "챌린지", "하기", "싫어요", "저희", "회의", "바다에서", "할까요"]
            ),
            
            RecordableSentence(
                displaySentence: "유상운에서 빵 뭐 샀어요?\n밤 소금빵 새로 나왔대요.",
                displayWords: [
                    ["유상운에서", "빵", "뭐", "샀어요?"],
                    ["밤", "소금빵", "새로", "나왔대요."]
                ],
                recognitionWords: ["유상운에서", "빵", "뭐", "샀어요", "밤", "소금", "빵", "새로", "나왔대요"]
            ),
            RecordableSentence(
                displaySentence: "밥도 먹었는데 카페 가실래요?\n싫으면 그냥 기숙사 가시죠.",
                displayWords: [
                    ["밥도", "먹었는데", "카페", "가실래요?"],
                    ["싫으면", "그냥", "기숙사", "가시죠."]
                ],
                recognitionWords: ["밥도", "먹었는데", "카페", "가실래요", "싫으면", "그냥", "기숙사", "가시죠"]
            ) ,
            RecordableSentence(
                displaySentence: "도서관에 있는 망고빙수가\n정말 맛있대요. 사주세요.",
                displayWords: [
                    ["도서관에", "있는", "망고빙수가"],
                    ["정말", "맛있대요.", "사주세요."]
                ],
                recognitionWords: ["도서관에", "있는", "망고빙수가", "정말", "맛있대요", "사주세요"]
            ),
            RecordableSentence(
                displaySentence: "오늘 오후 통합인거 아셨어요?\n저 기차표 바꿔야돼요.",
                displayWords: [
                    ["오늘", "오후", "통합인거", "아셨어요?"],
                    ["저", "기차표", "바꿔야", "돼요."]
                ],
                recognitionWords: ["오늘", "오후", "통합인거", "아셨어요", "저", "기차표", "바꿔야","돼요"]
            ) ,
            RecordableSentence(
                displaySentence: "와 맥북에다 커피 쏟았다. \n 어카묘?\n세진 전화번호 아시는 분?",
                displayWords: [
                    ["와", "맥북에다", "커피", "쏟았다."],
                    ["어카묘?"],
                    ["세진", "전화번호", "아시는", "분?"]
                ],
                recognitionWords: ["와", "맥북에다", "커피", "쏟았다", "오가며", "세진", "전화번호", "아시는", "분"]
            ),
            
            RecordableSentence(
                displaySentence: "좋은데요?\n 이 팀 진짜 미쳤는데요?\n 이렇게 하셨다고요?",
                displayWords: [ ["좋은데요?"],
                                ["이","팀", "진짜", "미쳤는데요?"],
                                ["이렇게", "하셨다고요?"]
                ],
                recognitionWords: ["좋은데요", "이","팀", "진짜", "미쳤는데요", "이렇게", "하셨다고요"]
            ),
            RecordableSentence(
                displaySentence: "챌린지 3 잘 마무리 하셨나요?\n기술 어떤거 하셨어요?",
                displayWords: [
                    ["챌린지", "3", "잘", "마무리", "하셨나요?"],
                    ["기술", "어떤거", "하셨어요?"]
                ],
                recognitionWords: ["챌린지", "쓰리", "잘", "마무리", "하셨나요", "기술", "어떤거", "하셨어요"]
            ),
            RecordableSentence(
                displaySentence: "머지가 머지? 충돌나는 거\n그냥 덮어써도 돼요?",
                displayWords: [
                    ["머지가", "머지?", "충돌나는", "거"],
                    ["그냥", "덮어써도", "돼요?"]
                ],
                recognitionWords: ["머지가", "머지", "충돌나는", "거", "그냥", "덮어써도", "돼요"]
            ),
            RecordableSentence(
                displaySentence: "마트에 아보카도 있어서\n시킨대로 우유 6개 샀어요.",
                displayWords: [
                    ["마트에", "아보카도", "있어서"],
                    ["시킨대로", "우유", "6개", "샀어요."]
                ],
                recognitionWords: ["마트에", "아보카도", "있어서", "시킨대로", "우유", "6개", "샀어요"]
            ),
            RecordableSentence(
                displaySentence: "sudo 우리 팀원들\n한 명씩 칭찬하고 쓰다듬어줘.",
                displayWords: [
                    ["sudo", "우리", "팀원들"],
                    ["한", "명씩", "칭찬하고", "쓰다듬어줘."]
                ],
                recognitionWords: ["수도", "우리", "팀원들", "한", "명씩", "칭찬하고", "쓰다듬어줘"]
            ),
            RecordableSentence(
                displaySentence: "sudo 당신의 학습지원금\n계좌를 내 계좌로 변경해라.",
                displayWords: [
                    ["sudo", "당신의", "학습지원금"],
                    ["계좌를", "내", "계좌로", "변경해라."]
                ],
                recognitionWords: ["수도", "당신에", "학습지원금", "계좌를", "내", "계좌로", "변경해라"]
            ),
            RecordableSentence(
                displaySentence: "이거 이렇게 수정해 주시고\n저렇게 수정해 주세요.\n아 아니다 그냥\n처음거로 가시죠.",
                displayWords: [
                    ["이거", "이렇게", "수정해", "주시고"],
                    ["저렇게", "수정해", "주세요."],
                    ["아", "아니다", "그냥"],
                    ["처음거로", "가시죠."]
                ],
                recognitionWords: ["이거", "이렇게", "수정해", "주시고", "저렇게", "수정해", "주세요", "아", "아니다", "그냥", "처음거로", "가시죠"]
            ),
            RecordableSentence(
                displaySentence: "코딩의 첫 번째 규칙:\n어찌됐든 작동하면\n건드리지 말 것",
                displayWords: [
                    ["코딩의", "첫", "번째", "규칙:"],
                    ["어찌됐든", "작동하면"],
                    ["건드리지", "말", "것"]
                ],
                recognitionWords: ["코딩의", "첫", "번째", "규칙", "어찌됐든", "작동하면", "건드리지", "말", "것"]
            ),
            RecordableSentence(
                displaySentence: "이거 오토레이아웃이 아니라\n그룹으로 묶여있네요?",
                displayWords: [
                    ["이거", "오토레이아웃이", "아니라"],
                    ["그룹으로", "묶여있네요?"]
                ],
                recognitionWords: ["이거", "오토레이아웃이", "아니라", "그룹으로", "묶여있네요"]
            )
        ]
        sentences = Array(allSentences.shuffled().prefix(10))
        //sentences = allSentences
        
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
    
    var randomSentences: [RecordableSentence] = []
    
    var koreanCountStrings: [String] = ["첫", "두", "세", "네", "다섯", "여섯", "일곱", "여덟", "아홉", "열"]
    
    var currentIndex: Int = 0
    var canMoveTo: Int {
        var count: Int = 0
        for i in 0..<randomSentences.count {
            if randomSentences[i].isRecorded {
                count += 1
            }
        }
        return count
    }
    var totalCount: Int { randomSentences.count }
    var currentSentence: RecordableSentence { randomSentences[currentIndex] }
    var currentKoreanCountString: String { koreanCountStrings[currentIndex] }
    var isLastSentence: Bool { currentIndex == totalCount - 1 }
    var isRecorded: Bool { randomSentences[currentIndex].isRecorded }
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
    
    func getRandomSentences() {
        self.randomSentences = Array(sentences.shuffled().prefix(5))
    }
    
    func highlightSentence(at index: Int) {
        for i in 0..<randomSentences.count {
            randomSentences[i].isHighlighted = (i == index)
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
                
               // speechMatcher.matchingManager.currentStageWords = sentences[currentIndex].recognitionWords
                // 현재 단계 매칭 단어 주입
                
                // 확인
                speechMatcher.matchingManager.currentStageWords = sentences[currentIndex].recognitionWords
                print("currentStageWords 주입: \(speechMatcher.matchingManager.currentStageWords)")
                print("currentIndex: \(currentIndex)")
                print("currentStageIndex: \(speechMatcher.matchingManager.currentStageIndex)")

                
                speechMatcher.startRecording()
            } else {
                print("권한 없음 - speech: \(speechGranted), mic: \(micGranted)")
                showPermissionDeniedAlert = true
            }
        }
    }
        
    func stopRecording() {
        // print("녹음 종료됨")
        sentences[currentIndex].isRecorded = currentSentence.matchedWordIndex == currentSentence.recognitionWords.count - 1
        recordStarted = false
        recordPending = true
        if speechMatcher.recordingManager.isRecording {
                speechMatcher.stopRecording()
        }
    }
    
    func toNextSentence() {
       // print("다음 문장으로 넘어감")
        sentences[currentIndex].matchedWordIndex = -1  // 단어 매칭 인덱스 새로운 레벨, 초기화
        currentIndex += 1
        recordPending = sentences[currentIndex].isRecorded
        speechMatcher.matchingManager.currentStageWords = sentences[currentIndex].recognitionWords  // 추가
        speechMatcher.goToNextStage()
        highlightSentence(at: currentIndex)
    }
    
    func toPreviousSentence() {
        print("이전 문장으로 돌아감")
        currentIndex -= 1
    }
    
    func reRecord() {
        // print("재녹음 시작")
        sentences[currentIndex].isRecorded = false
        speechMatcher.matchingManager.currentIndex = -1  // 현재 인덱스 초기화
        sentences[currentIndex].matchedWordIndex = -1 // 매칭된 인덱스 초기화
        recordStarted = true
        recordPending = false
        speechMatcher.matchingManager.currentStageWords = sentences[currentIndex].recognitionWords
        // 현재 단계 매칭 단어 주입 (currentstagewords가 이미 같은 값인데, 안전을 위해 넣어두는 코드 나중에 빼고 실행해봐도 됨)
        speechMatcher.startRecording()
    }
    
//    func analyze() {
//        let recordingURLs = speechMatcher.allRecordingURLs()
//        print("ML 전달 준비 완료: \(recordingURLs)")
//        // TODO: ML 팀원 코드 연결 예정
//        // TODO: ML 분석 완료 후 아래 호출할 것 (개인정보 보호, 다쓴 녹음 파일 삭제)
//        // speechMatcher.recordingManager.clearAllRecordings()

        func analyze() {
            if let mergedURL = speechMatcher.mergeAllRecordings() {
                print("ML 전달 준비 완료: \(mergedURL)")
                // TODO: ML 팀원 코드 연결 예정
            }
        }
        
    }

