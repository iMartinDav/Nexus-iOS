---
name: Dark Mode & Theming
description: Semantic colors and dynamic appearance
tags: [design, dark-mode, theming]
---
# Theming

```swift
import SwiftUI

struct ThemedView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack {
            Text("Dynamic Text")
                // Use semantic colors instead of hardcoded hex
                .foregroundColor(.primary) 
            
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(uiColor: .secondarySystemBackground))
                .shadow(
                    color: colorScheme == .dark ? .clear : .black.opacity(0.1),
                    radius: 4
                )
        }
        .padding()
    }
}
```
