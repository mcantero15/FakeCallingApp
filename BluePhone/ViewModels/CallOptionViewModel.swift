import Observation
import Foundation

/// Stores the fake-call scripts and persists them between lanches``````
@Observable
class CallOptionViewModel {
    
    /// The list of available call option scipts
    ///
    ///
    var callOptions: [CallOptionModel] = [
        CallOptionModel(type: "Outgoing", name: "Ask for a ride", fileName: "OutgoingScript1", duration: "00:48", callerName: "Amy"),
        CallOptionModel(type: "Outgoing", name: "Awaiting your arrival", fileName: "OutgoingScript2", duration: "00:30", callerName: "Amy"),
        CallOptionModel(type: "Incoming", name: "Ask for a ride", fileName: "IncomingScript1", duration: "00:39", callerName: "Amy"),
        CallOptionModel(type: "Incoming", name: "Awaiting your arrival", fileName: "IncomingScript2", duration: "00:21", callerName: "Amy")
    ] {
        didSet {
            // saves any changes made to callOptions
            saveCallOptions()
        }
    }
    private let storageKey = "items_list"
    
    init() {
        loadCallOptions()
    }
    
    /// Fetches the data for the call options from 'UserDefaults'.
    ///
    /// If no saved data exists or decoding fails, the default call options are used
    private func loadCallOptions() {
        guard
            let data = UserDefaults.standard.data(forKey: storageKey),
            let savedItems = try? JSONDecoder().decode([CallOptionModel].self, from: data)
        else { return }
        callOptions = savedItems
    }
    
    /// Moves an item in the callOptions list
    /// - Parameters:
    ///     - from: previous index
    ///     - to: new index
    func moveItem(from: IndexSet, to: Int) {
        callOptions.move(fromOffsets: from, toOffset: to)
    }
    
    /// Saves the data for the call options between sessions
    private func saveCallOptions() {
        if let encodedData = try? JSONEncoder().encode(callOptions) {
            UserDefaults.standard.set(encodedData, forKey: storageKey)
        }
    }
}
