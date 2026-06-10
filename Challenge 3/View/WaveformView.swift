//
//  WaveformView.swift
//  Voice-Matcher
//
//  Created by Jess on 6/4/26.
//


import SwiftUI

struct WaveformView: View {
    
    let samples: [Float]        // (막대 높이 데이터 11개, WaveformManager에서 받아옴)
    let isActive: Bool          // 녹음 중 or 재생 중 여부
    
    private let barHeight: CGFloat = 56  // 파형 컨테이너 높이
    
    var body: some View {
        HStack(alignment: .center) {
            ForEach(samples.indices, id: \.self) { index in
                RoundedRectangle(cornerRadius: 2)
                    .fill(Color("Gray100"))
                    .frame(
                        width: 3,
                        height: min(48, max(12, CGFloat(samples[index]) * 30 * barHeight))
                        //  소리 없을 때도 최소 높이 4pt 유지
                        // samples[index] : RMS값 (0.0 ~ 0.1 사이 아주 작은 수)
                        // * 30 : 화면에 보이도록 증폭
                        // * barHeight : 컨테이너 높이(80pt) 기준으로 실제 픽셀값으로 변환 = 컨테이너 높이 비율을 맞춤
                    )
            }
        }
        .frame(maxWidth: 101)
        .frame(maxHeight: barHeight)
        .padding(.horizontal)
    }
}

#Preview {
    WaveformView(samples: Array(repeating: 0.05, count: 11), isActive: true
    )
    .background(Color("Gray900"))
}
