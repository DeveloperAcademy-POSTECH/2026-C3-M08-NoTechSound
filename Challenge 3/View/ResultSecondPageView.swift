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
                            .frame(height: (geometry.size.height / 2))
                        background2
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
                        
                        VStack(spacing: 0) {
                            Text("\(resultsViewModel.artistNames[1])")
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .font(.interBold70)
                                .tracking(-0.02)
                                .foregroundStyle(Color.neutralBlack)
                                .offset(x: 7)
                                .padding(.leading, 22)
                                .padding(.bottom, 20)
                            
                            HStack(alignment: .top, spacing: 16) {
                                VStack {
                                    Text("\(resultsViewModel.reliabilities[1])%")
                                        .font(.calSansRegular60)
                                        .tracking(-0.02)
                                        .foregroundStyle(Color.black.opacity(0.5))
                                        .offset(y: -15)
                                    
                                    Spacer()
                                    
                                    // 아티스트 특성
                                    VStack(alignment: .trailing, spacing: 8) {
                                        HStack {
                                            Text("\(resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[1])!)[0])")
                                                .font(.interBold12)
                                                .tracking(-0.02)
                                                .foregroundStyle(Color("Gray50"))
                                                .padding(.horizontal, 12)
                                                .padding(.vertical, 7)
                                        }
                                        .frame(height: 23)
                                        .background(Color.gray700)
                                        .clipShape(.rect(cornerRadius: 16))
                                        
                                        HStack {
                                            Text("\(resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[1])!)[1])")
                                                .font(.interBold12)
                                                .tracking(-0.02)
                                                .foregroundStyle(Color("Gray700"))
                                                .padding(.horizontal, 12)
                                                .padding(.vertical, 7)
                                        }
                                        .frame(height: 23)
                                        .background(Color.gray50)
                                        .clipShape(.rect(cornerRadius: 16))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 16)
                                                .inset(by: 1)
                                                .stroke(Color.gray200, lineWidth: 0.98)
                                        )
                                        
                                        HStack {
                                            Text("\(resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[1])!)[2])")
                                                .font(.interBold12)
                                                .tracking(-0.02)
                                                .foregroundStyle(Color("Gray50"))
                                                .padding(.horizontal, 12)
                                                .padding(.vertical, 7)
                                        }
                                        .frame(height: 23)
                                        .background(Color.gray700)
                                        .clipShape(.rect(cornerRadius: 16))
                                    }
                                    .padding(.bottom, 20)
                                    
                                }
                                
                                Image("Dummy")
                                    .frame(width: 249, height: 228)
                            }
                            .offset(x: 7)
                        }
                        .frame(width: 392, height: 353)
                        .background(Color("Gray50"))
                        .clipShape(.rect(cornerRadius: 8))
                        .offset(x: 7, y: 1)
                        
                        VStack(spacing: 0) {
                            Text("\(resultsViewModel.artistNames[2])")
                                .frame(maxWidth: .infinity, alignment: .trailing)
                                .font(.interBold70)
                                .tracking(-0.02)
                                .foregroundStyle(Color.neutralBlack)
                                .offset(x: -15)
                                .padding(.trailing, 22)
                                .padding(.bottom, 20)
                            
                            HStack(alignment: .top, spacing: 16) {
                                Image("Dummy")
                                    .frame(width: 249, height: 228)
                                    .offset(x: -5)
                                
                                VStack {
                                    Text("\(resultsViewModel.reliabilities[2])%")
                                        .font(.calSansRegular60)
                                        .tracking(-0.02)
                                        .foregroundStyle(Color.black.opacity(0.5))
                                        .offset(y: -15)
                                        .padding(.trailing, 22)
                                    
                                    // 아티스트 특성
                                    VStack(alignment: .leading, spacing: 8) {
                                        HStack {
                                            Text("\(resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[2])!)[0])")
                                                .font(.interBold12)
                                                .tracking(-0.02)
                                                .foregroundStyle(Color("Gray50"))
                                                .padding(.horizontal, 12)
                                                .padding(.vertical, 7)
                                        }
                                        .frame(height: 23)
                                        .background(Color.gray700)
                                        .clipShape(.rect(cornerRadius: 16))
                                        
                                        HStack {
                                            Text("\(resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[2])!)[1])")
                                                .font(.interBold12)
                                                .tracking(-0.02)
                                                .foregroundStyle(Color("Gray700"))
                                                .padding(.horizontal, 12)
                                                .padding(.vertical, 7)
                                        }
                                        .frame(height: 23)
                                        .background(Color.gray50)
                                        .clipShape(.rect(cornerRadius: 16))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 16)
                                                .inset(by: 1)
                                                .stroke(Color.gray200, lineWidth: 0.98)
                                        )
                                        
                                        HStack {
                                            Text("\(resultsViewModel.getAttributesByArtist(artist: resultsViewModel.getArtistByName(name: resultsViewModel.artistNames[2])!)[2])")
                                                .font(.interBold12)
                                                .tracking(-0.02)
                                                .foregroundStyle(Color("Gray50"))
                                                .padding(.horizontal, 12)
                                                .padding(.vertical, 7)
                                        }
                                        .frame(height: 23)
                                        .background(Color.gray700)
                                        .clipShape(.rect(cornerRadius: 16))
                                    }
                                    .padding(.bottom, 20)
                                }
                                
                            }
                            
                        }
                        .frame(width: 392, height: 353)
                        .background(Color("Gray100"))
                        .clipShape(.rect(cornerRadius: 8))
                        .offset(x: -15)
                        
                    }
                    
                }
                .ignoresSafeArea(.all)
            
        }
    }
}

#Preview {
    ResultSecondPageView(resultsViewModel: .constant(ResultsViewModel()))
}
