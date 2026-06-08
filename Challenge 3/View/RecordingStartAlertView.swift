import SwiftUI

struct RecordingStartAlertView: View {
    @Binding var isPresented: Bool
    @Binding var showRecordingView: Bool
    
    var body: some View {
        AlertComponent(
            hasTextButton: true,
            title: "유선 이어폰 착용을 권장해요",
            content: "유선 이어폰을 착용하면\n화면을 보면서 편하게 녹음할 수 있어요.",
            primaryLabel: "착용 완료",
            secondaryLabel: "이어폰 없이 계속하기",
            primaryAction: {
                isPresented = false
                showRecordingView = true
            },
            secondaryAction: {
                isPresented = false
                showRecordingView = true
            })
    }
}

#Preview {
    RecordingStartAlertView(isPresented: .constant(true), showRecordingView: .constant(false))
}

