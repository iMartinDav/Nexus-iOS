# CLAUDE.md - Nexus-iOS

This file provides context for Claude Code when working with the Nexus-iOS repository.

## Project Overview

Nexus-iOS is an agent operating system for Apple ecosystem development. It provides skills, agents, rules, commands, and hooks to transform AI assistants into Senior iOS Architects.

## Repository Structure

```
.skills/     - Executable markdown capabilities (34+ skills)
.agents/     - Specialized AI personas (18+ agents)
.commands/   - CLI macros for automation (12+ commands)
.rules/      - Strict guidelines for Swift 6, TCA, SwiftUI
.hooks/      - Pre-commit and pre-push hooks
adapters/    - Integrations for different AI tools
src/         - Swift code examples and templates
docs/        - Documentation and guides
```

## Key Technologies

- **Swift 6.0+** with strict concurrency
- **SwiftUI** with @Observable macro
- **The Composable Architecture (TCA)** for state management
- **SwiftData** for persistence
- **Async/Await** and structured concurrency
- **XCTest** and snapshot testing

## Development Commands

```bash
# Install for Claude Code
./install.sh --target claude

# Run all tests
swift test

# Build project
swift build

# Run linting
swiftlint lint --strict

# Run security scan
./.commands/security-scan.sh

# Deploy to TestFlight
./.commands/deploy-testflight.sh
```

## Code Style

- Use `@Observable` macro instead of `ObservableObject`
- Prefer `async/await` over CompletionHandlers
- Use `Sendable` conformance for concurrency safety
- Follow Apple Human Interface Guidelines
- Write comprehensive unit tests

## Skills Location

All skills are in `.skills/` directory as markdown files with YAML frontmatter. Each skill contains:
- Metadata (name, description, tags)
- Usage instructions
- Working Swift 6 code examples
- Best practices

## Contributing

See CONTRIBUTING.md for guidelines on adding new skills, agents, or rules.