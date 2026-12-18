import Contacts
import SwiftUI
import AVFAudio
import TranscriptionKit

struct CallingSessionView: View {
    var action: () -> Void
    var iscalling: Bool
    let call : CallOptionModel
    
    @State private var audioPlayer: AVAudioPlayer?
    @State private var isContactViewPresented = false
    @State var speechRecognizer = SpeechRecognizer()
    @State var locationManager = LocationManager()
    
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
                        Text("calling mobile...")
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
                
                Grid(alignment: .center, horizontalSpacing: 30, verticalSpacing: 10) {
                    GridRow{
                        SessionButtonView(caption: "Speaker", symbol: "speaker.wave.3.fill", buttonColor: .systemGray2)
                        Button {
                            sendLocationMessage()
                        } label: {
                            SessionButtonView(caption: "Location", symbol: "location.fill", buttonColor: .systemGray2)
                        }
                        
                        Button {
                            playSound(soundName: "helpAlarm")
                            
                        } label: {
                            SessionButtonView(caption: "Alarm", symbol: "speaker.badge.exclamationmark.fill", buttonColor: .systemGray2)
                        }
                        
                    }
                    
                    GridRow{
                        Button {
                            isContactViewPresented = true
                        } label: {
                            SessionButtonView(caption: "Contacts", symbol: "person.circle.fill", buttonColor: .systemGray2)
                        }
                        EndButtonView(action: action)
                        Button {
                            sendMessage(to: "6098017249", body: "I am at ")
                        } label: {
                            SessionButtonView(caption: "Message", symbol: "message.fill", buttonColor: .systemGray2)
                        }
                    }
                }
                .padding()
            }
            .padding(.horizontal)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .tabBar)
        .sheet(isPresented: $isContactViewPresented, content: {
            ContactsView()
        })
        .onAppear{
            startRecording()
        }
        .onDisappear {
            stopRecording()
        }
        
    }
    
    
    // MARK: -
    
    private func sendLocationMessage() {
        let number = ""
        let body = "\(locationManager.location?.coordinate.latitude ?? 0.0), \(locationManager.location?.coordinate.longitude ?? 0.0)"
        sendMessage(to: number, body: body)
    }
    
    private func sendMessage(to number: String, body: String) {
        let sms = "sms:\(number)&body=\(body)"
        guard let strURL = sms.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: strURL) else { return }
        UIApplication.shared.open(url)
    }
    
    private func playSound(soundName: String) {
        guard let soundFile = NSDataAsset(name: soundName) else {
            print("CallingSessionView: could not find \(soundName) audio asset")
            return
        }
        do {
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer?.play()
        } catch {
            print("CallingSessionView: failed to play sound — \(error)")
        }
    }
    
    private func startRecording() {
        speechRecognizer.resetTranscript()
        speechRecognizer.startTranscribing()
    }
    
    private func stopRecording() {
        speechRecognizer.stopTranscribing()
        print("hey")
        print(speechRecognizer.transcript)
    }
    
}

#Preview {
    CallingSessionView(
        action: {},
        iscalling: true,
        call: CallOptionModel(type: "Outgoing", name: "Ask for a ride", fileName: "Rec 1", duration: "0:00", callerName: "Amy")
    )
}
