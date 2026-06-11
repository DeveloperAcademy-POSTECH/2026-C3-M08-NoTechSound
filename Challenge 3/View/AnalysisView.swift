import SwiftUI

struct AnalysisView: View {
    var background = Color("Gray900")
    var resultsViewModel: ResultsViewModel
    @State private var showResultsView: Bool = false
    
    @Binding var isPresented: Bool
    @State var tipSentence: String = ""
    
    @State private var progress = 0.1
    var color = Color("Main500")
    var lineWidth: CGFloat = 6
    private var analysisComplete: Bool { progress == 1.0 }
    
    var body: some View {
        ZStack {
            background
                .ignoresSafeArea(.all)
            
            VStack(spacing: 0) {
                if analysisComplete {
                    Spacer()
                }
                
                ZStack {
                    Circle()
                        .frame(width: 110, height: 110)
                        .foregroundStyle(Color("Gray50"))
                    
                    Text(analysisComplete ? "✨" : "🎵")
                        .font(.custom("Pretendard-Bold.otf", size: 50))
                    
                    ZStack {
                        Circle()
                            .stroke(
                                color.opacity(0.15),
                                style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                            )
                            .frame(width: 140, height: 140)
                            .shadow(color: Color("Main500").opacity(0.5), radius:7, x: 0, y: 0)
                            .shadow(color: Color("Main500").opacity(0.5), radius:7, x: 0, y: 0)
                            .shadow(color: Color("Main500").opacity(0.3), radius:7, x: 0, y: 0)
                        
                        Circle()
                            .trim(from: 0.0, to: CGFloat(min(progress, 1.0)))
                            .stroke(
                                color,
                                style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                            )
                            .frame(width: 140, height: 140)
                            .rotationEffect(Angle(degrees: -90))
                        //                            .animation(.linear(duration: 0.3), value: progress)
                        
                    }
                }
                .padding(.bottom, 22)
                
                Text(analysisComplete ? "목소리 분석이 완료됐어요!" : "분석하고 있어요")
                    .frame(height: 38)
                    .font(.pretendardBold24)
                    .tracking(-0.02)
                    .foregroundStyle(Color("Gray50"))
                
                Text(analysisComplete ? "결과를 확인해보세요." : "분석이 완료되면 알림으로 알려드릴게요.\n앱을 닫아도 괜찮아요.")
                    .font(.pretendardMedium18)
                    .foregroundStyle(Color("Gray300"))
                    .multilineTextAlignment(.center)
                    .padding(.vertical, 14.4)
                    .lineSpacing(18 * 1.4 - 18)
                    .padding(.bottom, analysisComplete ? 0 : 133)
                
                if analysisComplete {
                    Spacer()
                    
                    ButtonComponent(width: 362, height: 56, cornerRadius: 16, priority: .primary, status: .active, label: "분석 결과 보기") {
                        DispatchQueue.main.asyncAfter(deadline: .now()) {
                            withAnimation(.snappy(duration: 0.5)) {
                                showResultsView = true
                            }
                        }
                    }
                    .padding(.vertical, 10)
                    .padding(.bottom, 60)
                } else {
                    VStack(alignment: .leading, spacing: 0) {
                        Text("💡")
                            .font(.custom("Pretendard-SemiBold.otf", size: 25))
                        
                        Text("알고 계셨나요?")
                            .font(.pretendardBold18)
                            .tracking(-0.02)
                            .foregroundStyle(Color("Gray50"))
                            .padding(.vertical, 18 * 0.5)
                            .padding(.bottom, 8)
                        
                        Text(tipSentence)
                            .frame(width: 274, alignment: .leading)
                            .font(.pretendardMedium16)
                            .tracking(-0.02)
                            .padding(.vertical, 16 * 0.5)
                            .lineSpacing(16 * 1.4 - 16)
                            .foregroundStyle(Color("Gray100"))
                    }
                    .padding(22)
                    .frame(width: 322)
                    .background(Color("Gray700"))
                    .clipShape(.rect(cornerRadius: 8))
                    
                }
            }
            
            if showResultsView {
                ResultsView(resultsViewModel: resultsViewModel)
            }
        }
        .onAppear {
            if let randomTip = tipSentences.randomElement() {
                tipSentence = randomTip
            }
            
            // 아래 DispatchQueue 코드는 분석 완료 화면을 보기 위한 목업이기 때문에 지우셔도 괜찮습니다~
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                withAnimation(.easeInOut(duration: 3.0)) {
                    progress = 1.0
                }
            }
            // 여기까지~
        }
    }
}

#Preview {
    AnalysisView(resultsViewModel: ResultsViewModel(), isPresented: .constant(true))
}
