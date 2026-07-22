---
name: Advanced ScrollView
description: ScrollView features like scrollPosition and pagination
tags: [swiftui, scrollview, pagination]
---
# ScrollView Patterns

```swift
import SwiftUI

struct PaginatedScroll: View {
    @State private var scrollPosition: Int?
    
    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(0..<100) { i in
                    Text("Item \(i)")
                        .id(i)
                }
            }
            .scrollTargetLayout()
        }
        .scrollPosition(id: $scrollPosition)
        .refreshable {
            await fetchNewData()
        }
    }
    
    func fetchNewData() async {}
}
```
