import Foundation
import SwiftUI

struct ModalComponent: View {
    
    var hasTextButton: Bool
    var title: String
    var content: String
    var primaryLabel: String
    var secondaryLabel: String
    var primaryAction: () -> Void
    var secondaryAction: () -> Void

    
    var body: some View {
        VStack(spacing: 30) {
            VStack (spacing:20) {
                Text (title)
                    .font(.pretendardSemiBold24)
                    .foregroundStyle(Color("gray50"))
                
                Text (content)
                    .font(.pretendardMedium16)
                    .foregroundStyle(Color("gray300"))
            }
            
            VStack (spacing: 16) {
                ButtonComponent(width: 278, priority: .primary, status: .active, label: primaryLabel, action: primaryAction)
                
                if hasTextButton {
                    ButtonComponent(width: 278, priority: .text, status: .active, label: secondaryLabel, action: secondaryAction)
                } else {
                    ButtonComponent(width: 278, priority: .secondary, status: .active, label: secondaryLabel, action: secondaryAction)
                }
            }
        }
        .frame(width: 338)
        .padding(30)
        .background(Color.gray800)
        .cornerRadius(24)
    }
}
