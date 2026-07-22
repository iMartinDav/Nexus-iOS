# Swift Error Handling

## Typed Throws
- Use strongly typed error enums conforming to `Error` and `LocalizedError`.
- Provide meaningful `errorDescription` and `recoverySuggestion` for user-facing errors.

## Recovery Strategies
- Do not use `try!` or `try?` arbitrarily. Handle errors explicitly.
- Use `try?` only when the failure state is acceptable and gracefully degradable without losing critical context.

## Error Propagation
- Propagate errors up the call stack to a layer that has enough context to handle or display them appropriately.
- Wrap low-level system errors (e.g., Network) into domain-specific error types before passing them to the UI layer.
