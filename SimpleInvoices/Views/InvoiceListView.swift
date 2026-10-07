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
                }
            }
        }
        .padding()
        .task {
            context.insert(Invoice(invoiceNumber: "26-001", clientName: "TMN Events", project: "26-001 Big HP Thing", status: "paid", issueDate: Date.now, terms: "Net 30", dueDate: Date.distantPast))
        }
    }
}

#Preview {
    InvoiceListView()
        .modelContainer(for: Invoice.self, inMemory: true)
}
