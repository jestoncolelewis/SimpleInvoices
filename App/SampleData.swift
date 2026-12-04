import Foundation
import SwiftData

@MainActor
class SampleData {
    static let shared  = SampleData()
    
    let modelContainer: ModelContainer
    
    var context: ModelContext {
        modelContainer.mainContext
    }
    
    var invoice: Invoice {
        Invoice.sampleData.first!
    }
    
    var client: Client {
        Client.sampleData.first!
    }
    
    private init() {
        let schema = Schema([
            Invoice.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        
        do {
            modelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
            
            insertSampleData()
            
            try context.save()
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }
    
    private func insertSampleData() {
        for invoice in Invoice.sampleData {
            context.insert(invoice)
        }
        for client in Client.sampleData {
            context.insert(client)
        }
        
        Client.sampleData[0].invoices.insert(Invoice.sampleData[0], at: 0)
    }
}
