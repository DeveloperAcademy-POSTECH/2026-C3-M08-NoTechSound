import SwiftUI

struct ResultFirstPageView: View {
    var resultsViewModel: ResultsViewModel
    
    @State var isCaptureMode: Bool = false
    
    @State var offsetX: CGFloat = 400
    
    var body: some View {
        ZStack {
            Image(resultsViewModel.artistNames[0])
            
            VStack(alignment: .trailing) {
                HStack(spacing: 93) {
                    Text("YOUR")
                        .font(.interBlack24)
                        .tracking(-0.02)
                        .foregroundStyle(Color.black)
                    
                    Text("VOICE")
                        .font(.interBlack24)
                        .tracking(-0.02)
                        .foregroundStyle(Color.black)
                    
                    Text("IS")
                        .font(.interBlack24)
                        .tracking(-0.02)
                        .foregroundStyle(Color.black)
                }
                .padding(.top, 95)
                
                Spacer()
                                
                Text("\(resultsViewModel.reliabilities[0])%")
                    .font(.calSansRegular130)
                    .tracking(-0.02)
                    .foregroundStyle(Color.white)
                    .offset(x: isCaptureMode ? 0 : offsetX)
            }
        }
        .ignoresSafeArea()
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now()) {
                withAnimation(.smooth(duration: 2.5)) {
                    offsetX = 0
                }
            }
        }
    }
}

struct ResultCoverView: View {
    
    var body: some View {
        Image("Result1")
            .ignoresSafeArea(.all)
    }
}

#Preview {
    ResultFirstPageView(resultsViewModel: ResultsViewModel())
//    ResultCoverView()
}
