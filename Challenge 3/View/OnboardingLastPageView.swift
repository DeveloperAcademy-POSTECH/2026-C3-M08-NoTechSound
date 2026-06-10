import SwiftUI
import Speech
import AVFoundation


struct OnboardingLastPageView: View {
    @Binding var isFirstLaunch: Bool
    var background = Color("Gray900")
    
    var body: some View {
        ZStack {
            background
                .ignoresSafeArea(.all)
            
            VStack(spacing: 0) {
                VStack(spacing: 0) {
                    Text("더 나은 분석을 위해\n아래 권한이 필요해요")
                        .frame(width: 216, height: 84)
                        .font(.pretendardBold26)
                        .foregroundStyle(Color("Gray50"))
                        .tracking(-0.02)
                        .multilineTextAlignment(.center)
                        .lineSpacing(26 * 1.6 - 26)
                        .padding(.bottom, 85)
                    
                    VStack(alignment: .leading, spacing: 0) {
                        PermissionComponent(imageString: "Mic", imageWidth: 18.75, imageHeight: 27.19, title: "마이크", description: "목소리 분석에 사용돼요.\n녹음된 데이터는 분석 후 바로 삭제돼요.", descriptionHeight: 52)
                            .padding(.bottom, 30)
                        
                        PermissionComponent(imageString: "Bell", imageWidth: 22.5, imageHeight: 24.37, title: "알림", description: "목소리 분석이 끝났을 때\n알림으로 알려드려요.", descriptionHeight: 52)
                            .padding(.bottom, 30)
                        
                        PermissionComponent(imageString: "Photos", imageWidth: 22.5, imageHeight: 22.5, title:"갤러리", description: "분석 후 결과를 저장할 수 있어요.", descriptionHeight: 26)
                    }
                }
                .frame(height: 510)
                .padding(.bottom, 130)
                                
                ButtonComponent(width: 370, height: 58, cornerRadius: 16, priority: .primary, status: .active, label: "앱 사용하기") {
                    SFSpeechRecognizer.requestAuthorization { _ in //음성인식 권한
                            AVAudioApplication.requestRecordPermission { _ in // 마이크 권한 요청
                                DispatchQueue.main.async {
                                    isFirstLaunch.toggle()
                                }
                            }
                        }
                }
                .padding(.bottom, 30)
            }
        }
    }
}

#Preview {
    OnboardingLastPageView(isFirstLaunch: .constant(true))
}
