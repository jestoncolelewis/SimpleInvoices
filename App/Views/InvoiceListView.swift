import SwiftUI
import SwiftData

struct InvoiceListView: View {
    @Query(sort: \Invoice.invoiceNumber) private var invoices: [Invoice]
    
    var body: some View {
        NavigationSplitView {
            List(invoices, id: \.invoiceNumber) { invoice in
                NavigationLink("Invoice \(invoice.invoiceNumber)", destination: InvoiceEditView(invoice: invoice))
            }
        } detail: {
            Text("Select an invoice")
                .navigationTitle("Invoices")
        }
        .padding()
    }
}

#Preview {
    InvoiceListView()
        .modelContainer(SampleData.shared.modelContainer)
}
