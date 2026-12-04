import SwiftUI
import SwiftData

struct ClientListView: View {
    @Query(sort: \Client.clientName) private var clients: [Client]
    @Environment(\.modelContext) private var context
    
    var body: some View {
        NavigationSplitView {
            List {
                ForEach(clients) { client in
                    NavigationLink("\(client.clientName)", destination: ClientEditView(client: client))
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigation) {
                    Button("Add client", systemImage: "plus", action: addClient)
                }
            }
        } detail: {
            Text("Select a client")
                .navigationTitle("Client")
        }
    }
    
    private func addClient() {
        context.insert(Client(clientName: "New"))
    }
}

#Preview {
    ClientListView()
        .modelContainer(SampleData.shared.modelContainer)
}
