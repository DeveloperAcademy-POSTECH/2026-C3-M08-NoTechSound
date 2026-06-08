import Foundation

struct RecordableSentence: Identifiable {
    let id = UUID()
    var sentence: String
    var isHighlighted: Bool = false
    var isRecorded: Bool = false
}
