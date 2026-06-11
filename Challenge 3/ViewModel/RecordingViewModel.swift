import Observation

@Observable
class RecordingViewModel {
    var sentences: [RecordableSentence] = [
        RecordableSentence(sentence: "저는 피자보다 치킨을\n좋아해요. 사실 햄버거를\n더 좋아해요."),
        RecordableSentence(sentence: "오늘 날씨 진짜 좋아서\n챌린지 하기 싫어요.\n저희 회의 바다에서 할까요?"),
        RecordableSentence(sentence: "유상운에서 빵 뭐 샀어요?\n밤 소금빵 새로 나왔대요."),
        RecordableSentence(sentence: "밥도 먹었는데 카페 가실래요?\n싫으면 그냥 기숙사 가시죠."),
        RecordableSentence(sentence: "도서관에 있는 망고빙수가\n정말 맛있대요. 사주세요."),
        RecordableSentence(sentence: "오늘 오후 통합인거 아셨어요?\n저 기차표 바꿔야돼요."),
        RecordableSentence(sentence: "와 맥북에다 커피 쏟았다. 어카묘?\n세진 전화번호 아시는 분?"),
        RecordableSentence(sentence: "좋은데요? 사운드ML 진짜 미쳤는데요?\n이걸 이렇게 하셨다고요?"),
        RecordableSentence(sentence: "챌린지 3 잘 마무리 하셨나요?\n기술 어떤거 하셨어요?"),
        RecordableSentence(sentence: "머지가 머지? 충돌나는 거\n그냥 덮어써도 돼요?"),
        RecordableSentence(sentence: "마트에 아보카도 있어서\n시킨대로 우유 6개 사왔어요."),
        RecordableSentence(sentence: "sudo 사운드 ml 팀원들\n한 명씩 칭찬하고 쓰다듬어줘."),
        RecordableSentence(sentence: "sudo 당신의 학습지원금\n계좌를 내 계좌로 변경해라."),
        RecordableSentence(sentence: "이거 이렇게 수정해 주시고\n저렇게 수정해 주세요.\n아 아니다 그냥\n처음거로 가시죠."),
        RecordableSentence(sentence: "코딩의 첫 번째 규칙:\n어찌됐든 작동하면\n건드리지 말 것"),
        RecordableSentence(sentence: "이거 오토레이아웃이 아니라\n그룹으로 묶여있네요?")
    ]
    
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
    var artistNames: [String] = []
    var reliabilities: [Int] = []
    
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
        print("녹음 시작")
        recordStarted = true
        randomSentences[currentIndex].isHighlighted = true
    }
        
    func stopRecording() {
        print("녹음 종료됨")
        randomSentences[currentIndex].isRecorded = true // 문제 없이 녹음이 종료되었을 경우 실행, 그렇지 않은 경우 다른 로직 필요
        recordStarted = false
        recordPending = true
    }
    
    func toNextSentence() {
        print("다음 문장으로 넘어감")
        currentIndex += 1
        highlightSentence(at: currentIndex)
        recordPending = randomSentences[currentIndex].isRecorded
    }
    
    func toPreviousSentence() {
        print("이전 문장으로 돌아감")
        currentIndex -= 1
    }
    
    func reRecord() {
        print("재녹음 시작")
        randomSentences[currentIndex].isRecorded = false
        recordStarted = true
        recordPending = false
    }
    
    func analyze() {
        Task {
            do {
                let output = try await VoiceSimilarityAnalyzer().analyzeMergedRecording()
                artistNames = output.artistNames
                reliabilities = output.reliabilities
            } catch {
                print("RecordingViewModel.analyze: \(error)")
            }
        }
    }
}
