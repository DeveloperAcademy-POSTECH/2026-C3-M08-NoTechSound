import SwiftUI

struct OldRecordingView: View {
    @State var recordingViewModel = RecordingViewModel()
    @Environment(\.dismiss) var dismiss
    let background = Color("Gray900")
    @State private var showAlert: Bool = false
    
    var body: some View {
        ZStack {
            background
                .ignoresSafeArea(edges: .all)
            
            VStack(spacing: 0) {
                HStack {
                    Spacer()
                    
                    Button(action: { showAlert = true }) {
                        Image("XIcon")
                            .padding(.trailing, 20)
                            .foregroundColor(Color("Gray300"))
                    }
                }
                
                HStack {
                    if recordingViewModel.isLastSentence {
                        Text("마지막 문장")
                            .font(.pretendardMedium14)
                            .tracking(-0.02)
                            .foregroundStyle(Color("Gray200"))
                            .padding(.leading, 20)
                    } else {
                        Text("\(recordingViewModel.currentKoreanCountString) 번째 문장")
                            .font(.pretendardMedium14)
                            .tracking(-0.02)
                            .foregroundStyle(Color("Gray200"))
                            .padding(.leading, 20)
                    }
                    
                    Spacer()
                }
                
                ZStack {
                    Rectangle()
                        .frame(width: 370, height: 170)
                        .cornerRadius(16)
                        .foregroundStyle(Color("Gray800"))
                    
                    Text("\(recordingViewModel.currentSentence.displaySentence)")
                        .frame(width: 300, height: 150)
                        .font(.pretendardBold22)
                        .tracking(-0.02)
                        .lineSpacing(22 * 1.6 - 22)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color("Gray50"))
                }
                .padding(.bottom, 39)
                
                // 녹음이 시작되지 않고, 현재 문장이 완료되지 않은 경우
                if (!recordingViewModel.recordStarted && !recordingViewModel.currentSentence.isRecorded) {
                    VStack(spacing: 0) {
                        Text("녹음 버튼을 누르고\n위 문장을 따라 읽어주세요.")
                            .font(.pretendardMedium16)
                            .foregroundStyle(Color("Gray200"))
                            .tracking(-0.02)
                            .multilineTextAlignment(.center)
                            .padding(.bottom, 42)
                        
                        Button(action: {
                            recordingViewModel.startRecording()
                        },
                               label: {
                            HStack(spacing: 13.5) {
                                Image("Rec")
                                    .resizable()
                                    .frame(width: 11, height: 11)
                                    .foregroundStyle(Color("Gray800"))
                                
                                Text("녹음하기")
                                    .font(.pretendardSemiBold16)
                                    .tracking(-0.02)
                                    .foregroundStyle(Color("Gray900"))
                            }
                            .frame(width: 160, height: 58)
                            .background(Color("Main500"))
                            .clipShape(.rect(cornerRadius: 150))
                        })
                    }
                }
                
                // 녹음이 시작된 경우 (녹음 중)
                if (recordingViewModel.recordStarted) {
                    VStack(spacing: 0) {
                        Rectangle()
                            .frame(width: 301, height: 62)
                            .padding(.bottom, 30)
                        
                        Button(action: {
                            recordingViewModel.stopRecording()
                        },
                               label: {
                            HStack(spacing: 13.5) {
                                Image("Stop")
                                    .resizable()
                                    .frame(width: 10, height: 10)
                                    .foregroundStyle(Color("Main500"))
                                
                                Text("녹음 종료")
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
                        )
                    }
                }
                
                // 녹음이 완료된 경우 (녹음이 시작되지 않고, 현재 문장이 완료된 경우)
                if (!recordingViewModel.recordStarted && recordingViewModel.currentSentence.isRecorded) {
                    VStack(spacing: 0) {
                        Rectangle()
                            .frame(width: 301, height: 62)
                            .padding(.bottom, 30)
                        
                        HStack {
                            Button(action: {
                                // 녹음 재생
                            },
                                   label: {
                                // 재생 중일 때는 일시정지 텍스트 􀊆
                                Text("􀊄 다시 듣기")
                                    .font(.pretendardSemiBold16)
                                    .foregroundStyle(Color("Main500"))
                                    .tracking(-0.02)
                                    .frame(width: 180, height: 56)
                                    .background(Color("Main500").opacity(0.05))
                                    .clipShape(.rect(cornerRadius: 150))
                                    .background(
                                        RoundedRectangle(cornerRadius: 150)
                                            .fill(Color.clear)
                                            .stroke(Color("Main500"), lineWidth: 1)
                                    )
                            })
                            
                            Button(action: {
                                recordingViewModel.reRecord()
                            },
                                   label: {
                                Text("􀅈 다시 녹음")
                                    .font(.pretendardSemiBold16)
                                    .foregroundStyle(Color("Gray200"))
                                    .tracking(-0.02)
                                    .frame(width: 180, height: 56)
                                    .background(Color("Gray700"))
                                    .clipShape(.rect(cornerRadius: 150))
                            })
                        }
                        
                    }
                }
                
                Spacer()
                
                // 마지막 문장이 아니고 녹음이 완료되지 않은 경우
                if (!recordingViewModel.isLastSentence && !recordingViewModel.isRecorded) {
                    Button(action: {
                        recordingViewModel.toNextSentence()
                    },
                           label: {
                        Text("다음")
                            .font(.pretendardSemiBold18)
                            .foregroundStyle(Color("Gray500"))
                            .tracking(-0.02)
                            .frame(width: 370, height: 56)
                            .background(Color("Gray700"))
                            .clipShape(.rect(cornerRadius: 16))
                    })
                    .padding(.top, 18)
                    .disabled(!recordingViewModel.isRecorded)
                }
                
                // 마지막 문장이 아니고 녹음이 완료된 경우
                if (!recordingViewModel.isLastSentence && recordingViewModel.isRecorded) {
                    Text("한 번 들어보시는걸 추천해요")
                        .font(.custom("Pretendard-Medium", size: 17))
                        .tracking(-0.02)
                        .foregroundStyle(Color("Gray400"))
                    
                    Button(action: {
                        recordingViewModel.toNextSentence()
                    },
                           label: {
                        Text("다음")
                            .font(.pretendardSemiBold18)
                            .foregroundStyle(Color("Gray700"))
                            .tracking(-0.02)
                            .frame(width: 370, height: 56)
                            .background(Color("Main500"))
                            .clipShape(.rect(cornerRadius: 16))
                    })
                    .padding(.top, 18)
                }
                
                // 마지막 문장이고 녹음이 완료되지 않은 경우
                if (recordingViewModel.isLastSentence && !recordingViewModel.isRecorded) {
                    Button(action: {
                        recordingViewModel.analyze()
                    },
                           label: {
                        Text("목소리 분석하기")
                            .font(.pretendardSemiBold18)
                            .foregroundStyle(Color("Gray500"))
                            .tracking(-0.02)
                            .frame(width: 370, height: 56)
                            .background(Color("Gray700"))
                            .clipShape(.rect(cornerRadius: 16))
                    })
                    .padding(.top, 18)
                    .disabled(!recordingViewModel.isRecorded)
                }
                
                // 마지막 문장이고 녹음이 완료된 경우
                if (recordingViewModel.isLastSentence && recordingViewModel.isRecorded) {
                    Text("한 번 들어보시는걸 추천해요")
                        .font(.custom("Pretendard-Medium", size: 17))
                        .tracking(-0.02)
                        .foregroundStyle(Color("Gray400"))
                    
                    Button(action: {
                        recordingViewModel.analyze()
                    },
                           label: {
                        Text("목소리 분석하기")
                            .font(.pretendardSemiBold18)
                            .foregroundStyle(Color("Gray700"))
                            .tracking(-0.02)
                            .frame(width: 370, height: 56)
                            .background(Color("Main500"))
                            .clipShape(.rect(cornerRadius: 16))
                    })
                    .padding(.top, 18)
                }
                
                
            }
            
            if showAlert {
                RecordingEndAlertView(
                    isPresented: $showAlert,
                    onDismissParent: {
                        dismiss()
                    })
                .zIndex(1)
            }
        }
    }
}

#Preview {
    OldRecordingView()
}
