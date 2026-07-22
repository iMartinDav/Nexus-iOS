---
name: DeFi Transaction Flow
description: Handling transaction states and gas estimation
tags: [defi, web3, tx-flow]
---
# DeFi Tx Flow

```swift
import SwiftUI

enum TxState {
    case idle, estimating, confirming, submitted, mined, failed
}

@MainActor
class SwapViewModel: ObservableObject {
    @Published var state: TxState = .idle
    
    func executeSwap() async {
        state = .estimating
        // simulate estimate
        try? await Task.sleep(for: .seconds(1))
        
        state = .confirming
        // await user signature
        try? await Task.sleep(for: .seconds(2))
        
        state = .submitted
        // wait for finality
        try? await Task.sleep(for: .seconds(3))
        
        state = .mined
    }
}
```
