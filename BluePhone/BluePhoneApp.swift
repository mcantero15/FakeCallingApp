import SwiftUI

@main
struct BluePhoneApp: App {
    @State var callOptionViewModel: CallOptionViewModel = CallOptionViewModel()
    @State private var contactsViewModel: ContactsViewModel = ContactsViewModel()
    
    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.shadowColor = .black.withAlphaComponent(0.3)
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some Scene {
        WindowGroup {
            MainView()
                .environment(callOptionViewModel)
                .environment(contactsViewModel)
        }
    }
}
