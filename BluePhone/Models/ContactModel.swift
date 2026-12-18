import Foundation
import Contacts
/// A contact loaded from the user's address book
struct ContactModel: Identifiable, Hashable{
    var id: UUID = UUID()
    var firstname: String
    var lastname: String
    var phonenumbers: [CNLabeledValue<CNPhoneNumber>]
    
    init(firstname: String?, lastname: String?, phonenumbers: [CNLabeledValue<CNPhoneNumber>]?) {
        self.firstname = firstname ?? ""
        self.lastname = lastname ?? ""
        self.phonenumbers = phonenumbers ?? []
    }
}
