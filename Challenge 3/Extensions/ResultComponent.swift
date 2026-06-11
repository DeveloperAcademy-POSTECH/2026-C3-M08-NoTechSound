import SwiftUI

struct ResultComponent: View {
    enum Orientation {
        case left
        case right
    }
    
    var orientation: Orientation
    
    var name1: String
    var reliability1: Int
    var attribute1: String
    var attribute2: String
    var attribute3: String
    
    var alignment: HorizontalAlignment {
        orientation == .left ? .trailing : .leading
    }
    
    var nameAlignment: Alignment {
        orientation == .left ? .leading : .trailing
    }
    
    var backgroundColor: Color {
        orientation == .left ? Color("Gray50") : Color("Gray100")
    }
    
    private var infoSection: some View {
        VStack {
            Text("\(reliability1)" + "%")
                .font(.calSansRegular60)
                .tracking(-0.02)
                .foregroundStyle(Color.black.opacity(0.5))
                .offset(y: -30)
            
            VStack(alignment: alignment) {
                HStack {
                    Text(attribute1)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .font(.interBold12)
                        .tracking(-0.02)
                        .foregroundStyle(Color("Gray50"))
                }
                .frame(height: 23)
                .background(Color("Gray700"))
                .clipShape(.rect(cornerRadius: 16))
                
                HStack {
                    Text(attribute2)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .font(.interBold12)
                        .tracking(-0.02)
                        .foregroundStyle(Color("Gray700"))
                }
                .frame(height: 23)
                .background(Color("Gray50"))
                .clipShape(.rect(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .inset(by: 1)
                        .stroke(Color("Gray200"), lineWidth: 0.98)
                )
                
                HStack {
                    Text(attribute3)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .font(.interBold12)
                        .tracking(-0.02)
                        .foregroundStyle(Color("Gray50"))
                }
                .frame(height: 23)
                .background(Color("Gray700"))
                .clipShape(.rect(cornerRadius: 16))
            }
            .offset(y: 12)
        }
        .padding(.leading, orientation == .left ? 16 : 0)
        .padding(.trailing, orientation == .right ? 16 : 0)
    }
    
    private var imageSection: some View {
        Image(name1 + "2")
            .resizable()
            .frame(width: 249, height: 228)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            Text(name1)
                .frame(maxWidth: 360, alignment: nameAlignment)
                .font(.interBold70)
                .tracking(-0.02)
                .foregroundStyle(Color.black)
                .offset(y: -15)
            
            HStack {
                if orientation == .right {
                    imageSection
                    Spacer()
                    infoSection
                } else {
                    infoSection
                    Spacer()
                    imageSection
                }
            }
        }
        .frame(width: 392, height: 353)
        .background(backgroundColor)
        .clipShape(.rect(cornerRadius: 8))
    }
}
