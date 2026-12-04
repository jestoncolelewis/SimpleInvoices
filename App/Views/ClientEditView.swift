import SwiftUI
import SwiftData

struct ClientEditView: View {
    @Environment(\.modelContext) private var context
    @Bindable var client: Client
    
    var body: some View {
        Form {
            TextField("Client Name", text: $client.clientName)
        }
        .navigationTitle("Client")
        .padding()
        
        Spacer()
        
        Section("Invoices") {
            ForEach(client.invoices) { invoice in
                Text("Invoice \(invoice.invoiceNumber)")
            }
        }
        
        Spacer()
        
        Button("Delete") {
            context.delete(client)
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        ClientEditView(client: SampleData.shared.client)
    }
}
