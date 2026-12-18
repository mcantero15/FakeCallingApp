import SwiftUI

struct ContactsView: View {
    @Environment(ContactsViewModel.self) var contactsViewModel
    @State private var path = NavigationPath()
    
    private var sortedContacts : [ContactModel] {
        contactsViewModel.localContacts.sorted { $0.lastname < $1.lastname }
    }
    
    private var sectionHeaders : [Character] {
        var result = [Character]()
        for contact in sortedContacts {
            let initial = contact.lastname.isEmpty ? contact.firstname.first : contact.lastname.first
            if let character = initial, !result.contains(character) {
                result.append(character)
            }
        }
        return result
    }
    
    
    var body: some View {
        NavigationStack(path: $path){
            List{
                ForEach(sectionHeaders, id: \.self) { character in
                    Section(header: Text(String(character))) {
                        ForEach(sortedContacts.filter{ contact in
                            let initial = contact.lastname.isEmpty ? contact.firstname.first : contact.lastname.first
                            return initial == character
                        }) { contact in
                            Button {
                                path.append(contact)
                            } label: {
                                ContactListRowView(contact: contact)
                                    .contentShape(Rectangle())
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                        }
                        
                    }
                    
                }
            }
            .navigationTitle("Contacts")
            .listStyle(.plain)
            .navigationDestination(for: ContactModel.self) { contact in
                ContactDetailView(contact: contact)
            }
            
        }
    }
}

#Preview {
    ContactsView()
        .environment(ContactsViewModel())
}
