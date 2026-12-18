import Foundation

/// a script option the user can select to trigger a fake phone call
struct CallOptionModel: Identifiable, Hashable, Decodable, Encodable {
    var id: UUID = UUID()
    var type: String
    var name: String
    var fileName: String
    var duration: String
    var callerName: String
    var icon: String = "info.circle"
}

