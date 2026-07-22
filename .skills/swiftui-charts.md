---
name: Swift Charts
description: Financial data visualization using Swift Charts
tags: [swiftui, charts, data-viz]
---
# Swift Charts

```swift
import SwiftUI
import Charts

struct PricePoint: Identifiable {
    let id = UUID()
    let date: Date
    let price: Double
}

struct CryptoChart: View {
    var data: [PricePoint]
    
    var body: some View {
        Chart(data) { point in
            LineMark(
                x: .value("Time", point.date),
                y: .value("Price", point.price)
            )
            .foregroundStyle(.blue.gradient)
            
            AreaMark(
                x: .value("Time", point.date),
                y: .value("Price", point.price)
            )
            .foregroundStyle(.blue.opacity(0.2))
        }
    }
}
```
