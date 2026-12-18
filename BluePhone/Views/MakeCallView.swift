import SwiftUI
struct MakeCallView: View {
    @State private var router = MakeCallRouter()
    @Environment(CallOptionViewModel.self) private var callOptionViewModel : CallOptionViewModel
    
    var body: some View {
        NavigationStack(path: $router.path) {
            List {
                ForEach(callOptionViewModel.callOptions) { option in
                    if option.type == "Outgoing"
                    {
                        Button{
                            router.navigate(to: .callingSession(call: option))
                        }label: {
                            OptionListRowView(option: option, phoneSymbol: "phone.arrow.up.right.fill")
                                .contentShape(Rectangle())
                        }
                        .listRowInsets(.init(top: 10, leading: 10, bottom: 10, trailing: 10))
                        .buttonStyle(PlainButtonStyle())
                    }
                    
                }
                .onMove(perform: callOptionViewModel.moveItem)
                
            }
            .listStyle(PlainListStyle())
            .navigationTitle("Make Call")
            .navigationDestination(for: MakeCallRouter.Destination.self) { destination in
                switch destination {
                case .callingSession(let call):
                    CallingSessionView(action: endCall, iscalling: true, call: call)
                }
            }
        }
        
    }
    
    private func endCall() {
        router.popToRoot()
    }
}

#Preview {
    MakeCallView()
        .environment(CallOptionViewModel())
}

