import SwiftUI

struct ResultsView: View {
    @State var resultsViewModel = ResultsViewModel()
    @State private var showAlert: Bool = false
    @State private var showMainView: Bool = false
    
    var body: some View {
        ZStack {
            TabView(selection: $resultsViewModel.currentPage) {
                ResultCoverView()
                    .tag(0)
                
                ResultFirstPageView(resultsViewModel: $resultsViewModel)
                    .tag(1)
                
                ResultSecondPageView(resultsViewModel: $resultsViewModel)
                    .tag(2)
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            
            IndicatorView(resultsViewModel: $resultsViewModel)
            
            VStack {
                HStack(spacing: 20) {
                    Spacer()
                    
                    Image("Download")
                        .resizable()
                        .frame(width: 18, height: 18)
                        .foregroundStyle(Color("Gray50"))
                    
                    Button(action: { showAlert = true }) {
                        Image("XIcon")
                            .foregroundStyle(Color("Gray50"))
                    }
                }
                .padding(.trailing, 10)
                
                Spacer()
            }
            .padding(.top, 100)
            
            if showAlert {
                AlertComponent(hasTextButton: false,
                               title: "결과를 저장하셨나요?",
                               content: "나가면 분석 결과를 다시 볼 수 없어요.\n이미지로 저장한 후 나가시겠어요?",
                               primaryLabel: "이미지 저장하기",
                               secondaryLabel: "그냥 나가기",
                               primaryAction: {
                    showAlert = false
                    // 이미지 저장
                    showMainView = true // 이 코드 대신에 NotificationCenter 활용한 코드로 변경하기
                },
                               secondaryAction: {
                    showAlert = false
                    showMainView = true // 이 코드 대신에 NotificationCenter 활용한 코드로 변경하기
                })
            }
            
            if showMainView {
                MainView()
            }
        }
        .ignoresSafeArea(.all)
    }
}

#Preview {
    ResultsView()
}
