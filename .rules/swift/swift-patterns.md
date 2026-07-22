# Swift Design Patterns

## Protocol-Oriented Programming
- Favor protocols and composition over deep class inheritance.
- Use protocol extensions to provide default implementations and share code safely.

## Value Types
- Prefer `struct` and `enum` over `class` by default to ensure value semantics and thread safety.
- Use classes only when reference semantics, shared mutable state, or Objective-C interoperability are required.

## Result Builders
- Leverage `@resultBuilder` for creating declarative DSLs where appropriate, keeping code readable and structured.

## Property Wrappers
- Utilize `@propertyWrapper` to abstract common property access patterns (e.g., clamping values, UserDefaults access).
- Keep property wrappers focused and lightweight.
