import Foundation

@Observable
final class ReceiveCallRouter: BaseRouter {
    enum Destination: Hashable {
        case acceptCall(call: CallOptionModel)
        case callingSession(call: CallOptionModel)
    }
        
    func navigate(to destination: Destination) {
        path.append(destination)
    }
}
