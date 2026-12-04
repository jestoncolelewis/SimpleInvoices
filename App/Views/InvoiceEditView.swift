import SwiftUI
import SwiftData

struct InvoiceEditView: View {
    @Environment(\.modelContext) private var context
    @Bindable var invoice: Invoice
    
    @Query() private var clients: [Client]
    
    var body: some View {
        Form {
            Text("Invoice \(invoice.invoiceNumber)")
            TextField(value:$invoice.invoiceNumber, format: .number) {
                Text("Invoice Number")
            }
            Picker("Client", selection: $invoice.client) {
                Text("None")
                    .tag(nil as Invoice?)
                
                ForEach(clients) { client in
                    Text(client.clientName)
                        .tag(client)
                }
            }
            TextField(value:$invoice.total, format: .number) {
                Text("Invoice Total")
            }
        }
        .navigationTitle("Invoice")
        .padding()
        
        Spacer()
        
        Button("Delete") {
            context.delete(invoice)
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        InvoiceEditView(invoice: SampleData.shared.invoice)
    }
    .modelContainer(SampleData.shared.modelContainer)
}
