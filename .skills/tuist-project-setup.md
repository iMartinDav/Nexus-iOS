---
name: tuist-project-setup
description: Setup and configure Tuist for iOS project generation
tags: [ios, tuist, project-generation, build-system, modularization]
version: 1.0.0
author: Nexus-iOS
---

# Tuist Project Setup Skill

This skill configures Tuist for Xcode project generation, modularization, and build optimization.

## Prerequisites

```bash
# Install Tuist
curl -Ls https://install.tuist.io | bash

# Or via Homebrew
brew install tuist
```

## Quick Setup

When user asks to setup Tuist, run these commands:

### 1. Initialize Tuist

```bash
cd /path/to/project
tuist init
```

### 2. Create Project.swift

Create `Project.swift` at project root:

```swift
import ProjectDescription

let project = Project(
    name: "MyApp",
    organizationName: "MyOrganization",
    targets: [
        .target(
            name: "MyApp",
            destinations: [.iPhone, .iPad],
            product: .app,
            bundleId: "com.myorganization.myapp",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                ]
            ),
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [
                .external(name: "ComposableArchitecture"),
                .target(name: "MyAppKit")
            ]
        ),
        .target(
            name: "MyAppKit",
            destinations: [.iPhone, .iPad],
            product: .framework,
            bundleId: "com.myorganization.myappkit",
            deploymentTargets: .iOS("17.0"),
            sources: ["Modules/MyAppKit/Sources/**"],
            dependencies: []
        ),
        .target(
            name: "MyAppTests",
            destinations: [.iPhone, .iPad],
            product: .unitTests,
            bundleId: "com.myorganization.myapptests",
            deploymentTargets: .iOS("17.0"),
            sources: ["Tests/**"],
            dependencies: [
                .target(name: "MyApp"),
                .external(name: "SnapshotTesting")
            ]
        )
    ]
)
```

### 3. Create Tuist.swift

Create `Tuist/Tuist.swift`:

```swift
import ProjectDescription

let tuist = Tuist(
    project: .tuist()
)
```

### 4. Create Package.swift

Create `Tuist/Package.swift`:

```swift
import ProjectDescription

let package = Package(
    packages: [
        .remote(
            url: "https://github.com/pointfreeco/swift-composable-architecture",
            requirement: .upToNextMajor(from: "1.0.0")
        ),
        .remote(
            url: "https://github.com/pointfreeco/swift-snapshot-testing",
            requirement: .upToNextMajor(from: "1.15.0")
        ),
        .remote(
            url: "https://github.com/realm/SwiftLint",
            requirement: .upToNextMajor(from: "0.56.0")
        )
    ]
)
```

### 5. Create Config.swift

Create `Tuist/Config.swift`:

```swift
import ProjectDescription

let config = Config(
    generationOptions: [
        .xcodeProjectName("MyApp"),
        .enableAutomaticSchemes(true)
    ]
)
```

### 6. Generate and Open

```bash
tuist install
tuist generate
```

## Modularization Pattern

### Module Structure

```
MyApp/
├── Project.swift
├── Tuist/
│   ├── Tuist.swift
│   ├── Config.swift
│   └── Package.swift
├── Sources/
│   ├── App/
│   │   └── MyAppApp.swift
│   └── Features/
│       ├── Home/
│       │   └── HomeView.swift
│       └── Profile/
│           └── ProfileView.swift
├── Modules/
│   ├── MyAppKit/
│   │   └── Sources/
│   │       ├── Models/
│   │       ├── Services/
│   │       └── Utilities/
│   ├── Network/
│   │   └── Sources/
│   └── UIComponents/
│       └── Sources/
└── Tests/
```

### Adding a New Module

1. Create directory: `mkdir -p Modules/Feature/Sources`
2. Add target to `Project.swift`
3. Run `tuist generate`

## Build Optimization

### Remote Caching

```bash
# Enable remote caching
tuist cache warm

# Generate with cache
tuist generate
```

### Selective Testing

```bash
# Run only affected tests
tuist test -- selective
```

## Common Commands

```bash
# Initialize new project
tuist init

# Generate Xcode project
tuist generate

# Edit project manifests
tuist edit

# Clean generated files
tuist clean

# Visualize dependencies
tuist graph

# Install dependencies
tuist install

# Update dependencies
tuist update
```

## GitHub Actions Integration

```yaml
name: Tuist CI

on:
  push:
    branches: [ main ]

jobs:
  build:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Install Tuist
        run: curl -Ls https://install.tuist.io | bash
      
      - name: Fetch dependencies
        run: tuist fetch
      
      - name: Generate project
        run: tuist generate
      
      - name: Build
        run: xcodebuild build -workspace MyApp.xcworkspace -scheme MyApp -destination 'platform=iOS Simulator,name=iPhone 15'
      
      - name: Test
        run: xcodebuild test -workspace MyApp.xcworkspace -scheme MyApp -destination 'platform=iOS Simulator,name=iPhone 15'
```

## Best Practices

1. **Don't commit generated files** - Add `*.xcodeproj` and `*.xcworkspace` to `.gitignore`
2. **Use helpers** - Create `ProjectDescriptionHelpers` for reusable patterns
3. **Modularize early** - Start with feature modules from day one
4. **Enable caching** - Use Tuist Cloud for team builds
5. **Use schemes** - Define schemes in `Project.swift` for consistency