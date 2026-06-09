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
    var currentTime: Double = 0.0       // 현재 재생 위치 (초)
    var duration: Double = 0.0          // 전체 재생 길이 (초)
    
    
    // MARK: - Callbacks
    // 재생 중 버퍼 캡처 시 WaveformManager로 전달
    var onBufferCaptured: ((AVAudioPCMBuffer) -> Void)?
    
    // MARK: - Private Properties
    private var audioEngine = AVAudioEngine()
    private var playerNode = AVAudioPlayerNode()
    
    // MARK: - Public Methods
    
    //크게 play와 stop 두가지 존재
    
    /// 특정 URL의 녹음 파일 재생
    func play(url: URL) {
        do {
            // iOS 오디오 세션 설정
            // 1. 앱의 공유 오디오 세션 가져오기
            let session = AVAudioSession.sharedInstance()
            
            // 2. 재생 모드로 설정
            try session.setCategory(.playback, mode: .default)
            
            // 3. 세션 활성화 (이제 재생 가능)
            try session.setActive(true)
          

            let audioFile = try AVAudioFile(forReading: url)
            let format = audioFile.processingFormat
            // 나중에 형식을 맞춰야 하니까 audioFile 파일이 어떤 형식인지 파악해두기

            let frameCount = AVAudioFrameCount(audioFile.length)
            // audiofile의 길이를 파악해두기 (buffer 생성 할 때 활용됨)

            guard let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frameCount) else { return }
            // 파일의 형식을 맞추기
            
            try audioFile.read(into: buffer)
            // 파일을 읽어서 버퍼에 옮기기

            
            // 위에 private var가 있는데 또 변수를 설정하는 이유
            // :재생할 때마다 새로 만들어서 이전 재생 찌꺼기 제거
            audioEngine = AVAudioEngine()
            playerNode = AVAudioPlayerNode()
            
            // 엔진에 플레이어 붙이기
            audioEngine.attach(playerNode)

            
            // 재생 소리가 playerNode → mainMixer → 스피커로 흘러가는 경로 생성
            // mainMixer가 있어야 하는 이유 : iOS가 모든 소리를 반드시 믹서를 거쳐서 출력하도록 설계
            let mainMixer = audioEngine.mainMixerNode
            audioEngine.connect(playerNode, to: mainMixer, format: format)

            
            // 재생 중 소리를 1024개씩 캡처해서 WaveformManager로 전달 (파형 업데이트용)
            // [weak self]: 순환참조 방지
            mainMixer.installTap(onBus: 0, bufferSize: 1024, format: mainMixer.outputFormat(forBus: 0))
            { [weak self] buffer, _ in Task
                { @MainActor in self?.onBufferCaptured?(buffer)
                    self?.currentTime += Double(buffer.frameLength) / buffer.format.sampleRate
                }
            }
            
            // 순환참조 방지를 위해 weak self 구조

            try audioEngine.start()
            duration = Double(buffer.frameLength) / audioFile.processingFormat.sampleRate
            currentTime = 0.0

            //buffer 재생 다 끝나면 자동으로 stop() 호출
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
        playerNode.stop()                               // 재생 멈추기
        audioEngine.mainMixerNode.removeTap(onBus: 0)   // 도청기 제거
        audioEngine.stop()
        isPlaying = false
        currentTime = 0
    }
}

