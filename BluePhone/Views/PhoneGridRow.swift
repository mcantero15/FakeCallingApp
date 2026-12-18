import SwiftUI

struct PhoneGridRow: View {
    let labels : [String]
    
    var body: some View {
        HStack(spacing: 25){
            ForEach(labels, id: \.self) { label in
                NumberButton(key: label)
            }
        }
    }
}

#Preview {
    PhoneGridRow(labels: ["1", "2", "3"])
        .frame(width: 300, height: 100)
}
