import Foundation
import SwiftUI

@Observable class BaseRouter {
    
    var path = NavigationPath()
    var isEmpty: Bool {
        return path.isEmpty
    }
    
    func navigateBack() {
        guard !isEmpty else {
            return
        }
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
    
    
}
