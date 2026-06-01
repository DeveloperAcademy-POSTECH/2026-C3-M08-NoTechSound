import Observation

@Observable
class RecordingViewModel {
    var sentences: [RecordableSentence] = [
        RecordableSentence(sentence: "네가 없는 거리에는 내가 할 일이 없어서"),
        RecordableSentence(sentence: "그대여 아무 걱정 하지 말아요"),
        RecordableSentence(sentence: "많은 날이 지나고 나의 마음 지쳐갈 때"),
        RecordableSentence(sentence: "좋았던 날들과 흩어진 날들이 생각나")
    ]
    
    var koreanCountStrings: [String] = ["첫", "두", "세", "네", "다섯", "여섯", "일곱", "여덟", "아홉", "열"]
    
    var currentIndex: Int = 0
    var totalCount: Int { sentences.count }
    var currentSentence: RecordableSentence { sentences[currentIndex] }
    var currentKoreanCountString: String { koreanCountStrings[currentIndex] }
    var isLastSentence: Bool { currentIndex == totalCount - 1 }
    var isRecorded: Bool { sentences[currentIndex].isRecorded }
    var recordStarted: Bool = false
    
    enum IndicatorStatus {
        case current, completed, pending
    }
    
    func getStatus(at index: Int) -> IndicatorStatus {
        if isRecorded {
            return .completed
        }
        else if !isRecorded && index == currentIndex {
            return .current
        }
        else {
            return .pending
        }
    }
    
    func startRecording() {
        print("녹음 시작")
        recordStarted = true
    }
        
    func stopRecording() {
        print("녹음 종료됨")
        sentences[currentIndex].isRecorded = true // 문제 없이 녹음이 종료되었을 경우 실행, 그렇지 않은 경우 다른 로직 필요
        recordStarted = false
    }
    
    func toNextSentence() {
        print("다음 문장으로 넘어감")
        currentIndex += 1
    }
    
    func toPreviousSentence() {
        print("이전 문장으로 돌아감")
        currentIndex -= 1
    }
    
    func reRecord() {
        print("재녹음 시작")
        sentences[currentIndex].isRecorded = false
        recordStarted = true
    }
    
    func analyze() {}
}
