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
    
    private let barHeight: CGFloat = 80
    
    var body: some View {
        HStack(alignment: .center, spacing: 3) {
            ForEach(samples.indices, id: \.self) { index in
                RoundedRectangle(cornerRadius: 2)
                    .fill(isActive ? Color.green : Color.gray.opacity(0.3))
                    .frame(
                        width: 4,
                        height: max(3, CGFloat(samples[index]) * barHeight * 30)
                    )
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: barHeight)
        .padding(.horizontal)
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

