import SwiftUI

struct PermissionComponent: View {
    var background = Color("Gray900")
    
    var imageString: String
    var imageWidth: CGFloat
    var imageHeight: CGFloat
    var title: String
    var description: String
    var descriptionHeight: CGFloat
    
    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Image(imageString)
                .resizable()
                .frame(width: imageWidth, height: imageHeight)
                .foregroundStyle(Color("Main500"))
                .padding(.trailing, 16)
            
            VStack(alignment: .leading, spacing: 0) {
                Text(title)
                    .frame(height: 32)
                    .font(.pretendardBold20)
                    .foregroundStyle(Color("Gray50"))
                    .tracking(-0.02)
                
                Text(description)
                    .frame(height: descriptionHeight)
                    .font(.pretendardMedium16)
                    .foregroundStyle(Color("Gray300"))
                    .tracking(-0.02)
                    .multilineTextAlignment(.leading)
                    .lineSpacing(16 * 1.6 - 16)
            }
        }
    }
}



