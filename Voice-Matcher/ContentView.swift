// ContentView.swift


import SwiftUI

struct ContentView: View {
    
    @StateObject private var manager = SpeechMatcherManager()
    @ObservedObject private var recordingManager: RecordingManager
    @ObservedObject private var matchingManager: MatchingManager
    @ObservedObject private var playbackManager: PlaybackManager
    
    init() {
        let m = SpeechMatcherManager()
        _manager = StateObject(wrappedValue: m)
        _recordingManager = ObservedObject(wrappedValue: m.recordingManager)
        _matchingManager = ObservedObject(wrappedValue: m.matchingManager)
        _playbackManager = ObservedObject(wrappedValue: m.playbackManager)
    }
    
    var body: some View {
        VStack(spacing: 32) {
            
            Text("현재 단계: \(manager.matchingManager.currentStageIndex + 1) / \(manager.matchingManager.targetStages.count)")
                .font(.headline)
                .foregroundStyle(.blue)
            
            // MARK: - 단어 매칭 상태 표시
            HStack(spacing: 12) {
                ForEach(
                    Array(manager.matchingManager.targetStages[manager.matchingManager.currentStageIndex].enumerated()), id: \.offset) { index, word in
                        Text(word)
                            .font(.title2.bold())
                            .foregroundColor(index <= manager.matchingManager.currentIndex ? .green : .gray)
                    }
            }
            
            // MARK: - 실시간 인식 텍스트
            VStack(alignment: .leading, spacing: 8) {
                Text("인식된 텍스트")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(manager.recordingManager.recognizedText.isEmpty ? "…" : manager.recordingManager.recognizedText)
                    .font(.body)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
            }
            .padding(.horizontal)
            
            // MARK: - 현재 매칭 인덱스
            Text("currentIndex: \(manager.matchingManager.currentIndex)")
                .font(.caption)
                .foregroundColor(.secondary)
            
            // MARK: - 에러 메시지
            if let error = manager.recordingManager.errorMessage {
                Text(error)
                    .font(.caption)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            
            // MARK: - 녹음 제어 버튼
            Button(action: {
                if manager.recordingManager.isRecording {
                    manager.stopRecording()
                } else {
                    manager.startRecording()
                }
            }) {
                Text(manager.recordingManager.isRecording ? "녹음 종료" : "녹음 시작")
                    .font(.headline)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 12)
                    .background(manager.recordingManager.isRecording ? Color.red : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            // MARK: - 다시듣기 버튼
            Button(action: {
                if manager.playbackManager.isPlaying {
                    manager.stopPlayback()
                } else {
                    manager.playCurrentRecording()
                }
            }) {
                Text(manager.playbackManager.isPlaying ? "재생중지":"다시듣기")
                    .font(.headline)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 12)
                    .background(manager.playbackManager.isPlaying ? Color.orange : Color.teal)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                
            }
            .disabled(!manager.hasRecording(for: manager.matchingManager.currentStageIndex) || manager.recordingManager.isRecording)
            .opacity(!manager.hasRecording(for: manager.matchingManager.currentStageIndex) || manager.recordingManager.isRecording ? 0.3 : 1.0)
            
        
            
            
            
            
            Button(action: {
                manager.goToNextStage()
            }) {
                Text("다음 단계")
                    .font(.headline)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 12)
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .disabled(!manager.recordingManager.isStageRecorded || manager.matchingManager.isLastStage)
            .opacity(!manager.recordingManager.isStageRecorded || manager.matchingManager.isLastStage ? 0.3 : 1.0)
            
            // 완료 버튼
            Button(action: {
                let allFiles = manager.allRecordingURLs()
                print("ML 전달 준비: \(allFiles)")
            }) {
                Text("결과확인")
                    .font(.headline)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 12)
                    .background(Color.purple)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .disabled(!manager.matchingManager.isCurrentStageComplete || !manager.matchingManager.isLastStage)
            .opacity(!manager.matchingManager.isCurrentStageComplete || !manager.matchingManager.isLastStage ? 0.3 : 1.0)
            
            
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

