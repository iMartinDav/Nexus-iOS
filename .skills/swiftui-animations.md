---
name: SwiftUI Animations
description: Advanced animations using spring, phase animators
tags: [swiftui, animation, ui]
---
# SwiftUI Animations

```swift
import SwiftUI

struct AnimationView: View {
    @State private var isScaled = false
    
    var body: some View {
        Circle()
            .fill(Color.blue)
            .frame(width: isScaled ? 100 : 50)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isScaled)
            .onTapGesture {
                isScaled.toggle()
            }
            
        // Phase Animator
        PhaseAnimator([false, true]) { phase in
            Text("Breathe")
                .scaleEffect(phase ? 1.1 : 0.9)
        } animation: { phase in
            .easeInOut(duration: 2.0)
        }
    }
}
```
