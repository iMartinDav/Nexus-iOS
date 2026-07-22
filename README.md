<div align="center">
  <h1>🌌 Nexus-iOS</h1>
  <p><b>The Operating System for iOS AI Agent Harnesses</b></p>
  
  [![GitHub Trending](https://img.shields.io/badge/GitHub-Trending_#1-blueviolet?style=for-the-badge)](#)
  [![Tuist Support](https://img.shields.io/badge/Tuist-Native-blue?style=for-the-badge)](#)
  [![TCA Ready](https://img.shields.io/badge/TCA-Native-green?style=for-the-badge)](#)

</div>

## What is Nexus-iOS?

Nexus-iOS is not a config pack. It is a **complete operating system for AI agents** developing in the Apple Ecosystem. Inspired by the architecture of ECC and the virality of awesome-claude-skills, Nexus-iOS gives any LLM (Claude, Antigravity, Cursor, Hermes) the *skills*, *instincts*, and *commands* needed to autonomously build, refactor, and deploy iOS apps using modern standards: **SwiftUI, Tuist, and The Composable Architecture (TCA)**.

### Why Nexus?
Most AI agents hallucinate when dealing with Xcode project files (`.xcodeproj`). They struggle with state management in complex apps. Nexus solves this by forcing agents into a Tuist-first, TCA-first paradigm with hundreds of atomic skills.

## 🧠 Core Architecture

Nexus-iOS is divided into four main pillars:

### 1. Agents (`.agents/`)
Pre-defined roles that dictate how an AI behaves.
* `tuist-architect.md`: Masters project generation and graph dependencies.
* `tca-reviewer.md`: Ensures strict unidirectional data flow.
* `apple-hig-auditor.md`: Enforces Apple Human Interface Guidelines.

### 2. Skills (`.skills/`)
Atomic, highly-specific markdown files that teach the AI how to implement specific iOS features perfectly.
* `swiftui-animations.md`
* `coredata-migrations.md`
* `widgetkit-liveactivities.md`

### 3. Commands (`.commands/`)
Executable scripts that agents can trigger to interact with the environment.
* `/build` - Compiles the Tuist project.
* `/audit-tca` - Scans for TCA anti-patterns.
* `/deploy` - Triggers Fastlane.

### 4. Plugins (`plugins/`)
Native integrations for all major AI runners.
* `.cursor`, `.claude`, `.antigravity`, `.hermes`, `.xcode`

## 🚀 Quick Start

1. Clone Nexus into your iOS project root.
2. Link your AI runner to the `plugins/` folder.
3. Tell your Agent: `"Adopt the tuist-architect persona from Nexus and audit my project."`
