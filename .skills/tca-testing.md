---
name: TCA Testing
description: Unit testing TCA reducers using TestStore
tags: [tca, testing, xctest]
---
# TCA Testing

```swift
import ComposableArchitecture
import XCTest

@MainActor
final class FeatureTests: XCTestCase {
    func testFeature() async {
        let store = TestStore(initialState: Feature.State()) {
            Feature()
        } withDependencies: {
            $0.apiClient.fetchUser = { "Test" }
        }
        
        await store.send(.load) {
            $0.isLoading = true
        }
        
        await store.receive(\.loaded) {
            $0.isLoading = false
            $0.user = "Test"
        }
    }
}
```
