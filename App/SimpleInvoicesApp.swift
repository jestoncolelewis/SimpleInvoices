import SwiftUI
import SwiftData

@main struct SimpleInvoicesApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                InvoiceListView()
                    .tabItem {
                        Label("Invoices", systemImage: "text.document")
                    }
                ClientListView()
                    .tabItem {
                        Label("Clients", systemImage: "person.2")
                    }
                ReportsView()
                    .tabItem {
                        Label("Reports", systemImage: "chart.bar")
                    }
                BusinessView()
                    .tabItem {
                        Label("Business Profile", systemImage: "person.text.rectangle")
                    }
            }
        }
        .modelContainer(for: [Invoice.self, Client.self])
        Settings {
            SettingsView()
        }
    }
}
