---
name: Async Networking
description: Modern networking with URLSession async/await
tags: [networking, async, urlsession]
---
# Async Networking

```swift
import Foundation

class NetworkClient {
    func fetch<T: Decodable>(url: URL) async throws -> T {
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(T.self, from: data)
    }
}
```
