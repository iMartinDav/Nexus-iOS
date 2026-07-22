---
name: SwiftLint & SwiftFormat
description: Code formatting and linting setup
tags: [linting, format, tools]
---
# Code Quality Tools

`.swiftlint.yml`:
```yaml
disabled_rules:
  - trailing_whitespace
opt_in_rules:
  - empty_count
  - force_unwrapping
line_length: 120
```

Add as a build phase in Tuist:
```swift
TargetScript.pre(script: "swiftlint", name: "Lint")
```
