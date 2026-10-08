import SwiftUI
import SwiftData

struct ClientListView: View {
    @Query(sort: \Client.clientName) private var clients: [Client]
    
    var body: some View {
        VStack {
            List(clients, id: \.clientName) {client in
                HStack {
                    Text("Client Namr: \(client.clientName)")
                }
            }
        }
    }
}

#Preview {
    ClientListView()
        .modelContainer(SampleData.shared.modelContainer)
}
