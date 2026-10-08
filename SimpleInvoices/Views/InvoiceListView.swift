import SwiftUI
import SwiftData

struct InvoiceListView: View {
    @Query(sort: \Invoice.invoiceNumber) private var invoices: [Invoice]
    
    @State private var newInvoiceNumber: Int = 0
    @State private var newClientName: String = ""
    @State private var newInvoiceTotal: Int = 0
    
    var body: some View {
        VStack {
            List(invoices, id: \.invoiceNumber) { invoice in
                HStack {
                    Text("Invoice Number: 26-00\(invoice.invoiceNumber)")
                        .padding(.trailing, 20)
                    Text("Client Name: \(invoice.clientName)")
                        .padding(.trailing, 20)
                    Text("Total: $\(invoice.total)")
                }
            }
            .safeAreaInset(edge: .bottom) {
                
            }
        }
        .padding()
    }
}

#Preview {
    InvoiceListView()
        .modelContainer(SampleData.shared.modelContainer)
}
