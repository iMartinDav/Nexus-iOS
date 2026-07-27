# SwiftUI Accessibility

## Description
Implement comprehensive accessibility in SwiftUI apps for VoiceOver, Dynamic Type, and inclusive design.

## When to Use
- Building accessible interfaces
- Supporting VoiceOver users
- Implementing Dynamic Type
- Adding accessibility labels
- Supporting reduced motion

## Accessibility Labels

```swift
Button(action: {}) {
    Image(systemName: "star.fill")
}
.accessibilityLabel("Favorite")
.accessibilityHint("Tap to add to favorites")
```

## VoiceOver

```swift
Text("Important message")
    .accessibilityAddTraits(.isHeader)
    .accessibilityRemoveTraits(.isStaticText)
    .accessibilityHidden(false)
```

## Dynamic Type

```swift
Text("Dynamic Type text")
    .font(.headline)
    .dynamicTypeSize(.large ... .extraExtraExtraLarge)
```

## Reduce Motion

```swift
@Environment(\.accessibilityReduceMotion) private var reduceMotion

Button("Toggle") {
    if reduceMotion {
        withAnimation(.none) {
            isExpanded.toggle()
        }
    } else {
        withAnimation(.spring()) {
            isExpanded.toggle()
        }
    }
}
```

## Color Contrast

```swift
// Ensure 4.5:1 contrast ratio
Text("High contrast text")
    .foregroundStyle(Color.accessibleForeground)

// Use system colors
Color.accentColor  // Respects accessibility settings
```

## Custom Accessibility Actions

```swift
Text("Item")
    .accessibilityAction(.magicTap) {
        // Quick action
    }
    .accessibilityAction(.escape) {
        // Escape action
    }
    .accessibilityAdjustableAction { direction in
        switch direction {
        case .increment:
            // Increase
        case .decrement:
            // Decrease
        @unknown default:
            break
        }
    }
```

## Accessibility Group

```swift
VStack {
    Text("Title")
    Text("Subtitle")
}
.accessibilityElement(children: .combine)
.accessibilityAddTraits(.isHeader)
```

## Switch Control

```swift
Button("Action") {
    performAction()
}
.accessibilityAction(.default) {
    performAction()
}
```

## Voice Control

```swift
Button("Submit Form") {
    submitForm()
}
.accessibilityIdentifier("submit_button")
```

## Testing Accessibility

```swift
@Test
func testAccessibility() {
    let view = ContentView()
    let inspector = AccessibilityInspector(view: view)
    
    #expect(inspector.label == "Button")
    #expect(inspector.hint == "Performs action")
}
```

## Common Patterns

### Form Accessibility
```swift
Form {
    TextField("Name", text: $name)
        .accessibilityLabel("Full name")
    
    Picker("Size", selection: $size) {
        Text("Small").tag(Size.small)
        Text("Medium").tag(Size.medium)
        Text("Large").tag(Size.large)
    }
    .accessibilityLabel("Select size")
}
```

### List Accessibility
```swift
List(items) { item in
    ItemRow(item: item)
        .accessibilityElement(children: .combine)
        .accessibilityHint("Double tap to open")
}
```

### Image Accessibility
```swift
Image("photo")
    .resizable()
    .accessibilityLabel("Profile photo of user")
    .accessibilityAddTraits(.isImage)
```

## Common Mistakes

1. **Missing labels** - Always add `accessibilityLabel`
2. **Ignoring hint** - Use `accessibilityHint` for complex actions
3. **Not testing VoiceOver** - Test with VoiceOver enabled
4. **Forgetting Dynamic Type** - Use dynamic type sizes
5. **Overloading accessibility** - Don't add too many traits

## Resources

- [SwiftUI Accessibility Docs](https://developer.apple.com/documentation/swiftui/accessibility)
- [Apple Accessibility Guide](https://developer.apple.com/accessibility/)
- [WWDC23: Accessibility in SwiftUI](https://developer.apple.com/videos/play/wwdc2023/10003/)
