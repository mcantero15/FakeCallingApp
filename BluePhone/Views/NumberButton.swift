import SwiftUI

struct NumberButton: View {
    @Environment(\.action) var action: (String) -> Void
    let key: String
    
    var body: some View {
        Button {
            action(key)
        } label: {
            ZStack {
                Circle()
                    .fill(Color(hue: 1.0, saturation: 0.997, brightness: 0.001, opacity: 0.133))
                Text(key)
                    .font(.largeTitle)
                    .foregroundStyle(.black)
            }
        }
    }
}

// MARK: - Environment

struct NumberButtonKey: EnvironmentKey {
    static var defaultValue: (String) -> Void {{ _ in }}
}

extension EnvironmentValues {
    var action: (String) -> Void {
        get {self[NumberButtonKey.self] }
        set {self[NumberButtonKey.self] = newValue }
    }
}


#Preview {
    NumberButton(key: "1")
        .frame(width: 100, height: 100)
}
