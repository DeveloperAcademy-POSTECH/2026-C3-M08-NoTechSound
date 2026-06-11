import SwiftUI

struct ResultSecondPageView: View {
    @Binding var resultsViewModel: ResultsViewModel
    
    var background1 = Color("Gray100")
    var background2 = Color("Gray50")
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .top) {
                VStack(spacing: 0) {
                    background1
                        .frame(maxWidth: .infinity)
                        .frame(height: (geometry.size.height / 2) + 65)
                    background2
                        .frame(maxWidth: .infinity)
                        .frame(height: (geometry.size.height / 2) - 65)
                }
                
                VStack(spacing: 0) {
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
                    .padding(.bottom, 25)
                    
                    ResultComponent(orientation: .left, name1: resultsViewModel.artistNames[1], reliability1: resultsViewModel.reliabilities[1], attribute1: resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[1])!)[0], attribute2: resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[1])!)[1], attribute3: resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[1])!)[2])
                        .padding(.leading)
                    
                    
                    ResultComponent(orientation: .right, name1: resultsViewModel.artistNames[2], reliability1: resultsViewModel.reliabilities[2], attribute1: resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[2])!)[0], attribute2: resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[2])!)[1], attribute3: resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[2])!)[2])
                        .padding(.trailing)
                    
                }
                
            }
        }
        .ignoresSafeArea(.all)
        
    }
}

#Preview {
    ResultSecondPageView(resultsViewModel: .constant(ResultsViewModel()))
}
