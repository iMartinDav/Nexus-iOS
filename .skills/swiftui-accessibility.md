---
name: SwiftUI Accessibility
description: Making SwiftUI apps accessible with VoiceOver and Dynamic Type
tags: [swiftui, accessibility, a11y]
---
# Accessibility

```swift
import SwiftUI

struct AccessibleButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack {
                Image(systemName: "star.fill")
                Text("Favorite")
            }
        }
        .accessibilityLabel("Mark as Favorite")
        .accessibilityHint("Adds this item to your favorites list")
        .accessibilityTraits(.isButton)
    }
}
```
