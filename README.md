<h1 align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://github.com/user-attachments/assets/nexus-logo-dark.png">
    <source media="(prefers-color-scheme: light)" srcset="https://github.com/user-attachments/assets/nexus-logo-light.png">
    <img alt="Nexus-iOS" src="https://github.com/user-attachments/assets/nexus-logo-light.png" width="300">
  </picture>
</h1>

<p align="center">
  <strong>The First Agent Operating System Built Exclusively for the Apple Ecosystem.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/github/stars/iMartinDav/Nexus-iOS?style=for-the-badge&color=ffd700" alt="Stars" />
  <img src="https://img.shields.io/github/forks/iMartinDav/Nexus-iOS?style=for-the-badge&color=ff8c00" alt="Forks" />
  <img src="https://img.shields.io/github/contributors/iMartinDav/Nexus-iOS?style=for-the-badge&color=32cd32" alt="Contributors" />
  <img src="https://img.shields.io/badge/Swift-6.0+-F05138.svg?style=for-the-badge&logo=swift" alt="Swift 6.0+" />
  <img src="https://img.shields.io/badge/iOS-17.0+-black.svg?style=for-the-badge&logo=apple" alt="iOS 17.0+" />
  <img src="https://img.shields.io/badge/macOS-14.0+-black.svg?style=for-the-badge&logo=apple" alt="macOS 14.0+" />
  <img src="https://img.shields.io/github/license/iMartinDav/Nexus-iOS?style=for-the-badge&color=007ec6" alt="License" />
</p>

<p align="center">
  <code>Antigravity</code> • <code>Cursor</code> • <code>Claude Code</code> • <code>Codex</code> • <code>Hermes</code> • <code>Zed</code> • <code>Copilot</code>
</p>

---

## Why Nexus-iOS?

Stop fighting your AI about `ObservableObject` vs `@Observable`. Stop explaining TCA reducer protocols. Stop watching your AI generate iOS 13 code patterns.

**Nexus-iOS gives your AI the context, rules, and workflows it needs out of the box.**

Your AI coding assistant becomes a Senior iOS Architect who:
- Knows Swift 6 strict concurrency inside and out
- Writes modern SwiftUI with @Observable macro
- Implements TCA patterns correctly every time
- Follows Apple Human Interface Guidelines
- Writes comprehensive tests
- Deploys with confidence

---

## What You Get

| Component | Count | What It Does |
|-----------|-------|--------------|
| **Skills** | 34+ | Executable markdown capabilities for SwiftUI, TCA, Web3, testing, security |
| **Agents** | 18+ | Specialized personas: TCA Architect, SwiftUI Designer, Security Reviewer |
| **Commands** | 12+ | CLI macros: scaffold features, run tests, deploy to TestFlight |
| **Rules** | 11+ | Strict guidelines enforcing Swift 6, @Sendable, proper architecture |
| **Hooks** | 7+ | Pre-commit and pre-push hooks to enforce rules automatically |
| **Adapters** | 7+ | First-class support for all major AI tools |

**Total: 89+ components working together to make your AI an iOS expert.**

---

## Quick Start

Install Nexus-iOS in one command for your preferred environment:

### Antigravity (Gemini CLI)
```bash
curl -fsSL https://raw.githubusercontent.com/iMartinDav/Nexus-iOS/main/install.sh | bash -s -- --target antigravity
```

### Cursor
```bash
curl -fsSL https://raw.githubusercontent.com/iMartinDav/Nexus-iOS/main/install.sh | bash -s -- --target cursor
```

### Claude Code
```bash
curl -fsSL https://raw.githubusercontent.com/iMartinDav/Nexus-iOS/main/install.sh | bash -s -- --target claude
```

### Codex
```bash
curl -fsSL https://raw.githubusercontent.com/iMartinDav/Nexus-iOS/main/install.sh | bash -s -- --target codex
```

---

## Skill Categories

### SwiftUI & UI/UX
Deep integration with the latest Apple Human Interface Guidelines, custom layout APIs, and sensory feedback.
- `swiftui-accessibility.md` - VoiceOver, Dynamic Type, reduced motion
- `swiftui-animations.md` - PhaseAnimator, withAnimation, transitions
- `swiftui-glassmorphism.md` - Modern visual effects
- `swiftui-scrollview.md` - ScrollViewReader, paging, custom scroll effects
- `swiftui-navigation.md` - NavigationStack, NavigationPath, deep linking

### TCA (The Composable Architecture)
Advanced state management patterns, dependency injection, and effect handling.
- `tca-reducer-patterns.md` - @Dependency, Reducer protocol, scoping
- `tca-testing.md` - TestStore, exhaustive testing, timing
- `tca-effects.md` - Async streams, long-running effects
- `tca-dependencies.md` - Dependency injection, preview providers
- `tca-navigation.md` - NavigationStack, sheet presentation

### Infrastructure & Persistence
SwiftData, Core Data, Keychain, and AppStorage synchronization.
- `swiftdata-patterns.md` - @Model, migrations, queries
- `cloudkit-sync.md` - NSPersistentCloudKitContainer
- `keychain-security.md` - Keychain Services, Secure Enclave
- `storekit2-iap.md` - In-app purchases, subscriptions

### Testing
XCTest, UI tests, point-free snapshot testing, and mutation testing.
- `tca-testing.md` - TestStore patterns
- `swiftlint-swiftformat.md` - Code quality tools

### Web3 & Networking
Seamless async/await API integration, WebSocket streaming, and secure enclave bridging.
- `networking-async.md` - URLSession, async/await, Codable
- `web3-wallet-connect.md` - WalletConnect, Ethereum
- `crypto-data-display.md` - Real-time price feeds

---

## Cross-AI Parity

Nexus-iOS works with all major AI tools. Here's what each gets:

| Feature | Antigravity | Cursor | Claude Code | Codex | Zed | Copilot |
|---------|:-----------:|:------:|:-----------:|:-----:|:---:|:-------:|
| **Agent Personas** | ✅ | ✅ | ✅ | ✅ | ⚠️ | ❌ |
| **Dynamic Skills** | ✅ | ⚠️ | ✅ | ✅ | ❌ | ❌ |
| **Rules Enforcement**| ✅ | ✅ | ✅ | ✅ | ✅ | ⚠️ |
| **Command Execution**| ✅ | ❌ | ✅ | ✅ | ❌ | ❌ |
| **Multi-Agent** | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ |

---

## Architecture

```
Nexus-iOS
├── Skills (34+)        # Executable markdown capabilities
│   ├── SwiftUI         # UI components, animations, accessibility
│   ├── TCA             # State management, reducers, effects
│   ├── Infrastructure  # Persistence, networking, security
│   └── Web3            # Crypto, wallets, blockchain
├── Agents (18+)        # Specialized AI personas
│   ├── TCA Architect   # Reviews reducer patterns
│   ├── SwiftUI Designer# Enforces HIG compliance
│   └── Security Reviewer# Checks for vulnerabilities
├── Commands (12+)      # CLI automation macros
│   ├── build           # Build project
│   ├── test            # Run all tests
│   └── deploy          # Deploy to TestFlight
├── Rules (11+)         # Strict guidelines
│   ├── Swift 6         # Concurrency, Sendable
│   ├── SwiftUI         # Architecture patterns
│   └── TCA             # Convention enforcement
├── Hooks (7+)          # Git hooks
│   ├── pre-commit      # Lint, format, type check
│   └── pre-push        # Run tests
└── Adapters (7+)       # AI tool integrations
    ├── Antigravity     # Gemini CLI
    ├── Cursor          # Cursor IDE
    └── Claude Code     # Anthropic's Claude
```

---

## Installation Profiles

Choose the right profile for your needs:

### Minimal
```bash
./install.sh --target claude --profile minimal
```
- Core skills only (SwiftUI, TCA basics)
- Essential rules
- No hooks

### Core (Default)
```bash
./install.sh --target claude --profile core
```
- All skills
- All agents
- Essential rules
- Basic hooks

### Full
```bash
./install.sh --target claude --profile full
```
- Everything in Core
- All hooks (pre-commit, pre-push)
- All commands
- Advanced adapters

---

## Contributing

We welcome contributions! See [CONTRIBUTING.md](CONTRIBUTING.md) for:
- How to add new Skills
- How to add new Agents
- How to add new Commands
- PR templates and review process

---

## License

MIT License © 2026 iMartinDav. See [LICENSE](LICENSE) for details.

---

<p align="center">
  <strong>Built with by the iOS community</strong>
</p>