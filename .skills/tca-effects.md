---
name: TCA Effects
description: Managing async side effects, cancellation, debounce
tags: [tca, effects, async]
---
# TCA Effects

```swift
import ComposableArchitecture

@Reducer
struct SearchFeature {
    struct State { var query = "" }
    enum Action { case queryChanged(String), searchResponse(String) }
    
    private enum CancelID { case search }
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case let .queryChanged(query):
                state.query = query
                return .run { send in
                    try await Task.sleep(for: .seconds(0.3)) // debounce
                    await send(.searchResponse("Result for \(query)"))
                }
                .cancellable(id: CancelID.search, cancelInFlight: true)
                
            case .searchResponse:
                return .none
            }
        }
    }
}
```
