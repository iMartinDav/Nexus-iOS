---
name: StoreKit 2
description: In-App Purchases with StoreKit 2
tags: [storekit, iap, monetization]
---
# StoreKit 2

```swift
import StoreKit

class StoreManager: ObservableObject {
    @Published var products: [Product] = []
    
    func loadProducts() async throws {
        products = try await Product.products(for: ["com.nexus.pro"])
    }
    
    func purchase(_ product: Product) async throws {
        let result = try await product.purchase()
        switch result {
        case .success(let verification):
            let transaction = try verification.payloadValue
            await transaction.finish()
        case .userCancelled, .pending:
            break
        @unknown default:
            break
        }
    }
}
```
