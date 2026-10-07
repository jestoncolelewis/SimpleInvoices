import SwiftUI
import SwiftData

struct InvoiceListView: View {
    @Query private var invoices: [Invoice]
    @Environment(\.modelContext) private var context
    
    var body: some View {
        VStack {
            List(invoices, id: \.invoiceNumber) { invoice in
                HStack {
                    Text("Invoice Number: \(invoice.invoiceNumber)")
                        .padding(.trailing, 20)
                    Text("Client Name: \(invoice.clientName)")
                        .padding(.trailing, 20)
                    Text("Total: $\(invoice.total)")
                }
            }
        }
        .padding()
        .task {
            context.insert(Invoice(invoiceNumber: "26-001", clientName: "TMN Events", project: "26-001 Big HP Thing", status: "paid", issueDate: Date.now, terms: "Net 30", dueDate: Date.distantPast, total: 1000))
            context.insert(Invoice(invoiceNumber: "26-002", clientName: "AP Live", project: "26-090 Big HP Thing", status: "paid", issueDate: Date.now, terms: "Net 30", dueDate: Date.distantPast, total: 10000))
            context.insert(Invoice(invoiceNumber: "26-003", clientName: "A2 Audio", project: "26-011 A Writing Conference", status: "paid", issueDate: Date.now, terms: "Net 15", dueDate: Date.distantPast, total: 3500))
        }
    }
}

#Preview {
    InvoiceListView()
        .modelContainer(for: Invoice.self, inMemory: true)
}
