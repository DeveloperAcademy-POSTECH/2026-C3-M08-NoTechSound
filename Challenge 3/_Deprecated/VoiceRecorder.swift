import Foundation
import AVFoundation

class VoiceRecorder: NSObject, AVAudioRecorderDelegate, AVAudioPlayerDelegate {
    let audioSession = AVAudioSession.sharedInstance()
    let audioEngine = AVAudioEngine()
    var audioFile: AVAudioFile?
    
    
    // 아래 두 개 없어질 예정
    private var audioRecorder: AVAudioRecorder?
    private var audioPlayer: AVAudioPlayer?
    
    private func getFileURL(for currentIndex: Int) -> URL? {
        let fileManager = FileManager.default
        let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
        
        return documentsURL.appending(path: "sentence_\(currentIndex).wav")
    }
    
    // 앱 실행 시 호출하기
    func configureAudioSession() {
        do {
            try audioSession.setCategory(.playAndRecord, options: .bluetoothHighQualityRecording)
        } catch {
            print("오디오 세션 구성 실패: \(error)")
        }
        
        do {
            try audioSession.setAllowHapticsAndSystemSoundsDuringRecording(false)
        } catch {
            print("시스템 햅틱 및 소리 비활성화 실패: \(error)")
        }
        
        do {
            try audioSession.setPrefersNoInterruptionsFromSystemAlerts(true)
        } catch {
            print("시스템 알림 쉴드 설정 실패: \(error)")
        }
        
        do {
            try audioSession.setPrefersInterruptionOnRouteDisconnect(true)
        } catch {
            print("루트 연결 해제 시 쉴드 설정 실패: \(error)")
        }
    }
    
    func activateAudioSession() {
        do {
            try audioSession.setActive(true)
        } catch {
            print("오디오 세션 활성화 실패: \(error)")
        }
    }
    
    func startRecording(for currentIndex: Int) {
        activateAudioSession()
        
  //      let inputNode = audioEngine.inputNode
  //      let bus = 0
        
        // var hardwareFormat
        
        guard let fileURL = getFileURL(for: currentIndex) else { return }
        
        let settings: [String:Any] = [
            AVFormatIDKey: kAudioFormatLinearPCM,
            AVSampleRateKey: 16000.0,
            AVNumberOfChannelsKey: 1,
            AVLinearPCMBitDepthKey: 16,
            AVLinearPCMIsBigEndianKey: false,
            AVLinearPCMIsFloatKey: false
        ]
        
        do {
            audioFile = try AVAudioFile(forWriting: fileURL, settings: settings)
            // inputNode.installTap(onBus: bus, bufferSize: 1024, format: )
        } catch {
            print("녹음 시작 실패 \(error)")
        }
    }
}

