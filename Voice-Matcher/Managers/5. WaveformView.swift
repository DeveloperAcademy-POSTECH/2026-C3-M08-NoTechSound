//
//  5. WaveformView.swift
//  Voice-Matcher
//
//  Created by Jess on 6/4/26.
//


import SwiftUI

struct WaveformView: View {
    
    let samples: [Float]
    let isActive: Bool          // 녹음 중 or 재생 중 여부
    
    var body: some View {
        if samples.isEmpty {
            EmptyView()
        } else {
            GeometryReader { geometry in
                HStack(alignment: .center, spacing: 3) {
                    ForEach(samples.indices, id: \.self) { index in
                        RoundedRectangle(cornerRadius: 2)
                            .fill(isActive ? Color.blue : Color.gray.opacity(0.4))
                            .frame(
                                width: 4,
                                height: max(4, CGFloat(samples[index]) * geometry.size.height * 80)
                            )
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            }
            .frame(height: 80)
            .padding(.horizontal)
        }
    }
}
