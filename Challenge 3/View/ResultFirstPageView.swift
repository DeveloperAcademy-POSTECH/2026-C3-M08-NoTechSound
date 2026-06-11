import SwiftUI

struct ResultFirstPageView: View {
    @Binding var resultsViewModel: ResultsViewModel
    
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
                                
                Text("\(resultsViewModel.reliabilities[0] ?? 100)%")
                    .font(.calSansRegular130)
                    .tracking(-0.02)
                    .foregroundStyle(Color.white)
            }
        }
        .ignoresSafeArea()
    }
}

struct ResultCoverView: View {
    
    var body: some View {
        Image("Result1")
            .ignoresSafeArea(.all)
    }
}

#Preview {
    ResultFirstPageView(resultsViewModel: .constant(ResultsViewModel()))
//    ResultCoverView()
}
