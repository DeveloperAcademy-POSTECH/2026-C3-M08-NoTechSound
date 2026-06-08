import SwiftUI

struct OnboardingView: View {
    @Binding var isFirstLaunch: Bool
    @State var selectedPage: Int = 0
    
    var background = Color("Gray900")
    
    var body: some View {
        ZStack {
            background
                .ignoresSafeArea(.all)
            
            VStack(spacing: 0) {
                PagingDotsView(selectedPage: $selectedPage)
                
                TabView(selection: $selectedPage) {
                    OnboardingPageComponent(
                        imageString: "Onboarding1",
                        title: "내 목소리,\n어떤 가수랑 닮았을까?",
                        description: "가까운 아티스트 무드와 추천곡을 찾아드려요.",
                        button: ButtonComponent(width: 370, height: 58, cornerRadius: 16, priority: .primary, status: .active, label: "다음", action: {
                            selectedPage += 1
                        })
                    )
                    .tag(0)

                    OnboardingPageComponent(
                        imageString: "Onboarding2",
                        title: "문장을 따라 읽으면\n목소리 톤을 분석해요",
                        description: "위아래로 넘겨 녹음한 문장을 확인할 수 있어요.",
                        button: ButtonComponent(width: 370, height: 58, cornerRadius: 16, priority: .primary, status: .active, label: "다음", action: {
                            selectedPage += 1
                        })
                    )
                    .tag(1)
                  
                    OnboardingPageComponent(
                        imageString: "Onboarding3",
                        title: "녹음 후에 목소리 톤을 분석해요",
                        description: "목소리 분석이 끝나면\n나만의 보이스 리캡을 보여드려요.",
                        button: ButtonComponent(width: 370, height: 58, cornerRadius: 16, priority: .primary, status: .active, label: "다음", action: {
                            selectedPage += 1
                        })
                    )
                    .tag(2)

                    OnboardingLastPageView(isFirstLaunch: $isFirstLaunch)
                        .tag(3)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .ignoresSafeArea(.all)
            }
        }
    }
}

#Preview {
    OnboardingView(isFirstLaunch: .constant(true))
}
