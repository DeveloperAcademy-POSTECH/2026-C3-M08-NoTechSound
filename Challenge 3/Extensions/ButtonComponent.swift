import Foundation
import SwiftUI

struct ButtonComponent: View {
    enum Priority {
        case primary
        case secondary
    }
    
    enum Status {
        case active
        case disabled
    }
    
    var width: CGFloat
    var priority: Priority
    var status: Status
    var label: String
    var action: () -> Void
    
    var body: some View {
        
        let backgroundColor: Color = switch (priority, status) {
        case (.primary, .active):
                .main500
        case (.primary, .disabled):
                .gray600
        case (.secondary, .active):
                .gray700
        case (.secondary, .disabled):
                .gray600
        }
        
        let textColor: Color = switch (priority, status) {
        case (.primary, .active):
                .gray700
        case (.primary, .disabled):
                .gray100
        case (.secondary, .active):
                .gray400
        case (.secondary, .disabled):
                .gray400
        }
        
        Button(action:
                action) {
            Text(label)
                .frame(width: width, height: 56)
                .font(.pretendardSemiBold16)
                .tracking(-0.2)
                .background(backgroundColor)
                .foregroundStyle(textColor)
                .cornerRadius(16)
        }
        .disabled(status == .disabled)
    }
}
