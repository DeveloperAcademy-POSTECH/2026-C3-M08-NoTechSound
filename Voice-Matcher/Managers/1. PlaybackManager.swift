//
//  PlaybackManager.swift
//  Voice-Matcher
//

import Foundation
import AVFoundation
import Combine

@MainActor
class PlaybackManager: NSObject, ObservableObject, AVAudioPlayerDelegate {
    
    // MARK: - Published Properties
    @Published var isPlaying: Bool = false          // 재생 중 여부
    @Published var errorMessage: String? = nil      // 에러 메시지 (없으면 nil)
    
    // MARK: - Private Properties
    private var audioPlayer: AVAudioPlayer?
    
    // MARK: - Public Methods
    
    /// 특정 URL의 녹음 파일 재생
    func play(url: URL) {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default)
            try session.setActive(true)
            
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.delegate = self
            audioPlayer?.play()
            isPlaying = true
        } catch {
            errorMessage = "재생 실패: \(error.localizedDescription)"
        }
    }
    
    /// 재생 중지
    func stop() {
        audioPlayer?.stop()
        audioPlayer = nil
        isPlaying = false
    }
    
    // MARK: - AVAudioPlayerDelegate
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        isPlaying = false
    }
}
