import SwiftUI

struct ResultsView: View {
    @Bindable var resultsViewModel: ResultsViewModel
    @State private var showAlert: Bool = false
    @State private var showMainView: Bool = false
    
    @Environment(\.displayScale) var displayScale
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                TabView(selection: $resultsViewModel.currentPage) {
                    ResultCoverView()
                        .tag(0)
                    
                    ResultFirstPageView(resultsViewModel: resultsViewModel)
                        .tag(1)
                    
                    ResultSecondPageView(resultsViewModel: resultsViewModel)
                        .tag(2)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                
                IndicatorView(resultsViewModel: resultsViewModel)
                
                VStack {
                    HStack(spacing: 20) {
                        Spacer()
                        
                        if resultsViewModel.currentPage != 0 {
                            Button(action: {
                                guard let windowScene = UIApplication.shared.connectedScenes.first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene else { return }
                                let screenSize = windowScene.screen.bounds.size
                                
                                if resultsViewModel.currentPage == 2 {
                                    let targetView = ResultSecondPageView(resultsViewModel: resultsViewModel, isCaptureMode: true)
                                        .frame(width: screenSize.width, height: screenSize.height)
                                    
                                    let renderer = ImageRenderer(content: targetView)
                                    
                                    renderer.scale = displayScale
                                    
                                    if let image = renderer.uiImage {
                                        UIImageWriteToSavedPhotosAlbum(image, nil, nil, nil)
                                    }
                                } else {
                                    let targetView = ResultFirstPageView(resultsViewModel: resultsViewModel, isCaptureMode: true)
                                        .frame(width: screenSize.width, height: screenSize.height)
                                    
                                    let renderer = ImageRenderer(content: targetView)
                                    
                                    renderer.scale = displayScale
                                    
                                    if let image = renderer.uiImage {
                                        UIImageWriteToSavedPhotosAlbum(image, nil, nil, nil)
                                    }
                                }
                            }) {
                                Image("Download")
                                    .resizable()
                                    .frame(width: 18, height: 18)
                                    .foregroundStyle(Color("Gray50"))
                            }
                        }
                        
                        Button(action: { showAlert = true }) {
                            Image("XIcon")
                                .foregroundStyle(Color("Gray50"))
                        }
                    }
                    .padding(.trailing, 10)
                    
                    Spacer()
                }
                .padding(.top, 100)
                
                
                HStack(spacing: 0) {
                    Button(action: {
                        if resultsViewModel.currentPage != 0 {
                            resultsViewModel.currentPage -= 1
                        }
                    }) {
                        Rectangle()
                            .frame(width: geometry.size.width / 2, height: geometry.size.height / 3 * 2)
                            .foregroundStyle(Color.clear)
                    }
                    
                    Button(action: {
                        if resultsViewModel.currentPage < resultsViewModel.totalPages {
                            resultsViewModel.currentPage += 1
                        }
                    }) {
                        Rectangle()
                            .frame(width: geometry.size.width / 2, height: geometry.size.height / 3 * 2)
                            .foregroundStyle(Color.clear)
                    }
                }
                
                if showAlert {
                    AlertComponent(hasTextButton: false,
                                   title: "결과를 저장하셨나요?",
                                   content: "나가면 분석 결과를 다시 볼 수 없어요.\n이미지로 저장한 후 나가시겠어요?",
                                   primaryLabel: "이미지 저장하기",
                                   secondaryLabel: "그냥 나가기",
                                   primaryAction: {
                        showAlert = false
                    },
                                   secondaryAction: {
                        showAlert = false
                        NotificationCenter.default.post(name: NSNotification.Name("메인으로"), object: nil)
                    })
                }
                
                if showMainView {
                    MainView()
                }
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    if resultsViewModel.currentPage < 1 {
                        resultsViewModel.currentPage += 1
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                        if resultsViewModel.currentPage < 2 {
                            resultsViewModel.currentPage += 1
                        }
                    }
                }
            }

        }
        .ignoresSafeArea(.all)
    }
}

#Preview {
    ResultsView(resultsViewModel: ResultsViewModel())
}
