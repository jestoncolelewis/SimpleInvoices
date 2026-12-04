import Foundation
import SwiftData

@Model
class Client {
    var clientName: String
    var invoices = [Invoice]()
    
    init(clientName:String) {
        self.clientName = clientName
    }
    
    static let sampleData = [
        Client(clientName: "TMN Events"),
        Client(clientName: "AP Live"),
        Client(clientName: "Sun Valley Writers Conference"),
        Client(clientName: "A2 Audio")
    ]
}
