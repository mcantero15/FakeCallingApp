import SwiftUI
import Contacts

struct ContactDetailView: View {
    let contact: ContactModel
    
    var body: some View {
        VStack{
            Spacer()
            
            Image(systemName: "person.circle.fill")
                .foregroundStyle(Color(UIColor.systemGray))
                .font(.system(size: 120))
            
            Text("\(contact.firstname) \(contact.lastname)")
                .font(.largeTitle)
                .foregroundColor(Color.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            HStack {
                Spacer()
                
                ContactActionMenu(symbol: "message.fill", label: "message", numbers: contact.phonenumbers, action: sendMessage)
                
                ContactActionMenu(symbol: "phone.fill", label: "mobile", numbers: contact.phonenumbers, action: call)
                
                
                ContactActionMenu(symbol: "video.fill", label: "FaceTime", numbers: contact.phonenumbers, action: faceTime)
                
                Spacer()
            }
            
            Spacer()
        }.toolbar(.hidden, for: .tabBar)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background{
                Rectangle()
                    .fill(Color(UIColor.systemGray2).gradient)
                    .ignoresSafeArea()
            }
        
    }
    
    //MARK: - Private
    
    private func sendMessage(to number: String) {
        let body = "This is a test message"
        let sms = "sms:\(number)&body=\(body)"
        guard let encoded = sms.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: encoded) else { return }
        UIApplication.shared.open(url)
    }
    
    private func call(number: String) {
        guard let url = URL(string: "tel:\(number)"),
              UIApplication.shared.canOpenURL(url) else { return }
        UIApplication.shared.open(url)
    }
    
    private func faceTime(number: String) {
        guard let url = URL(string: "facetime://\(number)"),
              UIApplication.shared.canOpenURL(url) else { return }
        UIApplication.shared.open(url)
    }
}

// MARK: - Supporting Views

private struct ContactActionMenu: View {
    let symbol: String
    let label: String
    let numbers: [CNLabeledValue<CNPhoneNumber>]
    let action: (String) -> Void
    
    var body: some View {
        Menu {
            ForEach(numbers, id: \.self) { contactNum in
                Button(contactNum.value.stringValue) {
                    action(contactNum.value.stringValue)
                }
            }
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(.gray)
                    .frame(width: 75, height: 60)
                VStack(spacing: 5) {
                    Image(systemName: symbol)
                        .font(.title2)
                        .foregroundStyle(.white)
                    Text(label)
                        .foregroundStyle(.white)
                        .font(.caption)
                        .bold()
                }
            }
        }
        .menuStyle(ButtonMenuStyle())
    }
}

#Preview {
    ContactDetailView(contact: ContactModel(firstname: "Brother From the Same Mother 👨‍👩‍👧", lastname: nil, phonenumbers: []))
}
