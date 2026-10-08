import Foundation
import SwiftData

@Model
class Invoice{
    var invoiceNumber: Int
    var clientName: String
    var total: Int
    
    init(invoiceNumber: Int, clientName: String, total: Int) {
        self.invoiceNumber = invoiceNumber
        self.clientName = clientName
        self.total = total
    }
    
    static let sampleData = [
        Invoice(invoiceNumber: 001, clientName: "TMN Events", total: 1000),
        Invoice(invoiceNumber: 002, clientName: "AP Live", total: 10000),
        Invoice(invoiceNumber: 003, clientName: "A2 Audio", total: 3500)
    ]
}
