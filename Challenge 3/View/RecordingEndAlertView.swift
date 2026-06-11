import SwiftUI

struct RecordingEndAlertView: View {
    @Binding var isPresented: Bool
    
    var onDismissParent: () -> Void
    
    var body: some View {
        AlertComponent(
            hasTextButton: false,
            title: "녹음을 종료할까요?",
            content: "지금 나가면 녹음된 데이터가\n모두 초기화돼요.",
            primaryLabel: "계속 녹음하기",
            secondaryLabel: "나가기",
            primaryAction: { isPresented = false },
            secondaryAction: {
                isPresented = false
                onDismissParent()
            }
        )
    }
}

#Preview {
    RecordingEndAlertView(
        isPresented: .constant(true),
        onDismissParent: {})
}

