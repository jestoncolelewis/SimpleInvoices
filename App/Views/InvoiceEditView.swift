import SwiftUI
import SwiftData

struct InvoiceEditView: View {
    @Environment(\.modelContext) private var context
    @Bindable var invoice: Invoice
    
    var body: some View {
        Form {
            Text("Invoice \(invoice.invoiceNumber)")
            TextField(value:$invoice.invoiceNumber, format: .number) {
                Text("Invoice Number")
            }
            TextField("Client Name", text:$invoice.clientName)
            TextField(value:$invoice.total, format: .number) {
                Text("Invoice Total")
            }
            Button("Save") {
                
            }
        }
        .navigationTitle("Invoice")
        .padding()
    }
}

#Preview {
    InvoiceEditView(invoice: SampleData.shared.invoice)
}
