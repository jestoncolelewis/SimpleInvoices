import Foundation
import SwiftData

@Model
class Invoice{
    var invoiceNumber: Int
    var client: Client?
    var total: Int
    
    init(invoiceNumber: Int, total: Int) {
        self.invoiceNumber = invoiceNumber
        self.total = total
    }
    
    static let sampleData = [
        Invoice(invoiceNumber: 001, total: 1000),
        Invoice(invoiceNumber: 002, total: 10000),
        Invoice(invoiceNumber: 003, total: 3500)
    ]
}
