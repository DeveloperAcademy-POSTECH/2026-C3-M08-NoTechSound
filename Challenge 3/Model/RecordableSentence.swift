import Foundation

struct RecordableSentence: Identifiable {
    let id = UUID()
    var displaySentence: String             // View에 표시할 전체 문장 ex) "sudo처럼 빠르게\n(feat. 빠름)"
    
    var displayWords: [[String]]              // (색상 표시용) View에 표시할 단어 배열 ex) ["sudo처럼", "빠르게", "(feat.", "빠름)"]
    var recognitionWords: [String]          // STT 매칭용 단어 배열 (한국어 발음만) ex) ["수도처럼", "빠르게", "피처", "빠름"]

    var isHighlighted: Bool = false
    var isRecorded: Bool = false
    var matchedWordIndex: Int = -1      // STT 매칭 단어 인덱스: 초깃값 -1
}
