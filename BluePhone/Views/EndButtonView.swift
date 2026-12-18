import SwiftUI

struct EndButtonView: View {
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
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
                Text("End")
                    .foregroundStyle(Color(UIColor.white))
            }
        }
    }
}

struct EndButtonKey: EnvironmentKey {
    static var defaultValue: () -> Void {{}}
}

extension EnvironmentValues {
    var endAction: () -> Void {
        get{self[EndButtonKey.self]}
        set{self[EndButtonKey.self] = newValue}
    }
}

#Preview {
    EndButtonView(action: {})
}
