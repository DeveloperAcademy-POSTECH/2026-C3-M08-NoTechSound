import SwiftUI

struct RecordingView: View {
    @State var recordingViewModel = RecordingViewModel()
    @Environment(\.dismiss) var dismiss
    let background = Color("Gray900")
    @State var showModal: Bool = false
    
    var body: some View {
        ZStack {
            background
                .ignoresSafeArea(edges: .all)
            
            VStack(spacing: 0) {
                HStack {
                    Spacer()
                    
                    Button(action: { showModal = true }) { // 경고창 띄우고 dismiss() 호출하기
                        Image("XIcon")
                            .padding(.trailing, 20)
                    }
                }
                
                //                IndicatorView(recordingViewModel: recordingViewModel)
                //                    .padding(.bottom, 42)
                
                ZStack {
                    Rectangle()
                        .frame(width: 96, height: 32)
                        .cornerRadius(50)
                        .foregroundStyle(Color("Gray800"))
                    
                    if recordingViewModel.isLastSentence {
                        Text("마지막 문장")
                            .font(.pretendardMedium14)
                            .tracking(-0.02)
                            .foregroundStyle(Color("Gray200"))
                    } else {
                        Text("\(recordingViewModel.currentKoreanCountString) 번째 문장")
                            .font(.pretendardMedium14)
                            .tracking(-0.02)
                            .foregroundStyle(Color("Gray200"))
                    }
                }
                .padding(.bottom, 16)
                
                ZStack {
                    Rectangle()
                        .frame(width: 370, height: 170)
                        .cornerRadius(16)
                        .foregroundStyle(Color("Gray800"))
                    
                    Text("\(recordingViewModel.currentSentence.sentence)")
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
                            .foregroundStyle(Color("Gray500"))
                            .tracking(-0.02)
                            .multilineTextAlignment(.center)
                            .padding(.bottom, 42)
                        
                        Button(action: {
                            recordingViewModel.startRecording()
                        },
                               label: {
                            Text("􀀁 녹음하기")
                                .font(.pretendardSemiBold16)
                                .foregroundStyle(Color("Gray900"))
                                .tracking(-0.02)
                                .frame(width: 180, height: 56)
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
                            Text("􀛷 녹음 종료")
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
            
            if showModal {
                RecordingEndAlertView(
                    isPresented: $showModal,
                    onDismissParent: {
                        dismiss()
                    })
                .zIndex(1)
            }
        }
    }
}

#Preview {
    RecordingView()
}
