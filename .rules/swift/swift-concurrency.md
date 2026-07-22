# Swift Concurrency Rules

## Structured Concurrency
- Prefer `async/await` over completion handlers or Combine for asynchronous operations.
- Use `TaskGroup` for concurrent execution of multiple independent tasks.

## Actor Isolation
- Use `actor` to protect mutable state across concurrent domains.
- Avoid exposing internal actor state directly; use async methods to access or mutate it safely.

## MainActor
- Annotate UI-updating classes (like ViewModels) or functions with `@MainActor`.
- Ensure heavy computational work is shifted off the main actor using `Task.detached` or background actors.

## Sendable
- Strictly enforce `Sendable` conformance for types crossing concurrency boundaries.
- Use `@Sendable` closures where required. Avoid `unsafeSendable` unless absolutely necessary and well-documented.
