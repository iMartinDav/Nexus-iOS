---
name: TCA Reducer Patterns
description: Core reducer architecture with @Reducer macro
tags: [tca, architecture, reducer]
---
# TCA Reducer Patterns

```swift
import ComposableArchitecture

@Reducer
struct UserFeature {
    @ObservableState
    struct State: Equatable {
        var name: String = ""
        var isLoading: Bool = false
    }
    
    enum Action {
        case nameChanged(String)
        case saveTapped
        case saveResponse(Result<Bool, Error>)
    }
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case let .nameChanged(name):
                state.name = name
                return .none
            case .saveTapped:
                state.isLoading = true
                return .run { send in
                    // simulate API
                    await send(.saveResponse(.success(true)))
                }
            case .saveResponse(.success):
                state.isLoading = false
                return .none
            case .saveResponse(.failure):
                state.isLoading = false
                return .none
            }
        }
    }
}
```
