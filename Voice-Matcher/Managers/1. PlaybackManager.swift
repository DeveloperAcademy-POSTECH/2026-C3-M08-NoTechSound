//
//  PlaybackManager.swift
//  Voice-Matcher
//

import Foundation
import AVFoundation

@MainActor
@Observable

class PlaybackManager: NSObject {
    
    // MARK: - Published Properties
     var isPlaying: Bool = false          // 재생 중 여부
     var errorMessage: String? = nil      // 에러 메시지 (없으면 nil)
    
    
    // MARK: - Callbacks
    var onBufferCaptured: ((AVAudioPCMBuffer) -> Void)?
    
    // MARK: - Private Properties
    private var audioEngine = AVAudioEngine()
    private var playerNode = AVAudioPlayerNode()
    
    // MARK: - Public Methods
    
    /// 특정 URL의 녹음 파일 재생
    func play(url: URL) {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default)
            try session.setActive(true)

            let audioFile = try AVAudioFile(forReading: url)
            let format = audioFile.processingFormat
            let frameCount = AVAudioFrameCount(audioFile.length)

            guard let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frameCount) else { return }
            try audioFile.read(into: buffer)

            audioEngine = AVAudioEngine()
            playerNode = AVAudioPlayerNode()
            audioEngine.attach(playerNode)

            let mainMixer = audioEngine.mainMixerNode
            audioEngine.connect(playerNode, to: mainMixer, format: format)

            mainMixer.installTap(onBus: 0, bufferSize: 1024, format: mainMixer.outputFormat(forBus: 0)) { [weak self] buffer, _ in
                Task { @MainActor in
                    self?.onBufferCaptured?(buffer)
                }
            }

            try audioEngine.start()

            playerNode.scheduleBuffer(buffer, completionCallbackType: .dataPlayedBack) { _ in
                Task { @MainActor [weak self] in
                    self?.stop()
                }
            }

            playerNode.play()
            isPlaying = true

        } catch {
            errorMessage = "재생 실패: \(error.localizedDescription)"
        }
    }
    
    /// 재생 중지
    func stop() {
        playerNode.stop()
        audioEngine.mainMixerNode.removeTap(onBus: 0)
        audioEngine.stop()
        isPlaying = false
    }
}
