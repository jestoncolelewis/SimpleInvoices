import Foundation
import SwiftData

@Model
class Invoice{
    var invoiceNumber: String
    var clientName: String
    var project: String
    var status: String
    var issueDate: Date
    var terms: String
    var dueDate: Date
    var total: Int
    
    init(invoiceNumber: String, clientName: String, project: String, status: String, issueDate: Date, terms: String, dueDate: Date, total: Int) {
        self.invoiceNumber = invoiceNumber
        self.clientName = clientName
        self.project = project
        self.status = status
        self.issueDate = issueDate
        self.terms = terms
        self.dueDate = dueDate
        self.total = total
    }
}
