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
                Image(playbackManager.isPlaying ? "StartedPlay" : "StartPlay")
                    .resizable()
                    .frame(width: 30, height: 30)
            }
            
            // 프로그레스 바
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 50)
                        .fill(Color("Gray500"))
                        .frame(width: 316, height: 6)
                        //.padding(.trailing, 103)
                        //.padding(.horizontal, 1)

                    
                    RoundedRectangle(cornerRadius: 50)
                        .fill(Color("Gray50"))
                        .frame(width: min(316 * CGFloat(progress), 316), height: 6)
                }
        }
        .frame(width: 362, height: 30)
        //.padding(.horizontal, 20)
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
