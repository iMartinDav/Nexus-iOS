# SwiftUI Architecture Rules

## View Composition
- Keep views small and focused. Extract subviews to separate structs to improve readability and render performance.
- Avoid massive `body` properties.

## Environment Usage
- Use `@Environment` for global state, themes, and dependencies that traverse deep view hierarchies.
- Avoid passing data through multiple layers of initializers if only the leaf nodes need it.

## Layouts and Styling
- Prefer standard layout containers (`VStack`, `HStack`, `Grid`) over custom layouts unless required.
- Use ViewModifiers to encapsulate and reuse styling logic.

## Preference Keys
- Use `PreferenceKey` to pass layout data or specific state upwards from child views to parent views cautiously, as it can impact performance.
