# Xcode Build Settings

## Description
Optimize Xcode build settings for performance, security, and modern Swift/iOS standards.

## When to Use
- Setting up new Xcode projects
- Optimizing build performance
- Configuring for production
- Debugging build issues
- Setting up CI/CD

## Essential Build Settings

### Swift Compiler Settings
```
Swift Language Version = Swift 6
Strict Concurrency = Complete
Enable Upcoming Features = YES
```

### Debug Settings
```
Optimization Level = -Onone
Enable Address Sanitizer = YES
Enable Thread Sanitizer = YES
Enable Undefined Behavior Sanitizer = YES
```

### Release Settings
```
Optimization Level = -O
Swift Compilation Mode = Wholemodule
Enable Testability = NO
Strip Debug Symbols = YES
```

## Build Settings in Code

### xcconfig Files
```
// Base.xcconfig
SWIFT_VERSION = 6.0
SWIFT_STRICT_CONCURRENCY = complete
ENABLE_BITCODE = NO

// Debug.xcconfig
#include Base.xcconfig
SWIFT_OPTIMIZATION_LEVEL = -Onone
ENABLE_ADDRESS_SANITIZER = YES

// Release.xcconfig
#include Base.xcconfig
SWIFT_OPTIMIZATION_LEVEL = -O
SWIFT_COMPILATION_MODE = wholemodule
```

### Project Configuration
```swift
// Package.swift
// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "MyApp",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(name: "MyKit", targets: ["MyKit"])
    ],
    targets: [
        .target(
            name: "MyKit",
            swiftSettings: [
                .enableExperimentalFeature("StrictConcurrency"),
                .enableUpcomingFeature("ExistentialAny")
            ]
        )
    ]
)
```

## Build Phases

### Run Script Phase
```bash
#!/bin/bash
# lint.sh
if which swiftlint > /dev/null; then
    swiftlint lint --reporter xcode
else
    echo "warning: SwiftLint not installed"
fi
```

### Copy Resources
```bash
#!/bin/bash
# copy-resources.sh
cp -R "${SRCROOT}/Resources/" "${BUILT_PRODUCTS_DIR}/${PRODUCT_NAME}.app/"
```

## Performance Optimization

### Build Speed
- Enable incremental builds
- Use whole module compilation for release
- Set appropriate warning levels
- Use build pre-compilation headers

### Binary Size
- Enable dead code stripping
- Strip debug symbols in release
- Use asset catalogs for images
- Enable LTO (Link Time Optimization) for release

## Security Settings

### App Transport Security
```xml
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <false/>
    <key>NSExceptionDomains</key>
    <dict>
        <key>api.example.com</key>
        <dict>
            <key>NSExceptionRequiresForwardSecrecy</key>
            <true/>
        </dict>
    </dict>
</dict>
```

### Keychain Sharing
```xml
<key>keychain-access-groups</key>
<array>
    <string>$(AppIdentifierPrefix)com.company.app</string>
</array>
```

## CI/CD Settings

### Environment Variables
```yaml
# GitHub Actions
env:
  DEVELOPER_DIR: /Applications/Xcode.app/Contents/Developer
  CODE_SIGN_IDENTITY: ""
  CODE_SIGNING_REQUIRED: NO
```

### Fastlane Settings
```ruby
# Fastfile
default_platform(:ios)

platform :ios do
  lane :beta do
    build_app(
      scheme: "MyApp",
      export_method: "ad-hoc",
      xcargs: "-allowProvisioningUpdates"
    )
  end
end
```

## Common Patterns

### Multiple Targets
```
Target: MyApp
├── MyApp (iOS)
├── MyAppTests
├── MyAppUITests
└── MyAppKit (Framework)
```

### Build Configurations
```
Debug
├── Optimization: -Onone
├── Sanitizers: YES
└── Testability: YES

Release
├── Optimization: -O
├── Sanitizers: NO
└── Testability: NO
```

## Common Mistakes

1. **Not using xcconfig files** - Hardcode settings in xcconfig for maintainability
2. **Ignoring build settings inheritance** - Use #include for shared settings
3. **Missing CI/CD settings** - Set CODE_SIGNING_REQUIRED=NO for CI
4. **Not enabling sanitizers in debug** - Always use sanitizers during development
5. **Forgetting release optimizations** - Enable stripping and LTO for production

## Resources

- [Xcode Build Settings Docs](https://help.apple.com/xcode/mac/current/)
- [Swift Build Settings](https://www.swift.org/blog/)
