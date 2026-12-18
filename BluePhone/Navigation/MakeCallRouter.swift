import Foundation
import SwiftUI

@Observable
final class MakeCallRouter: BaseRouter {
    public enum Destination: Codable, Hashable {
        case callingSession(call: CallOptionModel)
    }
        
    func navigate(to destination: Destination) {
        path.append(destination)
    }
}
