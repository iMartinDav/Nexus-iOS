---
name: SwiftUI Sheets and Modals
description: Presentation patterns for sheets and full screen covers
tags: [swiftui, modal, sheet]
---
# Sheets & Modals

```swift
import SwiftUI

struct SheetView: View {
    @State private var showSheet = false
    
    var body: some View {
        Button("Show Detail") { showSheet = true }
            .sheet(isPresented: $showSheet) {
                Text("Detail View")
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
            }
    }
}
```
