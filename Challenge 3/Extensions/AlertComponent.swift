import Foundation
import SwiftUI

public struct AlertComponent: View {

    var hasTextButton: Bool
    var title: String
    var content: String
    var primaryLabel: String
    var secondaryLabel: String
    var primaryAction: () -> Void
    var secondaryAction: () -> Void
    @State public var backgroundOpacity = 0.0
    
    public var body: some View {
        ZStack {
            Color(.neutralBlack).opacity(backgroundOpacity)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                Text (title)
                    .frame(width: 298, height: 29)
                    .font(.pretendardSemiBold24)
                    .tracking(-0.2)
                    .lineLimit(1)
                    .foregroundStyle(Color("Gray50"))
                    .padding(.bottom, 16)
                
                Text (content)
                    .font(.pretendardMedium16)
                    .tracking(-0.2)
                    .lineSpacing(16 * 1.6 - 16)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(Color("Gray300"))
                    .padding(.bottom, 30)
                
                ButtonComponent(width: 278, height: 56, cornerRadius: 16, priority: .primary, status: .active, label: primaryLabel, action: primaryAction)
                    .padding(.bottom, 16)
                
                if hasTextButton {
                    ButtonComponent(width: 278, height: 23, cornerRadius: 16, priority: .text, status: .active, label: secondaryLabel, action: secondaryAction)
                } else {
                    ButtonComponent(width: 278, height: 56, cornerRadius: 16, priority: .secondary, status: .active, label: secondaryLabel, action: secondaryAction)
                }
            }
            .padding(33)
            .frame(width: 338)
            .background(Color.gray800)
            .cornerRadius(24)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.15)) {
                backgroundOpacity = 0.4
            }
        }
    }
}
