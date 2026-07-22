---
name: swiftui-glassmorphism
description: Best practices for implementing high-performance glassmorphism in SwiftUI.
tags: [ui, swiftui, design]
---

# Skill: SwiftUI Glassmorphism

To implement beautiful, performant glassmorphism in SwiftUI, you must NOT use standard opacity overlays, as they look cheap and don't blur the background correctly.

## The Nexus Standard

Use `UIBlurEffect` wrapped in a `UIViewRepresentable` for true iOS native blur, or use the native `.ultraThinMaterial` if targeting iOS 15+.

### Example Implementation (iOS 15+)
```swift
struct GlassCard<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding()
            .background(.ultraThinMaterial)
            .environment(\.colorScheme, .dark) // Forces the premium dark glass look
            .cornerRadius(24)
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(.linearGradient(colors: [.white.opacity(0.5), .clear], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.15), radius: 20, x: 0, y: 10)
    }
}
```

**Rule:** Always add the 1px linear gradient stroke to simulate the edge highlight of real glass.
