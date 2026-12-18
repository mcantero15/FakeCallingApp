import SwiftUI

struct MainView: View {
    @Environment(ContactsViewModel.self) private var contactsViewModel
    
    var body: some View {
        
        TabView {
            AlarmView()
                .tabItem { Label("Alarm", systemImage: "speaker.badge.exclamationmark.fill")}
            
            ReceiveCallView()
                .tabItem { Label("Receive", systemImage: "phone.arrow.down.left.fill")}
            
            MapView()
                .tabItem { Label("Map", systemImage: "figure.walk.circle.fill") }
            
            ContactsView()
                .tabItem { Label("Contacts", systemImage: "person.circle.fill")}
            
            KeypadView()
                .tabItem { Label("Keypad", systemImage: "circle.grid.3x3.fill")}
            MakeCallView()
                .tabItem { Label("Call", systemImage: "phone.arrow.up.right.fill")}
        }
        .task{
            await contactsViewModel.loadContacts()
        }
    }
}

struct MainView_Previews: PreviewProvider {
    static var previews: some View {
        TabView {
            MainView()
        }
        .environment(CallOptionViewModel())
        .environment(ContactsViewModel())
        
    }
}
