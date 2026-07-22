# The Composable Architecture (TCA) Conventions

## State Structure
- Keep `State` simple and strictly value-type (structs).
- Use `@PresentationState` for navigation and modal presentations.

## Action Naming
- Group actions logically: `view` (user interactions), `delegate` (parent communication), `internal` (effect responses).
- Name view actions based on the event, not the outcome (e.g., `loginButtonTapped` rather than `performLogin`).

## Reducer Logic
- Reducers must be pure functions. Do not perform side effects directly in the reducer body.
- Return `.none` if no effect is needed.

## Effect Management
- Use `run` or `publisher` for side effects.
- Always use `.cancellable(id:)` for long-running effects to prevent leaks and allow cancellation on teardown.
