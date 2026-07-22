---
name: App Intents
description: Integrating with Siri and Shortcuts
tags: [app-intents, siri, shortcuts]
---
# App Intents

```swift
import AppIntents

struct SendCryptoIntent: AppIntent {
    static var title: LocalizedStringResource = "Send Crypto"
    
    @Parameter(title: "Amount")
    var amount: Double
    
    @Parameter(title: "Token")
    var token: String
    
    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        // Execute transaction logic
        return .result(value: "Sent \(amount) \(token) successfully")
    }
}
```
