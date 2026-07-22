---
name: TCA Navigation
description: Presentation and navigation state
tags: [tca, navigation]
---
# TCA Navigation

```swift
import ComposableArchitecture
import SwiftUI

@Reducer
struct ParentFeature {
    @ObservableState
    struct State {
        @Presents var child: ChildFeature.State?
    }
    enum Action {
        case child(PresentationAction<ChildFeature.Action>)
        case showChild
    }
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .showChild:
                state.child = ChildFeature.State()
                return .none
            case .child: return .none
            }
        }
        .ifLet(\.child, action: \.child) {
            ChildFeature()
        }
    }
}
```
