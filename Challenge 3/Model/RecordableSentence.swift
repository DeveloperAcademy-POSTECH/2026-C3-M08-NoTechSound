import Foundation

struct RecordableSentence: Identifiable {
    let id = UUID()
    var sentence: String
    var isRecorded: Bool = false
}
