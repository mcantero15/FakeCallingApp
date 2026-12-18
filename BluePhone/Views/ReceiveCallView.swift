import SwiftUI

struct ReceiveCallView: View {
    @State private var router = ReceiveCallRouter()
    @Environment(CallOptionViewModel.self) var callOptionViewModel
    
    var body: some View {
        NavigationStack(path: $router.path) {
            List {
                ForEach(callOptionViewModel.callOptions) { option in
                    if option.type == "Incoming"
                    {
                        Button{
                            router.navigate(to: .acceptCall(call: option))
                        } label: {
                            OptionListRowView(option: option, phoneSymbol: "phone.arrow.down.left.fill")
                                .contentShape(Rectangle())
                        }
                        .listRowInsets(.init(top: 10, leading: 10, bottom: 10, trailing: 10))
                        .buttonStyle(PlainButtonStyle())
                        
                    }
                    
                }.onMove(perform: callOptionViewModel.moveItem)
            }.navigationTitle("Receive Call")
                .listStyle(PlainListStyle())
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        EditButton()
                    }
                }
                .navigationDestination(for: ReceiveCallRouter.Destination.self) { destination in
                    switch destination {
                    case .acceptCall(let call):
                        AcceptCallView(call: call, router: router)
                    case .callingSession(let call):
                        CallingSessionView(action: endCall, iscalling: false, call: call)
                    }
                }
        }
    }
    
    
    private func endCall() {
        router.popToRoot()
    }
    
}

#Preview {
    ReceiveCallView()
        .environment(CallOptionViewModel())
}
