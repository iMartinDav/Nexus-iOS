# Changelog

All notable changes to Nexus-iOS will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Security scanner command (`security-scan.sh`)
- Feature scaffolding command (`scaffold-feature.sh`)
- Memory vault system for continuous learning
- Comprehensive documentation in `docs/`
- Swift code examples in `src/Examples/`
- Package.swift for Swift Package Manager support
- Unit tests for TCA features
- Enhanced GitHub Actions workflow

### Changed
- Fixed install.sh path bugs (was using `skills/`, now uses `.skills/`)
- Improved README with better structure and "Why Nexus-iOS?" section
- Updated CI/CD workflow with security scanning and linting

### Fixed
- Install script now correctly copies from `.skills/`, `.agents/`, `.rules/`, `.commands/`
- Added `.hooks/` to installation process

## [1.0.0] - 2026-07-26

### Added
- Initial release
- 34+ skills for SwiftUI, TCA, Infrastructure, Testing, Web3
- 18+ specialized agents
- 12+ CLI commands
- 11+ strict rules
- 7+ hooks
- 7+ adapters (Antigravity, Cursor, Claude Code, Codex, Hermes, Zed, Copilot)
- Cross-AI parity support
- Installation profiles (minimal, core, full)