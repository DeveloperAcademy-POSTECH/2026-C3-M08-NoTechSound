import SwiftUI

struct PagingDotsView: View {
    private let totalPages = 4
    @Binding var selectedPage: Int
    
    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<totalPages, id: \.self) { index in
                Circle()
                    .frame(width: 8, height: 8)
                    .foregroundStyle(index == selectedPage ? .gray50 : .gray500)
            }
        }
    }
}

#Preview {
    PagingDotsView(selectedPage: .constant(0))
}
