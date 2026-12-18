import Foundation
import Contacts
import Observation

@Observable
class ContactsViewModel {
    var localContacts: [ContactModel] = []
    
    /// Loads user contacts in the background
    @MainActor
    func loadContacts() async {
        do {
            let store = CNContactStore()
            
            // Request Permission
            try await store.requestAccess(for: .contacts)
            
            // Contact properties to retrieve
            let keys: [CNKeyDescriptor] = [CNContactPhoneNumbersKey, CNContactGivenNameKey, CNContactFamilyNameKey] as [CNKeyDescriptor]
            
            let fetchRequest = CNContactFetchRequest(keysToFetch: keys)
            
            // build contacts array in a background thread
            let contacts = try await Task.detached {
                var result : [ContactModel] = []
                try store.enumerateContacts(with: fetchRequest) { contact, _ in
                    result.append(ContactModel(firstname: contact.givenName,
                                               lastname: contact.familyName,
                                               phonenumbers: contact.phoneNumbers))
                }
                return result
            }.value
            
            self.localContacts = contacts
            
        } catch {
            print("Failed to load contacts: \(error)")
            
        }
        
    }
}
