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

## Supported AI Tools

Nexus-iOS is fully compatible with the leading AI agents and IDEs:
<p align="center">
  <code>Antigravity</code> • <code>Cursor</code> • <code>Claude Code</code> • <code>Codex</code> • <code>Hermes</code> • <code>Zed</code> • <code>Copilot</code>
</p>

## 🚀 What is Nexus-iOS?

**Nexus-iOS** transforms your favorite AI coding assistant into a Senior iOS Architect. It provides a standardized operating system of **Skills, Agents, Rules, Commands, Hooks, and Adapters** specifically tuned for building modern iOS, macOS, watchOS, and visionOS applications using Swift 6, SwiftUI, and The Composable Architecture (TCA).

Stop fighting your AI about `ObservableObject` vs `@Observable`. Stop explaining TCA reducer protocols. Nexus-iOS gives your AI the context, rules, and workflows it needs out of the box.

## 🏗 Architecture

```mermaid
graph TD
    A[Nexus-iOS OS] --> B(Skills)
    A --> C(Agents)
    A --> D(Commands)
    A --> E(Rules)
    A --> F(Hooks)
    A --> G(Adapters)
    
    B --> B1[SwiftUI / TCA]
    C --> C1[Code Reviewer]
    D --> D1[Scaffold Feature]
    E --> E1[Strict Swift 6]
    F --> F1[Git Hooks]
    G --> G1[Antigravity, Cursor, etc.]
```

## ⚡️ Quick Start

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

## 📦 What's Inside

| Component | Count | Description |
|-----------|-------|-------------|
| **Skills** | 30+ | Executable markdown capabilities for TCA, SwiftUI, Web3, testing, and more. |
| **Agents** | 15+ | Specialized personas like `TCA-Architect`, `SwiftUI-Designer`, `CoreData-Expert`. |
| **Commands** | 12+ | CLI macros for scaffolding, testing, and profiling. |
| **Rules** | 11+ | Strict guidelines enforcing Swift 6, `@Sendable`, and proper architecture. |
| **Hooks** | 5+ | Pre-commit and pre-push hooks to enforce rules automatically. |

## 🛠 Skill Categories

- **SwiftUI & UI/UX**: Deep integration with the latest Apple Human Interface Guidelines, custom layout APIs, and sensory feedback.
- **TCA (The Composable Architecture)**: Advanced state management patterns, dependency injection, and effect handling.
- **Infrastructure & Persistence**: SwiftData, Core Data, Keychain, and AppStorage synchronization.
- **Testing**: XCTest, UI tests, point-free snapshot testing, and mutation testing.
- **Web3 & Networking**: Seamless async/await API integration, WebSocket streaming, and secure enclave bridging.

## ⚖️ Cross-AI Parity Table

| Feature | Antigravity | Cursor | Claude Code | Zed | Copilot |
|---------|:---:|:---:|:---:|:---:|:---:|
| **Agent Personas** | ✅ | ✅ | ✅ | ⚠️ | ❌ |
| **Dynamic Skills** | ✅ | ⚠️ | ✅ | ❌ | ❌ |
| **Rules Enforcement**| ✅ | ✅ | ✅ | ✅ | ⚠️ |
| **Command Execution**| ✅ | ❌ | ✅ | ❌ | ❌ |
| **Multi-Agent** | ✅ | ❌ | ❌ | ❌ | ❌ |

## 🤝 Contributing
See [CONTRIBUTING.md](CONTRIBUTING.md) for details on how to add new Skills, Agents, or Rules.

## 📄 License
MIT License © 2026 iMartinDav. See [LICENSE](LICENSE) for details.
