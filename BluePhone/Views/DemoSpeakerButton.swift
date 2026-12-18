import SwiftUI
import AVFoundation

struct DemoSpeakerButton: View {
    @State private var isSpeakerOn: Bool = false
    @State private var audioPlayer: AVAudioPlayer?
    
    var body: some View {
        VStack {
            Button("play") {
                playSound()
            }
            .padding()
            
            
            Button {
                isSpeakerOn.toggle()
                toggleSpeaker(isOn: isSpeakerOn)
            } label: {
                Image(systemName: "speaker.wave.2.fill")
                    .font(.largeTitle)
            }
            .padding()
        }.onAppear{
            prepareAudioPlayer()
        }
    }
    
    
    private func configureAudioSession() {
        let audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker, .allowBluetoothHFP])
            try audioSession.setActive(true)
        } catch {
            print("DemoSpeakerButton: failed to configure audio session — \(error)")
        }
    }
    
    private func toggleSpeaker(isOn: Bool) {
        let audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.overrideOutputAudioPort(isOn ? .speaker : .none)
        } catch {
            print("DemoSpeakerButton: failed to toggle speaker — \(error)")
        }
    }
    
    
    private func prepareAudioPlayer() {
        guard let soundFile = NSDataAsset(name: "helpAlarm") else {
            print("DemoSpeakerButton: could not find helpAlarm audio asset")
            return
        }
        do {
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer?.prepareToPlay()
            
        } catch  {
            print("DemoSpeakerButton: failed to prepare audio player — \(error)")
        }
    }
    
    private func playSound() {
        configureAudioSession()
        audioPlayer?.play()
    }
}

#Preview {
    DemoSpeakerButton()
}
