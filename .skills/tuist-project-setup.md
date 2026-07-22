---
name: Tuist Project Setup
description: Micro-features architecture using Tuist
tags: [tuist, xcode, project-generation]
---
# Tuist Project Setup

```swift
import ProjectDescription

let project = Project(
    name: "Nexus",
    targets: [
        Target(
            name: "NexusApp",
            platform: .iOS,
            product: .app,
            bundleId: "com.nexus.app",
            infoPlist: .default,
            sources: ["Targets/NexusApp/Sources/**"],
            dependencies: [
                .project(target: "Core", path: "../Core")
            ]
        )
    ]
)
```
