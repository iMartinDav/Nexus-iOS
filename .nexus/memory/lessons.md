# Lessons Learned

## Swift 6 Concurrency
- Always use `@Sendable` closures when passing functions across isolation boundaries
- Prefer structured concurrency (Task, async let) over unstructured tasks
- Use `@MainActor` for UI-related code

## SwiftUI Best Practices
- Use `@Observable` macro instead of `ObservableObject` (iOS 17+)
- Prefer `@State` over `@StateObject` for local state
- Use `WithPerceptionTracking` for non-View contexts

## TCA Patterns
- Register dependencies in App initialization, not in reducers
- Use `IdentifiedArrayOf` for collections with stable identities
- Test all code paths in TestStore

## Testing
- Write tests for all new features
- Use snapshot testing for UI components
- Mock external dependencies for unit tests