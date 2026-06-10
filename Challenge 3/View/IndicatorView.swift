import SwiftUI

struct IndicatorView: View {
    @State var resultsViewModel = ResultsViewModel()
    
    var body: some View {
        GeometryReader { geometry in
            HStack(spacing: 4) {
                ForEach(0 ... resultsViewModel.currentPage, id: \.self) { index in
                    Rectangle()
                        .frame(width: geometry.size.width / CGFloat(resultsViewModel.totalPages + 1) - 7, height: 3)
                        .clipShape(.rect(cornerRadius: 60))
                        .foregroundStyle(Color("Gray200"))
                }
                
                ForEach(0 ..< resultsViewModel.totalPages - resultsViewModel.currentPage, id: \.self) { index in
                    Rectangle()
                        .frame(width: geometry.size.width / CGFloat(resultsViewModel.totalPages + 1) - 7, height: 3)
                        .clipShape(.rect(cornerRadius: 60))
                        .foregroundStyle(Color("Gray700"))
                }
            }
            .frame(width: geometry.size.width, alignment: .center)
        }
    }
}

#Preview {
    IndicatorView(resultsViewModel: ResultsViewModel())
}
