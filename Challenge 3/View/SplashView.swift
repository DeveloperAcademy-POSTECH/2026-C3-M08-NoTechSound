import SwiftUI

struct SplashView: View {
    
    var body: some View {
        Image("Splash")
            .resizable()
            .ignoresSafeArea(.all)
    }
}

#Preview {
    SplashView()
}
