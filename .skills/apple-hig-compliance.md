---
name: Apple HIG Compliance
description: Following platform idioms and SF Symbols
tags: [design, hig, ui]
---
# HIG Compliance

```swift
import SwiftUI

struct StandardForm: View {
    var body: some View {
        Form {
            Section(header: Text("Settings")) {
                Toggle(isOn: .constant(true)) {
                    Label("Notifications", systemImage: "bell.badge.fill")
                        .symbolRenderingMode(.multicolor)
                }
            }
        }
        // iOS form style automatically adapts to iPadOS sidebar/macOS settings
        .formStyle(.grouped) 
    }
}
```
