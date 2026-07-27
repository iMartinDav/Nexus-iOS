# Nexus-iOS Agent Guide

## Overview

Nexus-iOS is an agent operating system for iOS/macOS development. It provides context, rules, and workflows for AI coding assistants to become Senior iOS Architects.

## Key Concepts

- **Skills**: Executable capabilities that wrap real iOS tools (fastlane, Tuist, Core ML, etc.)
- **Agents**: Specialized personas with domain expertise (TCA Architect, SwiftUI Designer, etc.)
- **Rules**: Strict guidelines enforcing Swift 6, @Sendable, proper architecture
- **Commands**: CLI macros for common tasks
- **Hooks**: Pre-commit and pre-push automation

## Directory Structure

```
nexus-ios/
├── .skills/          # Skill definitions (40+)
├── .agents/          # Agent personas (18+)
├── .rules/           # Coding rules (11+)
├── .commands/        # CLI commands (12+)
├── .hooks/           # Git hooks (7+)
├── src/              # Swift source code
│   ├── SwiftUI/      # SwiftUI patterns
│   ├── TCA/          # The Composable Architecture
│   └── Examples/     # Example implementations
├── docs/             # Documentation
└── tests/            # Tests
```

## Using Skills

Skills are markdown files with executable commands. To use a skill:

1. Read the skill file
2. Follow the instructions
3. Execute the provided commands

Example from `fastlane-setup.md`:
```bash
# Install fastlane
brew install fastlane

# Initialize fastlane
cd ios && fastlane init
```

## Using Agents

Agents are specialized personas. Reference them by name when you need domain expertise:

- `@tca-architect` - For TCA-related questions
- `@swiftui-designer` - For SwiftUI/UX questions
- `@security-reviewer` - For security audits
- `@core-ml-engineer` - For ML integration

## Rules

Rules are enforced automatically. Key rules:

- **Swift 6**: Use strict concurrency, @Sendable, actor isolation
- **@Observable**: Use macro instead of ObservableObject
- **TCA**: Use modern Reducer protocol, @Dependency
- **Testing**: Write comprehensive tests with TestStore

## Contributing

See CONTRIBUTING.md for guidelines on adding new skills, agents, and rules.
