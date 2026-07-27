# SwiftUI Navigation Patterns

## Description
Master modern navigation in SwiftUI using NavigationStack, NavigationPath, and deep linking for iOS 16+.

## When to Use
- Building complex navigation flows
- Implementing deep linking
- Creating custom navigation transitions
- Handling back stack management

## NavigationStack Basics

```swift
import SwiftUI

struct ContentView: View {
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            List {
                NavigationLink("Go to Detail", value: "detail")
                NavigationLink("Go to Settings", value: SettingsRoute())
            }
            .navigationDestination(for: String.self) { value in
                DetailView(title: value)
            }
            .navigationDestination(for: SettingsRoute.self) { route in
                SettingsView(route: route)
            }
        }
    }
}

struct SettingsRoute: Hashable {
    let tab: String = "general"
}
```

## Deep Linking

```swift
class DeepLinkHandler: ObservableObject {
    func handle(url: URL) {
        guard let components = URLComponents(url: url, resolvingAgainstBaseURL: true) else { return }
        
        if components.path == "/product" {
            if let id = components.queryItems?.first(where: { $0.name == "id" })?.value {
                navigateToProduct(id: id)
            }
        }
    }
}
```

## Custom Navigation Transitions

```swift
.navigationTransition(.slide)

// Or with custom animation
.navigationTransition(.opacity)

// Platform specific
#if os(iOS)
.navigationTransition(.slide)
#endif
```

## Navigation Path Persistence

```swift
@AppStorage("navigationPath") private var savedPathData: Data?

func savePath(_ path: NavigationPath) {
    if let data = try? path.codable.encode() {
        savedPathData = data
    }
}

func loadPath() -> NavigationPath {
    guard let data = savedPathData,
          let codable = try? NavigationPath.CodableRepresentation(from: data) else {
        return NavigationPath()
    }
    return NavigationPath(codable)
}
```

## Common Patterns

### Sheet Presentation
```swift
.sheet(item: $selectedItem) { item in
    DetailView(item: item)
}
```

### Full Screen Cover
```swift
.fullScreenCover(isPresented: $showFullScreen) {
    FullScreenView()
}
```

### Pop to Root
```swift
@Environment(\.dismiss) private var dismiss

Button("Back to Root") {
    dismiss()
}
```

## Testing Navigation

```swift
@Test
func testNavigation() async {
    let path = NavigationPath()
    path.append("detail")
    #expect(path.count == 1)
}
```

## Common Mistakes

1. **Using NavigationView** - Deprecated, use NavigationStack
2. **Not handling path** - Always bind path for programmatic navigation
3. **Ignoring deep links** - Test all entry points
4. **Over-nesting** - Keep navigation depth under 4 levels

## Resources

- [Apple NavigationStack Docs](https://developer.apple.com/documentation/swiftui/navigationstack)
- [Hacking with Swift Navigation](https://www.hackingwithswift.com/articles/118/swiftuis-navigationstack)
