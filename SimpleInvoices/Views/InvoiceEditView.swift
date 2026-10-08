import SwiftUI
import SwiftData

struct InvoiceEditView: View {
    @Environment(\.modelContext) private var context
    @Bindable var invoice: Invoice
    
    @State private var newInvoiceNumber: Int = 0
    @State private var newClientName: String = ""
    @State private var newInvoiceTotal: Int = 0
    
    var body: some View {
        Form {
            Text("New Invoice")
            TextField(value:$newInvoiceNumber, format: .number) {
                Text("Invoice Number")
            }
            TextField("Client Name", text:$newClientName)
            TextField(value:$newInvoiceTotal, format: .number) {
                Text("Invoice Total")
            }
            Button("Save") {
                let newInvoice = Invoice(invoiceNumber: newInvoiceNumber, clientName: newClientName, total: newInvoiceTotal)
                context.insert(newInvoice)
                
                newInvoiceNumber = 0
                newClientName = ""
                newInvoiceTotal = 0
            }
        }
        .padding()
    }
}

#Preview {
    InvoiceEditView(invoice: SampleData.shared.invoice)
}
