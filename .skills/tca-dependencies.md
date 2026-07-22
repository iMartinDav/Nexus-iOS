---
name: TCA Dependencies
description: Dependency management in TCA
tags: [tca, dependencies, architecture]
---
# TCA Dependencies

```swift
import ComposableArchitecture
import DependenciesMacros

@DependencyClient
struct APIClient {
    var fetchUser: @Sendable () async throws -> String
}

extension APIClient: DependencyKey {
    static let liveValue = APIClient(
        fetchUser: { "Live User" }
    )
    static let testValue = APIClient(
        fetchUser: unimplemented("APIClient.fetchUser")
    )
}

extension DependencyValues {
    var apiClient: APIClient {
        get { self[APIClient.self] }
        set { self[APIClient.self] = newValue }
    }
}
```
