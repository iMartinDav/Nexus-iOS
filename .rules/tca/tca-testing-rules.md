# TCA Testing Rules

## Exhaustive Testing
- All actions sent and received in a `TestStore` must be explicitly asserted.
- All state changes resulting from actions must be verified. Use non-exhaustive testing only for specific isolated integration tests.

## Dependency Control
- Override all external dependencies with deterministic mocks or test implementations in tests.
- Never use live network or database dependencies in reducer tests.

## Clock Control
- Use `TestClock` or `ImmediateClock` to test time-based effects (delays, timers) instantly and deterministically without actual waiting.

## Navigation Testing
- Test navigation flows by asserting state changes in `@PresentationState` and simulating actions sent to child domains.
