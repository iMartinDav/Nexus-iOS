# SwiftUI Glassmorphism

## Description
Implement modern glassmorphism effects in SwiftUI for iOS 17+ using VisualEffectView and blur effects.

## When to Use
- Creating modern UI designs
- Adding depth to interfaces
- Implementing card overlays
- Building transparent backgrounds

## Basic Glass Effect

```swift
import SwiftUI

struct GlassCard: View {
    var body: some View {
        VStack {
            Text("Glass Card")
                .font(.title2)
                .fontWeight(.semibold)
            Text("With blur effect")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(.white.opacity(0.2), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
    }
}
```

## Custom Glass Styles

```swift
// Thin glass
.background(.thinMaterial)

// Regular glass
.background(.regularMaterial)

// Thick glass
.background(.thickMaterial)

// Ultra thick glass
.background(.ultraThickMaterial)
```

## VisualEffectView (iOS 17+)

```swift
import SwiftUI

struct VisualEffectView: UIViewRepresentable {
    let effect: UIVisualEffect?
    
    func makeUIView(context: Context) -> UIVisualEffectView {
        UIVisualEffectView(effect: effect)
    }
    
    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {}
}

// Usage
VisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterial))
```

## Gradient Glass

```swift
struct GradientGlass: View {
    var body: some View {
        VStack {
            Text("Gradient Glass")
        }
        .padding()
        .background(
            LinearGradient(
                colors: [
                    .white.opacity(0.2),
                    .white.opacity(0.05)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    LinearGradient(
                        colors: [.white.opacity(0.4), .white.opacity(0.1)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
    }
}
```

## Animated Glass

```swift
struct AnimatedGlass: View {
    @State private var isAnimating = false
    
    var body: some View {
        VStack {
            Text("Animated Glass")
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    AngularGradient(
                        colors: [.white, .clear, .white],
                        center: .center,
                        startAngle: .degrees(isAnimating ? 0 : 360),
                        endAngle: .degrees(isAnimating ? 360 : 0)
                    ),
                    lineWidth: 2
                )
        )
        .animation(
            .linear(duration: 3).repeatForever(autoreverses: false),
            value: isAnimating
        )
        .onAppear { isAnimating = true }
    }
}
```

## Glass Button

```swift
struct GlassButton: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .fontWeight(.semibold)
                .foregroundStyle(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(.white.opacity(0.2), lineWidth: 1)
                )
        }
    }
}
```

## Glass Card with Image

```swift
struct GlassCardWithImage: View {
    let imageName: String
    let title: String
    
    var body: some View {
        HStack {
            Image(imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 60, height: 60)
                .clipShape(Circle())
            
            VStack(alignment: .leading) {
                Text(title)
                    .font(.headline)
                Text("Subtitle")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(.white.opacity(0.2), lineWidth: 1)
        )
    }
}
```

## Common Patterns

### Glass Navigation Bar
```swift
NavigationStack {
    ScrollView {
        // Content
    }
    .navigationTitle("Glass App")
    .navigationBarTitleDisplayMode(.inline)
    .background(.ultraThinMaterial)
}
```

### Glass Tab Bar
```swift
TabView {
    ContentView()
        .tabItem {
            Label("Home", systemImage: "house")
        }
}
.background(.ultraThinMaterial)
```

### Glass Overlay
```swift
ZStack {
    // Background content
    
    GlassCard()
        .padding()
}
.background(.ultraThinMaterial)
```

## Performance Tips

1. **Use native materials** - `.ultraThinMaterial` etc.
2. **Avoid overuse** - Too many glass elements can hurt performance
3. **Test on device** - Glass effects look different on different devices
4. **Consider dark mode** - Glass effects should work in both modes
5. **Use `.blendMode`** - For custom blending effects

## Common Mistakes

1. **Not testing on device** - Glass effects vary by device
2. **Ignoring contrast** - Ensure text is readable
3. **Overusing materials** - Too many can be distracting
4. **Not handling dark mode** - Glass should work in both modes
5. **Forgetting performance** - Glass can be expensive

## Resources

- [SwiftUI Materials Docs](https://developer.apple.com/documentation/swiftui/material)
- [WWDC23: What's new in SwiftUI](https://developer.apple.com/videos/play/wwdc2023/10159/)
- [Apple Design Resources](https://developer.apple.com/design/resources/)
