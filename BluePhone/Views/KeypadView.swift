import SwiftUI

struct KeypadView: View {
    @State private var input: String = ""
    
    var body: some View {
        VStack {
            Spacer()
            
            Text(input)
                .font(.largeTitle)
                .frame(height: 50)
            
            Grid{
                PhoneGridRow(labels: ["1", "2", "3"])
                PhoneGridRow(labels: ["4", "5", "6"])
                PhoneGridRow(labels: ["7", "8", "9"])
                PhoneGridRow(labels: ["*", "0", "#"])
            }.environment(\.action, numberPadAction)
                .padding(.top, 40.0)
            
            HStack {
                Spacer()
                Spacer()
                Button{
                    guard let url = URL(string: "tel:\(input)"),
                          UIApplication.shared.canOpenURL(url) else { return }
                    UIApplication.shared.open(url)
                } label: {
                    ZStack {
                        Circle()
                            .fill(Color(UIColor.blue))
                            .frame(width: 80, height: 80)
                        Image(systemName: "phone.fill")
                            .foregroundColor(Color.white)
                            .font(.title)
                    }
                }.padding(.leading, 30.0)
                
                Button {
                    if !input.isEmpty {
                        input.removeLast()
                    }
                } label: {
                    Text(verbatim: "\u{232B}")
                        .foregroundStyle(.black)
                        .font(.largeTitle)
                }.padding()
                Spacer()
            }
            
            Spacer()
            
        }.padding()
    }
    
    
    private func numberPadAction(_ key: String){
        input += key
    }
    
}

#Preview {
    KeypadView()
}
