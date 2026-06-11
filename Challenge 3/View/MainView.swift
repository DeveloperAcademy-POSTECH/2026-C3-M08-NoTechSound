import SwiftUI

struct MainView: View {
    @AppStorage("isFirstLaunch") var isFirstLaunch: Bool = true
    
    let background = Color("Gray900")
    @State private var showAlert: Bool = false
    @State private var showRecordingView: Bool = false
    @State private var showSplash: Bool = true

    var body: some View {
        ZStack {
            background
                .ignoresSafeArea(edges: .all)
            
            VStack(spacing: 0) {
                Spacer()
                
                Text("🎤")
                    .font(.custom("Pretendard-Bold", size: 70))
                    .padding(.bottom, 22)
                
                Text("내 목소리는 누구와 닮았을까?")
                    .frame(width: 338, height: 32)
                    .font(.pretendardBold20)
                    .foregroundStyle(Color("Gray50"))
                    .tracking(-0.2)
                    .padding(.bottom, 16)
                
                Text("녹음 한 번으로 나와 목소리가\n비슷한 가수를 찾아드려요.")
                    .frame(width: 338, height: 58)
                    .font(.pretendardRegular18)
                    .foregroundStyle(Color("Gray300"))
                    .tracking(-0.2)
                    .lineSpacing(18 * 0.4)
                    .multilineTextAlignment(.center)
                
                Spacer()
                
                ButtonComponent(width: 370, height: 56, cornerRadius: 16, priority: .primary, status: .active, label: "녹음 시작하기") {
                    showAlert = true
                }
                .padding(.bottom, 30)
            }
            .fullScreenCover(isPresented: $showRecordingView, onDismiss: { showRecordingView = false }) {
                RecordingView()
            }
            
            if isFirstLaunch {
                OnboardingView(isFirstLaunch: $isFirstLaunch)
            }
            
            if showSplash {
                SplashView()
                    .zIndex(1)
                    .transition(.opacity)
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                showSplash = false
                            }
                        }
                    }
            }
            
            if showAlert {
                RecordingStartAlertView(isPresented: $showAlert, showRecordingView: $showRecordingView)
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("메인으로"))) { _ in
            showRecordingView = false
        }
    }
}

#Preview {
    MainView()
}
