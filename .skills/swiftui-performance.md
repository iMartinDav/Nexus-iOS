---
name: SwiftUI Performance
description: Optimizing SwiftUI views
tags: [swiftui, performance, optimization]
---
# SwiftUI Performance

Use `LazyVStack` for large lists, `@Observable` for fine-grained state.

```swift
import SwiftUI
import Observation

@Observable
class HeavyModel {
    var items: [String] = []
}

struct FastList: View {
    var model: HeavyModel
    
    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(model.items, id: \.self) { item in
                    Text(item)
                        .equatable() // Prevent over-rendering
                }
            }
        }
        .drawingGroup() // Offload complex rendering to Metal
    }
}
```
