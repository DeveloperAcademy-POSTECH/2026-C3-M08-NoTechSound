import Foundation
import SwiftUI

struct ButtonComponent: View {
    enum Priority {
        case primary
        case secondary
        case text
    }
    
    enum Status {
        case active
        case disabled
    }
    
    var width: CGFloat
    var height: CGFloat
    var cornerRadius: CGFloat
    var priority: Priority
    var status: Status
    var label: String
    
    var iconName: String? = nil
    var iconWidth: CGFloat = 20
    var iconHeight: CGFloat = 20
    var iconColor: Color = .main500
    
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
        case (.text, _):
                .clear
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
        case (.text, .active):
                .gray300
        case (.text, .disabled):
                .gray600
        }
        
        Button(action:action) {
            HStack {
                if let iconName = iconName {
                    Image(iconName)
                        .resizable()
                        .renderingMode(.template)
                        .frame(width: iconWidth, height: iconHeight)
                        .foregroundColor(iconColor)
                }
                
                Text(label)
                    .font(.pretendardSemiBold16)
                    .tracking(-0.2)
                    .foregroundStyle(textColor)
            }
            .frame(width: width, height: height)
            .background(backgroundColor)
            .clipShape(.rect(cornerRadius: cornerRadius))
        }
        .disabled(status == .disabled)
    }
}
