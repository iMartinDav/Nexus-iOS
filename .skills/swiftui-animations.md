# SwiftUI Animations

## Description
Master modern animations in SwiftUI including PhaseAnimator, transitions, and custom animations for iOS 17+.

## When to Use
- Creating engaging user interfaces
- Adding micro-interactions
- Implementing loading states
- Building interactive tutorials

## PhaseAnimator (iOS 17+)

```swift
struct ContentView: View {
    @State private var animate = false
    
    var body: some View {
        PhaseAnimator([false, true]) { content, phase in
            content
                .opacity(phase ? 1 : 0.5)
                .scaleEffect(phase ? 1.1 : 0.9)
        } animation: { phase in
            .spring(duration: 0.6)
        }
    }
}
```

## withAnimation

```swift
Button("Toggle") {
    withAnimation(.spring(duration: 0.3)) {
        isExpanded.toggle()
    }
}
```

## Transitions

```swift
// Slide transition
.transition(.slide)

// Opacity transition
.transition(.opacity)

// Combined
.transition(.slide.combined(with: .opacity))

// Custom
.transition(.asymmetric(
    insertion: .slide.combined(with: .opacity),
    removal: .slide
))
```

## matchedGeometryEffect

```swift
@Namespace private var namespace

// Source
Rectangle()
    .matchedGeometryEffect(id: "shape", in: namespace)

// Destination
Circle()
    .matchedGeometryEffect(id: "shape", in: namespace)
```

## Custom Animations

```swift
extension Animation {
    static let bouncy = Animation.spring(
        duration: 0.5,
        bounce: 0.7
    )
    
    static let gentle = Animation.easeInOut(duration: 0.8)
}
```

## Scroll Animations (iOS 17+)

```swift
 ScrollView {
    LazyVStack {
        ForEach(items) { item in
            ItemView(item: item)
                .scrollTransition { content, phase in
                    content
                        .opacity(phase.value)
                        .scaleEffect(
                            y: phase.isIdentity ? 1 : 0.8
                        )
                }
        }
    }
}
.scrollIndicators(.hidden)
```

## Common Patterns

### Loading Animation
```swift
struct LoadingView: View {
    @State private var isAnimating = false
    
    var body: some View {
        Circle()
            .trim(from: 0, to: 0.7)
            .stroke(
                AngularGradient(
                    gradient: .init(colors: [.blue, .purple]),
                    center: .center
                ),
                style: StrokeStyle(lineWidth: 8, lineCap: .round)
            )
            .frame(width: 50, height: 50)
            .rotationEffect(Angle(degrees: isAnimating ? 360 : 0))
            .animation(
                .linear(duration: 1)
                .repeatForever(autoreverses: false),
                value: isAnimating
            )
            .onAppear { isAnimating = true }
    }
}
```

### Card Flip
```swift
struct CardFlipView: View {
    @State private var isFlipped = false
    
    var body: some View {
        ZStack {
            frontView
                .rotation3DEffect(
                    .degrees(isFlipped ? 180 : 0),
                    axis: (x: 1, y: 0, z: 0)
                )
                .opacity(isFlipped ? 0 : 1)
            
            backView
                .rotation3DEffect(
                    .degrees(isFlipped ? 0 : -180),
                    axis: (x: 1, y: 0, z: 0)
                )
                .opacity(isFlipped ? 1 : 0)
        }
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.6)) {
                isFlipped.toggle()
            }
        }
    }
}
```

## Performance Tips

1. **Use `.animation(_ value:)`** - For implicit animations
2. **Avoid `withAnimation` in loops** - Can cause performance issues
3. **Use `@Namespace`** - For matched geometry effects
4. **Prefer `PhaseAnimator`** - For complex sequences
5. **Cache animations** - Reuse animation curves

## Common Mistakes

1. **Using deprecated APIs** - `animation(_:)` modifier
2. **Not handling interruptions** - Animations can be interrupted
3. **Ignoring user preferences** - Respect `UIAccessibility.isReduceMotionEnabled`
4. **Overusing animations** - Less is more
5. **Not testing on device** - Animations may look different

## Resources

- [SwiftUI Animation Docs](https://developer.apple.com/documentation/swiftui/animation)
- [WWDC23: What's new in SwiftUI](https://developer.apple.com/videos/play/wwdc2023/10159/)
- [Hacking with Swift Animations](https://www.hackingwithswift.com/articles/118/swiftuis-ultimate-guide-to-animations)
