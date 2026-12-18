import SwiftUI

struct OptionListRowView: View {
    
    let option: CallOptionModel
    let phoneSymbol: String
    
    var body: some View {
        HStack {
            Image(systemName: phoneSymbol)
                .foregroundColor(Color(UIColor.systemGray4))
                .padding(.bottom)
                .padding(.trailing, 5)
                .font(.caption)
                
            VStack(alignment: .leading) {
                Text(option.name)
                    .bold()
                
                Text(option.callerName)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Text(option.duration)
                .foregroundStyle(.gray)
            
            Image(systemName: option.icon)
                .foregroundStyle(.blue)
            
        }
    }
}

#Preview {
    OptionListRowView(
        option: CallOptionModel(type: "Outgoing", name: "Ask for a ride", fileName: "Recording 1", duration: "0:00", callerName: "Amy"),
        phoneSymbol: "phone.arrow.up.right.fill"
    )
}
