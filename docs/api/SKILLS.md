# Skills Reference

Nexus-iOS provides 34+ skills organized by category.

## SwiftUI Skills

### swiftui-accessibility.md
Enables VoiceOver, Dynamic Type, and accessibility best practices.

**Usage:**
```swift
// AI will generate accessible views
.accessibilityLabel("Button")
.accessibilityHint("Double tap to activate")
```

### swiftui-animations.md
Modern animation patterns using PhaseAnimator and withAnimation.

**Usage:**
```swift
// AI will create fluid animations
.phaseAnimator([false, true]) { content, phase in
    content.scaleEffect(phase ? 1.2 : 1.0)
}
```

### swiftui-glassmorphism.md
Modern visual effects and blur treatments.

### swiftui-scrollview.md
Advanced ScrollView patterns with paging and custom effects.

### swiftui-navigation.md
NavigationStack, NavigationPath, and deep linking.

### swiftui-sheets-modals.md
Sheet presentation and modal patterns.

### swiftui-performance.md
Optimization techniques for smooth 60fps UIs.

### swiftui-charts.md
Swift Charts integration and data visualization.

## TCA Skills

### tca-reducer-patterns.md
Modern TCA 1.0+ reducer patterns with @Dependency.

### tca-testing.md
TestStore patterns for exhaustive testing.

### tca-effects.md
Async streams and long-running effects.

### tca-dependencies.md
Dependency injection and preview providers.

### tca-navigation.md
NavigationStack integration with TCA.

## Infrastructure Skills

### swiftdata-patterns.md
@Model, migrations, and query patterns.

### cloudkit-sync.md
NSPersistentCloudKitContainer setup.

### keychain-security.md
Keychain Services and Secure Enclave.

### storekit2-iap.md
In-app purchases and subscriptions.

### push-notifications.md
Push notification setup and handling.

### networking-async.md
URLSession, async/await, and Codable.

## Testing Skills

### tca-testing.md
TestStore patterns.

### swiftlint-swiftformat.md
Code quality tools integration.

## Web3 Skills

### web3-wallet-connect.md
WalletConnect and Ethereum integration.

### crypto-data-display.md
Real-time price feeds and data display.

### defi-transaction-flow.md
DeFi transaction handling.

### binance-data-density.md
High-density data display patterns.

## Specialized Skills

### apple-hig-compliance.md
Apple Human Interface Guidelines.

### fastlane-deployment.md
Fastlane setup for CI/CD.

### tuist-project-setup.md
Tuist project generation.

### tuist-caching.md
Build caching optimization.

### testflight-ci.md
TestFlight integration.

### dark-mode-theming.md
Dark mode and theming support.

### phantom-pill-buttons.md
Custom button styles.

### widgetkit-liveactivities.md
Widget and Live Activity development.

### app-intents-shortcuts.md
Siri Shortcuts and App Intents.

### adhd-ideation.md
ADHD-friendly design patterns.