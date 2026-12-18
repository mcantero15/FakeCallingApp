import SwiftUI

struct ContactListRowView: View {
    let contact: ContactModel
    var body: some View {
        HStack{
            Text("\(contact.firstname) \(contact.lastname)")
            Spacer()
        }
    }
}

#Preview {
    ContactListRowView(contact: ContactModel(firstname: "Mary", lastname: "Can", phonenumbers: []))
}
