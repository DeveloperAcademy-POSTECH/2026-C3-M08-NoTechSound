//
//  AudioPlayerView.swift
//  Challenge 3
//
//  Created by Jess on 6/9/26.
//

import SwiftUI

struct AudioPlayerView: View {
    
    let playbackManager: PlaybackManager
    let onPlay: () -> Void
    let onStop: () -> Void
    
    
    // 전체 길이 대비 현재 재생 위치 비율 (0.0 ~ 1.0)
    // duration이 0이면 0 반환 (재생 전 크래시 방지)
    private var progress: Double {
        guard playbackManager.duration > 0 else { return 0 }
        return playbackManager.currentTime / playbackManager.duration
    }
    
    
    var body: some View {
        HStack(spacing: 13.5) {
            
            // 재생/일시정지 버튼
            Button(action: {
                if playbackManager.isPlaying {
                    onStop()
                } else {
                    onPlay()
                }
            }) {
                Image(systemName: playbackManager.isPlaying ? "pause.fill" : "play.fill")
                    .resizable()
                    .frame(width: 14, height: 14)
                    .foregroundStyle(Color("Main500"))
            }
            
            // 프로그레스 바
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color("Gray700"))
                        .frame(height: 3)
                    
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color("Main500"))
                        .frame(width: min(geometry.size.width * progress, geometry.size.width), height: 3)
                }
                .frame(maxHeight: .infinity)
            }
            .frame(height: 3)
        }
        .frame(width: 350, height: 52)
        .padding(.horizontal, 20)
    }
    }

#Preview {
    AudioPlayerView(
        playbackManager: PlaybackManager(),
        onPlay: {},
        onStop: {}
    )
    .background(Color("Gray900"))
}
