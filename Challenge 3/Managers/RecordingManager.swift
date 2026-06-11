

//
//  RecordingManager.swift
//  Voice-Matcher
//

import Foundation
import AVFoundation
import Speech

@MainActor
@Observable
class RecordingManager {
    
    // MARK: - Published Properties
    var recognizedText: String = ""      // 실시간 인식된 텍스트
    var isRecording: Bool = false        // 녹음 중 여부
    var isStageRecorded: Bool = false    // 현재 단계 녹음 완료 여부
    var errorMessage: String? = nil      // 에러 메시지 (없으면 nil)
    var isSilenceDetected: Bool = false   // 10초 이상 무음 감지 여부
    
    // MARK: - Private Properties
    private var audioEngine = AVAudioEngine()
    private var speechRecognizer: SFSpeechRecognizer?
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private var audioFile: AVAudioFile?
    private(set) var recordingURLs: [Int: URL] = [:]
    
    private var silenceTimer: Timer?       // 무음감지 타이머
    private var lastSoundTime: Date?       // 마지막으로 소리 감지된 시각
    
    
    // MARK: - Callbacks
    var onTextRecognized: ((String) -> Void)?       // 텍스트 인식될 때마다 호출
    var onBufferCaptured: ((AVAudioPCMBuffer) -> Void)? 
    var onSilenceDetected: (() -> Void)?    // 10초 이상 침묵 감지 되면 호출
    
    // MARK: - Init
    init() {
        speechRecognizer = SFSpeechRecognizer(locale: Locale(identifier: "ko-KR"))
    }
    // MARK: - Private Methods
    
    private func requestPermissions(completion: @escaping (Bool) -> Void) {
        SFSpeechRecognizer.requestAuthorization { authStatus in
            guard authStatus == .authorized else {
                completion(false)
                return
            }
            AVAudioApplication.requestRecordPermission { granted in
                completion(granted)
            }
        }
    }
    
    private func startSpeechRecognition(for stageIndex: Int) throws {
        stopRecording(for: stageIndex)  // 이전 세션 정리
        guard let speechRecognizer = speechRecognizer, speechRecognizer.isAvailable else {
            throw SpeechError.recognizerUnavailable
        }
        
        let audioSession = AVAudioSession.sharedInstance()
        try audioSession.setCategory(.record, mode: .measurement, options: .duckOthers)
        try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
        
        recognitionRequest = SFSpeechAudioBufferRecognitionRequest()
        guard let recognitionRequest = recognitionRequest else {
            throw SpeechError.requestCreationFailed
        }
        
        recognitionRequest.shouldReportPartialResults = true
        
        recognitionTask = speechRecognizer.recognitionTask(with: recognitionRequest) { [weak self] result, error in
            guard let self = self else { return }
            
            if let result = result {
                let text = result.bestTranscription.formattedString
                let isFinal = result.isFinal
                Task { @MainActor in
                    self.recognizedText = text
                    self.onTextRecognized?(text)     // MatchingManager로 전달
                    self.lastSoundTime = Date()      // 단어 입력 받으면 10초 침묵 타이머가 깨지기
                    
                    if isFinal {
                        self.stopRecording(for: stageIndex)
                    }
                    
                }
            }
            
            if let error = error {
                let nsError = error as NSError
                guard nsError.code != 216 else { return }
                Task { @MainActor in
                    self.errorMessage = "인식 오류: \(error.localizedDescription)"
                    print("RecordingManager 에러: \(error.localizedDescription)")
                    
                    self.stopRecording(for: stageIndex)
                }
            }
            
        
        }
        
        let inputNode = audioEngine.inputNode
        let recordingFormat = inputNode.outputFormat(forBus: 0)
        
        let url = recordingURL(for: stageIndex)
        let settings: [String: Any] = [
            AVFormatIDKey: Int(kAudioFormatLinearPCM),
            AVSampleRateKey: recordingFormat.sampleRate,
            AVNumberOfChannelsKey: 1,
            AVLinearPCMBitDepthKey: 16,
            AVLinearPCMIsFloatKey: false,
            AVLinearPCMIsBigEndianKey: false
        ]
        audioFile = try AVAudioFile(forWriting: url, settings: settings, commonFormat: .pcmFormatFloat32, interleaved: false)
        
        inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { [weak self] buffer, _ in
            guard let self = self else { return }
            self.recognitionRequest?.append(buffer)
            try? self.audioFile?.write(from: buffer)
            self.onBufferCaptured?(buffer)
            
        }
        
        audioEngine.prepare()
        try audioEngine.start()
        
        recognizedText = ""
        errorMessage = nil
        isRecording = true
        lastSoundTime = Date()
        
        //1초마다 소리 감지 확인하고, 소리가 감지 안된 시간이 10초를 넘기면 녹음 종료
        silenceTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            Task { @MainActor in
                guard let lastSoundTime = self.lastSoundTime else { return }
                if Date().timeIntervalSince(lastSoundTime) >= 10.0 {
                    self.isSilenceDetected = true
                    self.onSilenceDetected?()
                    self.stopRecording(for: stageIndex)
                }
            }
        }
        
        
        isStageRecorded = false
    }
    
    private func recordingURL(for stageIndex: Int) -> URL {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent("stage_\(stageIndex).wav")
    }
    
    // MARK: - Public Methods
    
    /// 권한 확인 후 녹음 시작
    func startRecording(for stageIndex: Int) {
        requestPermissions { [weak self] granted in
            guard let self = self else { return }
            if granted {
                Task { @MainActor in
                    do {
                        try self.startSpeechRecognition(for: stageIndex)
                    } catch {
                        self.errorMessage = "음성 인식 시작 실패: \(error.localizedDescription)"
                        print("RecordingManager 에러: \(error.localizedDescription)")
                    }
                }
            } else {
                Task { @MainActor in
                    self.errorMessage = "마이크 또는 음성 인식 권한이 없습니다."
                    print("RecordingManager 에러: 마이크 또는 음성 인식 권한이 없습니다.")
                }
            }
        }
    }
    
    /// 녹음 종료
    func stopRecording(for stageIndex: Int) {
        guard isRecording else { return }
        
        audioEngine.stop()
        audioEngine.inputNode.removeTap(onBus: 0)
        recognitionRequest?.endAudio()
        recognitionTask?.cancel()
        recognitionRequest = nil
        recognitionTask = nil
        
        if let audioFile = audioFile {
            recordingURLs[stageIndex] = audioFile.url
            print("저장완료: \(audioFile.url.lastPathComponent)")
        }
        audioFile = nil
        
        
        // 녹음이 종료되면, 침묵 타이머도 새로고침
        silenceTimer?.invalidate()
        silenceTimer = nil
        
        
        
        isRecording = false
        isStageRecorded = true
    }
    
    /// 특정 단계 녹음 존재 여부 확인
    func hasRecording(for stageIndex: Int) -> Bool {
        return recordingURLs[stageIndex] != nil
    }
    
    /// 모든 녹음 파일 URL 반환 (ML 전달용)
    func allRecordingURLs() -> [Int: URL] {
        return recordingURLs
    }
    
    /// 녹음 파일 전체 삭제
    func clearAllRecordings() {
        for (_, url) in recordingURLs {
            try? FileManager.default.removeItem(at: url)
        }
        recordingURLs.removeAll()
        print("모든 녹음 파일 삭제 완료")
    }
    
    
    
    // MARK: - Error Types
    enum SpeechError: Error, LocalizedError {
        case recognizerUnavailable
        case requestCreationFailed
        
        var errorDescription: String? {
            switch self {
            case .recognizerUnavailable: return "음성 인식기를 사용할 수 없습니다."
            case .requestCreationFailed: return "인식 요청 생성에 실패했습니다."
            }
        }
    }
}
