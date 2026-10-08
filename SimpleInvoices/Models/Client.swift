import Foundation
import SwiftData

@Model
class Client {
    var name: String
    
    init(name:String) {
        self.name = name
    }
    
    static let sampleData = [
        Client(name: "TMN Events"),
        Client(name: "AP Live"),
        Client(name: "Sun Valley Writers Conference"),
        Client(name: "A2 Audio")
    ]
}
