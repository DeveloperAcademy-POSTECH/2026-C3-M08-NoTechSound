import SwiftUI

struct ResultSecondPageView: View {
    @Binding var resultsViewModel: ResultsViewModel
    
    var background1 = Color("Gray100")
    var background2 = Color("Gray50")
    
    @State var isCaptureMode: Bool = false
    
    @State var offsetX1: CGFloat = 400
    @State var offsetX2: CGFloat = -400
    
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
                        .offset(x: isCaptureMode ? 0 : offsetX1)
                        .padding(.leading)
                        .onAppear {
                            if !isCaptureMode {
                                DispatchQueue.main.asyncAfter(deadline: .now()) {
                                    withAnimation(.smooth(duration: 3.0)) {
                                        offsetX1 = 0
                                    }
                                }
                            }
                        }
                    
                    
                    ResultComponent(orientation: .right, name1: resultsViewModel.artistNames[2], reliability1: resultsViewModel.reliabilities[2], attribute1: resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[2])!)[0], attribute2: resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[2])!)[1], attribute3: resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[2])!)[2])
                        .offset(x: isCaptureMode ? 0 : offsetX2)
                        .padding(.trailing)
                        .onAppear {
                            if !isCaptureMode {
                                DispatchQueue.main.asyncAfter(deadline: .now()) {
                                    withAnimation(.smooth(duration: 3.0)) {
                                        offsetX2 = 0
                                    }
                                }
                            }
                        }
                    
                }
                
            }
        }
        .ignoresSafeArea(.all)
        
    }
}

#Preview {
    ResultSecondPageView(resultsViewModel: .constant(ResultsViewModel()))
}
