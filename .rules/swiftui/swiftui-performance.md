# SwiftUI Performance Rules

## Equatable Views
- Conform complex views to `Equatable` and use `.equatable()` to prevent unnecessary redraws when parent state changes but view-specific data hasn't.

## Lazy Containers
- Always use `LazyVStack` and `LazyHStack` inside `ScrollView` for large datasets to ensure cells are only rendered when on-screen.

## Drawing Groups
- Use `.drawingGroup()` for complex view hierarchies with many graphical elements (like charts or heavy shapes) to offload rendering to Metal.

## Task Cancellation
- Tie asynchronous work to the view lifecycle using the `.task { }` modifier.
- Ensure tasks check for `Task.isCancelled` during long loops to stop work immediately when the view disappears.
