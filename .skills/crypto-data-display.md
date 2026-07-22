---
name: Crypto Data Display
description: WebSockets and Charting for live crypto data
tags: [crypto, websockets, charts]
---
# Live Crypto Data

```swift
import SwiftUI

class PriceSocket: ObservableObject {
    @Published var price: Double = 0.0
    private var task: URLSessionWebSocketTask?
    
    func connect() {
        let url = URL(string: "wss://stream.binance.com:9443/ws/btcusdt@trade")!
        task = URLSession.shared.webSocketTask(with: url)
        task?.resume()
        receive()
    }
    
    private func receive() {
        task?.receive { [weak self] result in
            // Parse message and update @Published var on MainActor
            self?.receive()
        }
    }
}
```
