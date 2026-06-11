import SwiftUI

struct RecordingView: View {
    @State var recordingViewModel = RecordingViewModel()
    @State private var showAlert: Bool = false
    @State private var analysisStarted: Bool = false
    
    @Environment(\.dismiss) var dismiss
    
    let background = Color("Gray900")
    
    var body: some View {
        ZStack {
            background
                .ignoresSafeArea(.all)
            
            VStack(spacing: 0) {
                HStack {
                    Spacer()
                    Button(action: { showAlert = true }) {
                        Image("XIcon")
                            .foregroundColor(Color("Gray300"))
                            .padding(.trailing, 20)
                            .padding(.top, 20)
                    }
                }
                
                Spacer()
                
                ZStack {
                    SentencesView(recordingViewModel: recordingViewModel)
                        .frame(width: 362, height: 394)
                    
                    if recordingViewModel.recordStarted {
                        VStack {
                            Rectangle()
                                .foregroundColor(.clear)
                                .frame(width: 362, height: 140)
                                .background(
                                    LinearGradient(
                                        stops: [
                                            Gradient.Stop(color: .gradientBlack, location: 0),
                                            Gradient.Stop(color: .gradientBlack.opacity(0), location: 1)
                                        ],
                                        startPoint: UnitPoint(x: 0.44, y: 0),
                                        endPoint: UnitPoint(x: 0.44, y: 1)
                                    )
                                )
                            
                            Spacer()
                            
                            Rectangle()
                                .foregroundColor(.clear)
                                .frame(width: 362, height: 140)
                                .background(
                                    LinearGradient(
                                        stops: [
                                            Gradient.Stop(color: .gradientBlack, location: 0),
                                            Gradient.Stop(color: .gradientBlack.opacity(0), location: 1)
                                        ],
                                        startPoint: UnitPoint(x: 0.44, y: 1),
                                        endPoint: UnitPoint(x: 0.44, y: 0)
                                    )
                                )
                        }
                        .frame(width: 362, height: 394)
                    }
                }
                
                
                Spacer()
                
                ZStack(alignment: .bottom) {
                    
                    // [대기 상태]
                    VStack(spacing: 0) {
                        if recordingViewModel.isSilenceDetected {
                            Text("10초 이상 목소리가 감지되지 않아\n녹음이 종료되었어요. 다시 녹음해 주세요.")
                                .font(.pretendardMedium16)
                                .multilineTextAlignment(.center)
                                .foregroundStyle(Color("Gray200"))
                                .fixedSize(horizontal: false, vertical: true)
                                .padding(.bottom, 40)
                        } else if (recordingViewModel.isLastSentence) {
                            Text("녹음 버튼을 누르고\n마지막 문장을 따라 읽어주세요.")
                                .frame(height: 52)
                                .font(.pretendardMedium16)
                                .tracking(-0.02)
                                .multilineTextAlignment(.center)
                                .lineSpacing(16 * 0.4)
                                .foregroundStyle(Color("Gray200"))
                                .padding(.bottom, 40)
                        } else {
                            Text("녹음 버튼을 누르고\n\(recordingViewModel.koreanCountStrings[recordingViewModel.currentIndex]) 번째 문장을 따라 읽어주세요.")
                                .frame(height: 52)
                                .font(.pretendardMedium16)
                                .tracking(-0.02)
                                .multilineTextAlignment(.center)
                                .lineSpacing(16 * 0.4)
                                .foregroundStyle(Color("Gray200"))
                                .padding(.bottom, 40)
                        }
                        
                        ButtonComponent(width: 160, height: 58, cornerRadius: 150, priority: .primary, status: .active, label: "녹음하기", iconName: "Rec", iconWidth: 11, iconHeight: 11, iconColor: .gray800) {
                            recordingViewModel.startRecording()
                        }
                    }
                    .opacity(!recordingViewModel.recordStarted && !recordingViewModel.recordPending ? 1.0 : 0.0)
                    .allowsHitTesting(!recordingViewModel.recordStarted && !recordingViewModel.recordPending)
                    
                    // [녹음 중 상태]
                    VStack(spacing: 0) {
                        WaveformView(
                            samples: recordingViewModel.speechMatcher.waveformManager.audioSamples,
                            isActive: recordingViewModel.speechMatcher.recordingManager.isRecording
                        )
                        .padding(.bottom, 50)
                        
                        Button(action: {
                            recordingViewModel.stopRecording()
                        }) {
                            HStack(spacing: 13.5) {
                                Image("Stop")
                                    .resizable()
                                    .frame(width: 10, height: 10)
                                    .foregroundStyle(Color("Main500"))
                                Text("녹음 완료")
                                    .font(.pretendardSemiBold16)
                                    .foregroundStyle(Color("Main500"))
                                    .tracking(-0.02)
                            }
                            .frame(width: 160, height: 58)
                            .background(Color("Opacity5"))
                            .clipShape(.rect(cornerRadius: 150))
                            .shadow(color: Color("Main500").opacity(0.3), radius:7, x: 0, y: 0)
                            .overlay(
                                RoundedRectangle(cornerRadius: 150)
                                    .inset(by: 1)
                                    .stroke(Color.main500, lineWidth: 2)
                            )
                            .shadow(color: Color("Main500").opacity(0.3), radius: 10, x: 0, y: 0)
                        }
                    }
                    .opacity(recordingViewModel.recordStarted ? 1.0 : 0.0)
                    .allowsHitTesting(recordingViewModel.recordStarted)
                    
                    // [녹음 완료 상태]
                    VStack(spacing: 0) {
                        AudioPlayerView(
                            playbackManager: recordingViewModel.speechMatcher.playbackManager,
                            onPlay: { recordingViewModel.speechMatcher.playCurrentRecording() },
                            onStop: { recordingViewModel.speechMatcher.stopPlayback() }
                        )
                        .offset(y: -30)
                        .padding(.bottom, 40)
                        
                        Text(recordingViewModel.currentSentence.matchedWordIndex == recordingViewModel.currentSentence.recognitionWords.count - 1 ? "목소리가 잘 담겼는지 들어보세요." : "일부 구간이 잘 녹음되지 않은 것 같아요.\n문장 전체가 잘 들리는지 확인해 보세요.")
                            .multilineTextAlignment(.center)
                            .font(.pretendardMedium16)
                            .frame(height: 21)
                            .tracking(-0.02)
                            .foregroundStyle(Color("Gray200"))
                            .padding(.bottom, 30)
                        
                        HStack(spacing: 0) {
                            ButtonComponent(width: 118, height: 56, cornerRadius: 16, priority: recordingViewModel.currentSentence.matchedWordIndex == recordingViewModel.currentSentence.recognitionWords.count - 1 ? .secondary : .primary, status: .active, label: "다시 녹음") {
                                recordingViewModel.reRecord()
                            }
                            .padding(.trailing, 16)
                            
                            if (recordingViewModel.isLastSentence) {
                                ButtonComponent(width: 228, height: 56, cornerRadius: 16, priority: .primary, status: recordingViewModel.currentSentence.matchedWordIndex == recordingViewModel.currentSentence.recognitionWords.count - 1 ? .active : .disabled, label: "분석하기") {
                                    recordingViewModel.analyze()
                                    analysisStarted = true
                                }
                            } else {
                                ButtonComponent(width: 228, height: 56, cornerRadius: 16, priority: .primary, status:  recordingViewModel.currentSentence.matchedWordIndex == recordingViewModel.currentSentence.recognitionWords.count - 1 ? .active : .disabled, label: "다음 문장") {
                                    recordingViewModel.toNextSentence()
                                }
                            }
                        }
                    }
                    .opacity(recordingViewModel.recordPending ? 1.0 : 0.0)
                    .allowsHitTesting(recordingViewModel.recordPending)
                }
                .padding(.bottom, 60)
            }
            
            if recordingViewModel.showPermissionDeniedAlert {
                PermissionAlertView(isPresented: $recordingViewModel.showPermissionDeniedAlert)
            }
            
            if showAlert {
                RecordingEndAlertView(
                    isPresented: $showAlert,
                    onDismissParent: {
                        dismiss()
                    })
            }
            
            if analysisStarted {
                AnalysisView(resultsViewModel: recordingViewModel.resultsViewModel, isPresented: $analysisStarted)
            }
        }
    }
}


#Preview {
    RecordingView()
}
