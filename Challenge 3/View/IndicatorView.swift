import SwiftUI

struct IndicatorView: View {
    @Binding var resultsViewModel: ResultsViewModel
    
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                Rectangle()
                    .frame(width: 402, height: 75)
                    .foregroundStyle(Color("NeutralBlack"))
                    .ignoresSafeArea()
                
                ZStack(alignment: .top) {
                    Rectangle()
                        .foregroundColor(.clear)
                        .frame(width: 402, height: 67)
                        .background(
                            LinearGradient(
                                stops: [
                                    Gradient.Stop(color: .gradientBlack, location: 0),
                                    Gradient.Stop(color: .gradientBlack.opacity(0), location: 1)
                                ],
                                startPoint: UnitPoint(x: 0.5, y: -0.13),
                                endPoint: UnitPoint(x: 0.5, y: 1)
                            )
                        )
                    
                    HStack(spacing: 4) {
                        ForEach(0 ... resultsViewModel.currentPage, id: \.self) { index in
                            Rectangle()
                                .frame(width: geometry.size.width / CGFloat(resultsViewModel.totalPages + 1) - 7, height: 3)
                                .clipShape(.rect(cornerRadius: 60))
                                .foregroundStyle(Color("Gray200"))
                                .padding(.top, 7)
                        }
                        
                        ForEach(0 ..< resultsViewModel.totalPages - resultsViewModel.currentPage, id: \.self) { index in
                            Rectangle()
                                .frame(width: geometry.size.width / CGFloat(resultsViewModel.totalPages + 1) - 7, height: 3)
                                .clipShape(.rect(cornerRadius: 60))
                                .foregroundStyle(Color("Gray700"))
                                .padding(.top, 7)
                        }
                    }
                    .frame(width: geometry.size.width, alignment: .center)
                }
            }
        }
    }
}

#Preview {
    IndicatorView(resultsViewModel: .constant(ResultsViewModel()))
}
