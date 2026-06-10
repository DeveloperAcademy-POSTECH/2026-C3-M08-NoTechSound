import SwiftUI

struct SentencesView: View {
    var recordingViewModel: RecordingViewModel
    let background = Color("Gray900")
    
    var body: some View {
        ZStack {
//            background
//                .ignoresSafeArea(.all)
            ScrollViewReader { proxy in
                ScrollView() {
                    VStack(alignment: .leading) {
                        Rectangle()
                            .frame(height: 150)
                            .foregroundStyle(Color.clear)
                        
                        ForEach(0..<recordingViewModel.randomSentences.count, id: \.self) { index in
                            VStack(alignment: .leading) {
                                if index == recordingViewModel.randomSentences.count - 1 {
                                    Text("마지막 문장")
                                        .font(recordingViewModel.randomSentences[index].isHighlighted ? .pretendardSemiBold16 : .pretendardSemiBold14)
                                        .tracking(-0.02)
                                        .frame(height: recordingViewModel.randomSentences[index].isHighlighted ? 26 : 22)
                                        .foregroundStyle(recordingViewModel.randomSentences[index].isHighlighted ? .main500 : .gray600)
                                        .padding(.bottom, 3.5)
                                } else {
                                    Text("\(recordingViewModel.koreanCountStrings[index])번째 문장")
                                        .font(recordingViewModel.randomSentences[index].isHighlighted ? .pretendardSemiBold16 : .pretendardSemiBold14)
                                        .tracking(-0.02)
                                        .frame(height: recordingViewModel.randomSentences[index].isHighlighted ? 26 : 22)
                                        .foregroundStyle(recordingViewModel.randomSentences[index].isHighlighted ? .main500 : .gray600)
                                        .padding(.bottom, 3.5)
                                }
                                
                                HStack(alignment: .bottom) {
                                    Text("\(recordingViewModel.randomSentences[index].sentence)")
                                        .font(recordingViewModel.randomSentences[index].isHighlighted ? .pretendardBold28 : .pretendardBold24)
                                        .tracking(-0.02)
                                        .multilineTextAlignment(.leading)
                                        .lineSpacing(recordingViewModel.randomSentences[index].isHighlighted ? 28 * 0.4 : 24 * 0.4)
                                        .foregroundStyle(recordingViewModel.randomSentences[index].isHighlighted ? .gray50 : .gray600)
                                        .padding(.bottom, 30)
                                        .id(index)
                                        .onTapGesture {
                                            if recordingViewModel.getStatus(at: index) != .recording {
                                                if index <= recordingViewModel.canMoveTo {
                                                    recordingViewModel.recordStarted = false
                                                    recordingViewModel.recordPending = recordingViewModel.randomSentences[index].isRecorded
                                                    withAnimation {
                                                        proxy.scrollTo(index, anchor: .center)
                                                    }
                                                    recordingViewModel.currentIndex = index
                                                    recordingViewModel.highlightSentence(at: index)
                                                }
                                            }
                                        }
                                    
                                    Spacer()
                                    
                                    if (recordingViewModel.randomSentences[index].isRecorded) {
                                        Image("Check")
                                            .resizable()
                                            .frame(width: recordingViewModel.randomSentences[index].isHighlighted ? 24.38 : 22.76, height: recordingViewModel.randomSentences[index].isHighlighted ? 17.82 : 16.63)
                                            .foregroundStyle(recordingViewModel.randomSentences[index].isHighlighted ? Color("Main500") : Color("Gray600"))
                                            .padding(.bottom, 40)
                                    }
                                }
                            }
                        }
                        
                        Rectangle()
                            .frame(height: 150)
                            .foregroundStyle(Color.clear)
                    }
                    .frame(width: 362)
                }
                .onAppear {
                    recordingViewModel.getRandomSentences()
                    let lastIndex = recordingViewModel.randomSentences.count - 1
                    guard lastIndex >= 0 else { return }
                    
                    recordingViewModel.randomSentences[0].isHighlighted = true
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        proxy.scrollTo(lastIndex, anchor: .center)
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            withAnimation(.easeInOut(duration: 2.0)) {
                                proxy.scrollTo(0, anchor: .center)
                            }
                        }
                    }
                }
                .onChange(of: recordingViewModel.currentIndex) {
                    withAnimation {
                        proxy.scrollTo(recordingViewModel.currentIndex, anchor: .center)
                    }
                }
            }
        }
    }
}

#Preview {
    SentencesView(recordingViewModel: RecordingViewModel())
}
