import SwiftUI
import AVFAudio

struct AlarmView: View {
    @State private var isPlaying = false
    @State private var audioPlayer: AVAudioPlayer?
    
    var body: some View {
        HStack {
            Button(action: toggleAlarm) {
                Text("ALARM")
            }
            .buttonStyle(AlarmButtonStyle(isplaying: isPlaying))
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
    }
    
    private func toggleAlarm() {
        if isPlaying {
            audioPlayer?.pause()
        } else {
            playAlarm()
        }
        isPlaying.toggle()
    }
    
    private func playAlarm() {
        guard let soundfile = NSDataAsset(name: "helpAlarm") else {
            print("AlarmView: could not find helpAlarm audio asset.")
            return
        }
        
        do {
            audioPlayer = try AVAudioPlayer(data: soundfile.data)
            audioPlayer?.play()
        } catch {
            print("AlarmView: failed to play alarm — \(error)")
        }
    }
}

// MARK: - Button Style

struct AlarmButtonStyle: ButtonStyle {
    var isplaying: Bool
    
    func makeBody(configuration: Configuration) -> some View {
        ZStack{
            Circle().fill(Color("AlarmButton").shadow(.drop(color: .black, radius: isplaying ? 0 : 1, x: -2, y: isplaying ? 9 : 13)))
                .frame(width: 300, height: isplaying ? 280 : 300)
                .opacity(isplaying ? 0.94 : 1)
            configuration.label.bold()
                .offset(y: isplaying ? 1.5 : 0)
                .foregroundStyle(Color("AlarmFont")).font(.system(size: 50))
        }
        .animation(.linear(duration: 0.2), value: isplaying)
    }
        
}

#Preview {
    AlarmView()
}
