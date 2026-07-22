---
name: CloudKit Sync
description: Syncing data to iCloud using CloudKit
tags: [cloudkit, icloud, sync]
---
# CloudKit

```swift
import CloudKit

class CloudManager {
    let db = CKContainer.default().privateCloudDatabase
    
    func saveRecord(name: String) async throws {
        let record = CKRecord(recordType: "Item")
        record["name"] = name
        try await db.save(record)
    }
    
    func fetchRecords() async throws -> [CKRecord] {
        let query = CKQuery(recordType: "Item", predicate: NSPredicate(value: true))
        let (matchResults, _) = try await db.records(matching: query)
        return matchResults.compactMap { try? $0.1.get() }
    }
}
```
