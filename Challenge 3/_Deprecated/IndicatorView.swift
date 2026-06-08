import SwiftUI

struct IndicatorView: View {
    var recordingViewModel: RecordingViewModel
    
    var body: some View {
        HStack {
            ForEach(0 ..< recordingViewModel.totalCount, id: \.self) { index in
                if (recordingViewModel.sentences[index].isRecorded || recordingViewModel.currentIndex == index) {
                    Rectangle()
                        .frame(width: 83, height: 6)
                        .clipShape(.rect(cornerRadius: 60))
                        .foregroundStyle(Color("Main500"))
                } else {
                    Rectangle()
                        .frame(width: 83, height: 6)
                        .clipShape(.rect(cornerRadius: 60))
                        .foregroundStyle(Color("Gray700"))
                }
            }
        }
    }
}

#Preview {
    IndicatorView(recordingViewModel: RecordingViewModel())
}
