---
name: phantom-pill-buttons
description: Best practices for Phantom-style floating pill buttons in SwiftUI.
tags: [ui, swiftui, phantom, web3]
---

# Skill: Phantom Wallet Pill Buttons

Phantom Wallet's signature UX relies on "Pill-Shaped" action buttons hovering at the bottom of the screen, floating above the tab bar or list content. 

## Implementation Rules
1. **Shape:** Always use `Capsule()` or `.clipShape(Capsule())`.
2. **Placement:** Overlay at the `.bottom` alignment, padded safely above the Home Indicator.
3. **Shadows:** Use a tight colored shadow to make the pill "glow" slightly.
4. **Layout:** If multiple actions exist (e.g., Deposit, Send), use an `HStack` inside a single Capsule background, separated by a subtle divider.

### Example SwiftUI Code
```swift
HStack(spacing: 0) {
    Button(action: { }) {
        VStack {
            Image(systemName: "arrow.down.to.line")
            Text("Deposit").font(.footnote.bold())
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
    }
    
    Divider().background(Color.white.opacity(0.3)).frame(height: 30)
    
    Button(action: { }) {
        VStack {
            Image(systemName: "paperplane.fill")
            Text("Send").font(.footnote.bold())
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
    }
}
.foregroundColor(.white)
.background(Color.purple) // Or app primary color
.clipShape(Capsule())
.shadow(color: Color.purple.opacity(0.4), radius: 10, y: 5)
.padding(.horizontal, 32)
.padding(.bottom, 16)
```
