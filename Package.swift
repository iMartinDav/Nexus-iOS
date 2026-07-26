// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Nexus-iOS",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .watchOS(.v10),
        .tvOS(.v17),
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "NexusSkills",
            targets: ["NexusSkills"]
        ),
        .library(
            name: "NexusAgents",
            targets: ["NexusAgents"]
        ),
        .library(
            name: "NexusExamples",
            targets: ["NexusExamples"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/pointfreeco/swift-composable-architecture", from: "1.0.0"),
        .package(url: "https://github.com/pointfreeco/swift-dependencies", from: "1.0.0"),
        .package(url: "https://github.com/pointfreeco/swift-snapshot-testing", from: "1.15.0"),
        .package(url: "https://github.com/realm/SwiftLint", from: "0.56.0")
    ],
    targets: [
        .target(
            name: "NexusSkills",
            dependencies: []
        ),
        .target(
            name: "NexusAgents",
            dependencies: []
        ),
        .target(
            name: "NexusExamples",
            dependencies: [
                .product(name: "ComposableArchitecture", package: "swift-composable-architecture"),
                .product(name: "Dependencies", package: "swift-dependencies")
            ]
        ),
        .testTarget(
            name: "NexusTests",
            dependencies: [
                "NexusSkills",
                "NexusAgents",
                "NexusExamples",
                .product(name: "SnapshotTesting", package: "swift-snapshot-testing")
            ]
        )
    ]
)