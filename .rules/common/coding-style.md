# Coding Style Rules

## Naming Conventions
- Use `camelCase` for variables and functions.
- Use `PascalCase` for types (Structs, Classes, Enums, Protocols).
- Prefix booleans with `is`, `has`, or `should` (e.g., `isActive`).

## File Organization
- One primary type per file.
- Group files logically by feature or domain, not strictly by type (e.g., Group Reducer, View, and State for a feature together).

## Import Sorting
- Group imports: built-in frameworks first, third-party frameworks second, internal modules last.
- Alphabetize imports within their respective groups.

## Mark Sections
- Use `// MARK: - SectionName` to organize code logically (e.g., Properties, Initialization, Public Methods, Private Methods).
