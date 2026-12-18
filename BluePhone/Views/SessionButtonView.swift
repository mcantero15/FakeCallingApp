import SwiftUI

struct SessionButtonView: View {
    let caption : String
    let symbol : String
    let buttonColor: UIColor
    
    var body: some View {
            VStack {
                ZStack {
                    Circle()
                        .fill(Color(buttonColor))
                        .frame(width: 80, height: 80)
                    Image(systemName: symbol)
                        .font(.title)
                        .foregroundStyle(.white)
                }
                Text(caption)
                    .foregroundStyle(Color(UIColor.white))
            }
    }
}

#Preview {
    SessionButtonView(caption: "Speaker", symbol: "speaker.wave.3.fill",buttonColor:.systemGray2)
}
