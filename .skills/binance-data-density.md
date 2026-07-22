---
name: binance-data-density
description: Best practices for rendering dense financial data like Binance.
tags: [ui, swiftui, binance, data]
---

# Skill: Binance Data Density & Typography

When building crypto apps, numbers change multiple times per second. If proportional fonts are used, the UI will jitter horizontally. 

## Implementation Rules
1. **Monospaced Digits:** ANY text view displaying a price, balance, or percentage MUST use `.monospacedDigit()`.
2. **Color Coding Context:** Positive numbers must be strict Green, negative must be strict Red. No neutral colors for P&L.
3. **Alignment:** Use `HStack` with `Spacer()` to force trailing alignment for all numbers in a list row.

### Example SwiftUI Code
```swift
HStack {
    VStack(alignment: .leading) {
        Text("BTC").font(.headline.bold())
        Text("Bitcoin").font(.caption).foregroundColor(.gray)
    }
    Spacer()
    VStack(alignment: .trailing) {
        Text("$64,230.50")
            .font(.headline)
            .monospacedDigit() // CRITICAL
        Text("+2.45%")
            .font(.subheadline.bold())
            .foregroundColor(.green)
            .monospacedDigit() // CRITICAL
    }
}
```
