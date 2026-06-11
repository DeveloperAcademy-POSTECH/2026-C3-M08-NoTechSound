
//
//  SpeechMatcherManager.swift
//  Voice-Matcher
//
//  Created by Jess on 6/2/26.
//
// 필요한 Info.plist 권한:
// - NSMicrophoneUsageDescription: 마이크 사용 권한
// - NSSpeechRecognitionUsageDescription: 음성 인식 사용 권한

import Foundation
import AVFoundation
import Speech


@MainActor
@Observable

class SpeechMatcherManager: NSObject {
    
    // MARK: - Published Properties
    var playbackManager = PlaybackManager()
    var matchingManager = MatchingManager()
    var recordingManager = RecordingManager()
    var waveformManager = WaveformManager()
    
    
    // MARK: - Callbacks
    var onMatchingUpdated: ((Int)->Void)?
    var onStageComplete: (() -> Void)?  // 마지막 단어 매칭 시 호출
    
    
    // MARK: - Init
    override init() {
        super.init()
        recordingManager.onTextRecognized = { [weak self] text in
            guard let self = self else { return }
            Task { @MainActor in
            let newIndex = self.matchingManager.checkMatching(recognizedText: text)
                
                print("newIndex: \(newIndex), matchingManager.currentIndex: \(self.matchingManager.currentIndex)")
                print("인식텍스트: \(text), newIndex: \(newIndex), currentStageWords: \(self.matchingManager.currentStageWords)")
                
            if newIndex > self.matchingManager.currentIndex {
                self.matchingManager.currentIndex = newIndex
                self.onMatchingUpdated?(newIndex)  // 매칭 인덱스 업데이트를 외부(RecordingViewModel)에 전달
                
               // print("currentIndex: \(self.matchingManager.currentIndex), count: \(self.matchingManager.currentStageWords.count), isComplete: \(self.matchingManager.isCurrentStageComplete)")
                if self.matchingManager.isCurrentStageComplete {
                    self.onStageComplete?()
                }
            }
        }
    }
        
        recordingManager.onBufferCaptured = { [weak self] buffer in
            guard let self = self else { return }
            Task { @MainActor in
                self.waveformManager.process(buffer: buffer)
            }
        }

        playbackManager.onBufferCaptured = { [weak self] buffer in
            guard let self = self else { return }
            Task { @MainActor in
                self.waveformManager.process(buffer: buffer)
            }
        }
    }
    
    
    // MARK: - Public Methods
    /// 녹음시작
    func startRecording() {
        recordingManager.startRecording(for: matchingManager.currentStageIndex)
    }
    
    /// 녹음종료
    func stopRecording() {
        recordingManager.stopRecording(for: matchingManager.currentStageIndex)
    }
    
    // 다음단계로 이동
    func goToNextStage() {
        if recordingManager.isRecording { stopRecording() }
        matchingManager.goToNextStage()
        recordingManager.recognizedText = ""
        recordingManager.isStageRecorded = false
        recordingManager.errorMessage = nil
        waveformManager.reset()
    }
    
    
    //MARK: - Playback (다시듣기)
    /// 특정 단계 녹음 파일 재생
    /// 특정 단계 녹음 존재 여부 확인
    func hasRecording(for stageIndex: Int) -> Bool {
        return recordingManager.recordingURLs[stageIndex] != nil
    }
    
    func playRecording(for stageIndex: Int) {
        guard let url = recordingManager.recordingURLs[stageIndex] else {
            recordingManager.errorMessage = "\(stageIndex + 1) 단계의 녹음 파일이 없습니다."
            return
        }
        playbackManager.play(url: url)
    }
    
    /// 재생 중지
    func stopPlayback() {
        playbackManager.stop()
    }
    
    /// 현재 단계 녹음 다시 듣기
    func playCurrentRecording() {
        playRecording(for: matchingManager.currentStageIndex)
    }
    
    /// 모든 녹음 파일 URL 반환 (ML 전달용)
    func allRecordingURLs() -> [Int: URL] {
        return recordingManager.recordingURLs
    }
    
    /// 모든 녹음 파일을 순서대로 하나로 합치기 (ML 전달용)  // 새로운 통합 파일로 덮어씌워짐
    func mergeAllRecordings() -> URL? {
        let urls = (0..<5).compactMap { recordingManager.recordingURLs[$0] }
        guard !urls.isEmpty else { return nil }
        
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let outputURL = docs.appendingPathComponent("merged_recording.wav")
        
        // 기존 합본 파일 있으면 삭제
        try? FileManager.default.removeItem(at: outputURL)
        
        do {
            let firstFile = try AVAudioFile(forReading: urls[0])
            let format = firstFile.processingFormat
            let outputFile = try AVAudioFile(forWriting: outputURL, settings: firstFile.fileFormat.settings)
            
            for url in urls {
                let file = try AVAudioFile(forReading: url)
                let frameCount = AVAudioFrameCount(file.length)
                guard let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frameCount) else { continue }
                try file.read(into: buffer)
                try outputFile.write(from: buffer)
            }
            
            recordingManager.clearAllRecordings()  // 원본 각 단계의 파일 삭제
            
            return outputURL
        } catch {
            print("파일 합치기 실패: \(error.localizedDescription)")
            return nil
        }
    }
    
}
