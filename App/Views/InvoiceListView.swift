import SwiftUI
import SwiftData

struct InvoiceListView: View {
    @Query(sort: \Invoice.invoiceNumber) private var invoices: [Invoice]
    @Environment(\.modelContext) private var context
    
    var body: some View {
        NavigationSplitView {
            List{
                ForEach(invoices) { invoice in
                    NavigationLink("Invoice \(invoice.invoiceNumber)", destination: InvoiceEditView(invoice: invoice))
                }
                .onDelete(perform: deleteInvoice(indexes:)) // iOS specific?
            }
            .toolbar {
                ToolbarItem {
                    Button("Add invoice", systemImage: "plus", action: addInvoice)
                }
            }
        } detail: {
            Text("Select an invoice")
                .navigationTitle("Invoices")
        }
    }
    
    private func addInvoice() {
        context.insert(Invoice(invoiceNumber: 0, clientName: "", total: 0))
    }
    
    private func deleteInvoice(indexes: IndexSet) {
        for index in indexes {
            context.delete(invoices[index])
        }
    }
}

#Preview {
    InvoiceListView()
        .modelContainer(SampleData.shared.modelContainer)
}
