---
name: SwiftData Patterns
description: CoreData replacement with modern Swift
tags: [swiftdata, database, storage]
---
# SwiftData

```swift
import SwiftData
import SwiftUI

@Model
final class Transaction {
    var id: UUID
    var amount: Double
    var date: Date
    
    init(amount: Double) {
        self.id = UUID()
        self.amount = amount
        self.date = Date()
    }
}

// SwiftUI Usage
struct TransactionList: View {
    @Query(sort: \.date, order: .reverse) var transactions: [Transaction]
    @Environment(\.modelContext) var modelContext
    
    var body: some View {
        List(transactions) { tx in
            Text("\(tx.amount)")
        }
    }
}
```
