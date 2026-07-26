# Getting Started with Nexus-iOS

## Prerequisites

- macOS 14.0+ (Sonoma or later)
- Xcode 15.0+ with Swift 6.0+
- An AI coding assistant (Claude Code, Cursor, Antigravity, etc.)

## Installation

### Quick Start

```bash
# Install for Claude Code
curl -fsSL https://raw.githubusercontent.com/iMartinDav/Nexus-iOS/main/install.sh | bash -s -- --target claude

# Install for Cursor
curl -fsSL https://raw.githubusercontent.com/iMartinDav/Nexus-iOS/main/install.sh | bash -s -- --target cursor

# Install for Antigravity (Gemini CLI)
curl -fsSL https://raw.githubusercontent.com/iMartinDav/Nexus-iOS/main/install.sh | bash -s -- --target antigravity
```

### Manual Installation

1. Clone the repository:
```bash
git clone https://github.com/iMartinDav/Nexus-iOS.git
cd Nexus-iOS
```

2. Run the installer:
```bash
./install.sh --target <your-tool> --profile full
```

## Configuration

After installation, restart your AI tool. The AI will automatically:

1. Load all skills from `.skills/`
2. Initialize agents from `.agents/`
3. Apply rules from `.rules/`
4. Set up hooks from `.hooks/`

## First Use

Try asking your AI:

1. "Create a new SwiftUI view with @Observable pattern"
2. "Scaffold a TCA feature with tests"
3. "Review my code for Swift 6 concurrency issues"
4. "Deploy to TestFlight"

## Verification

Run the verification command:

```bash
./.commands/security-scan.sh
```

This will check your project for common security issues.

## Next Steps

- Read the [Skills Guide](../api/SKILLS.md) to understand available capabilities
- Check the [TCA Patterns](../api/TCA.md) for state management
- Review [SwiftUI Best Practices](../api/SWIFTUI.md) for UI development