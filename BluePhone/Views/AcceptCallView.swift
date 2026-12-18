import SwiftUI
import AVFAudio

struct AcceptCallView: View {
    
    let call : CallOptionModel
    let router: ReceiveCallRouter
    
    @State private var audioPlayer: AVAudioPlayer?
    @State var isRinging = true
    
    
    var body: some View {
        ZStack {
            Color(UIColor.systemGray)
                .ignoresSafeArea()
            VStack {
                HStack {
                    Image(systemName: "person.circle.fill")
                        .foregroundColor(Color(UIColor.systemGray3))
                        .font(.system(size: 50))
                        .bold()
                    VStack(alignment: .leading) {
                        Text("home")
                            .foregroundColor(Color(UIColor.systemGray3))
                            .font(.headline)
                            .bold()
                        
                        Text(call.callerName)
                            .foregroundColor(.white)
                            .font(.system(size: 40))
                            .bold()
                    }
                    Spacer()
                }
                .padding()
                Spacer()
                
                HStack {
                    Button {
                        stopRinging()
                        router.navigateBack()
                    } label: {
                        VStack {
                            ZStack {
                                Circle()
                                    .fill(Color(UIColor.red))
                                    .frame(width: 80, height: 80)
                                Image(systemName: "phone.down.fill")
                                    .font(.title)
                                    .foregroundStyle(Color.white)
                            }
                            Text("Decline")
                                .foregroundStyle(Color.white)
                        }
                    }
                    Spacer()
                    
                    Button(action: {
                        stopRinging()
                        router.navigate(to: .callingSession(call: call))
                    }, label: {
                        VStack {
                            ZStack {
                                Circle()
                                    .fill(Color(UIColor.blue))
                                    .frame(width: 80, height: 80)
                                Image(systemName: "phone.fill")
                                    .font(.title)
                                    .foregroundStyle(Color.white)
                            }
                            Text("Accept")
                                .foregroundStyle(Color.white)
                        }
                    })
                }
                .padding()
            }
            .padding(.horizontal)
            
        }.navigationBarBackButtonHidden(true)
            .toolbar(.hidden,for: .tabBar)
            .onAppear{
                startRinging()
            }
            .onDisappear{
                stopRinging()
            }
    }

    private func startRinging() {
        guard let soundFile = NSDataAsset(name: "Ringtone") else {
            print("AcceptCallView: could not find Ringtone audio asset")
            return
        }
        do {
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer?.numberOfLoops = -1  // loop until stopped
            audioPlayer?.play()
        } catch {
            print("AcceptCallView: failed to play ringtone — \(error)")
        }
    }
    
    private func stopRinging() {
        audioPlayer?.stop()
        isRinging = false
    }
}

#Preview {
    AcceptCallView(
        call: CallOptionModel(type: "Incoming", name: "Ask for a ride", fileName: "Rec 1", duration: "0:00", callerName: "Amy"),
        router: ReceiveCallRouter()
    )
}
