//
//  PermissionAlertView.swift
//  Challenge 3
//
//  Created by Jess on 6/10/26.
//

import SwiftUI

struct PermissionAlertView: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        AlertComponent(
            hasTextButton: false,
            title: "마이크 권한이 필요해요",
            content: "목소리 분석을 위해 마이크 접근 권한이\n필요해요. 설정에서 허용해 주세요.\n\n설정 > 앱 > Sync",
            primaryLabel: "설정으로 이동",
            secondaryLabel: "닫기",
            primaryAction: {
                isPresented = false
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    UIApplication.shared.open(url)
                }
            },
            secondaryAction: {
                isPresented = false
            }
        )
    }
}

#Preview {
    PermissionAlertView(isPresented: .constant(true))
}
