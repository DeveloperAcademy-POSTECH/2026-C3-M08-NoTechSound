import SwiftUI

struct OnboardingPageComponent: View {
    let background = Color("Gray900")
    
    var imageString: String = "Onboarding1"
    var title: String = "제목입니다"
    var description: String = "설명입니다."
    var button: ButtonComponent?
    
    var body: some View {
        ZStack {
            background
                .ignoresSafeArea(.all)
            
            VStack(spacing: 0) {
                Image(imageString)
                    .resizable()
                    .frame(width: 256, height: 367)
                    .padding(.bottom, 42)
                
                VStack(spacing: 0) {
                    Text(title)
                        .font(.pretendardBold26)
                        .tracking(-0.02)
                        .lineSpacing(26 * 1.6 - 26)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color("Gray50"))
                        .padding(.bottom, 20)
                    
                    Text(description)
                        .font(.pretendardMedium16)
                        .tracking(-0.02)
                        .lineSpacing(16 * 1.6 - 16)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color("Gray300"))
                        .padding(.bottom, 89)
                }
                .frame(height: 230)
                                
                button
                    .padding(.bottom, 30)
            }
        }
    }
}

#Preview {
    OnboardingPageComponent()
}
