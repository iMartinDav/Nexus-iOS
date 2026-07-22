---
name: SwiftUI Navigation Patterns
description: Core navigation patterns using NavigationStack and TCA
tags: [swiftui, navigation, tca]
---
# SwiftUI Navigation

Modern iOS navigation uses `NavigationStack` and `NavigationSplitView`.

## TCA Integration
```swift
import ComposableArchitecture
import SwiftUI

@Reducer
struct AppFeature {
    @ObservableState
    struct State {
        var path = StackState<Path.State>()
    }
    enum Action {
        case path(StackAction<Path.State, Path.Action>)
    }
    @Reducer(state: .equatable)
    enum Path {
        case detail(DetailFeature)
    }
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            return .none
        }
        .forEach(\.path, action: \.path)
    }
}

struct AppView: View {
    @Bindable var store: StoreOf<AppFeature>
    var body: some View {
        NavigationStack(path: $store.scope(state: \.path, action: \.path)) {
            Text("Home")
        } destination: { store in
            switch store.case {
            case let .detail(store):
                DetailView(store: store)
            }
        }
    }
}
```
