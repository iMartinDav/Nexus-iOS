---
name: xcode-cloud-cicd
description: Setup Xcode Cloud CI/CD for iOS apps
tags: [ios, xcode-cloud, ci-cd, automation, testing]
version: 1.0.0
author: Nexus-iOS
---

# Xcode Cloud CI/CD Skill

This skill configures Xcode Cloud for automated iOS builds, testing, and deployment.

## Prerequisites

- Xcode 15+
- Apple Developer Program membership
- GitHub/GitLab repository

## Quick Setup

When user asks to setup Xcode Cloud, follow these steps:

### 1. Create workflow.yml

Create `.xcode-cloud/workflows.yml`:

```yaml
name: iOS CI/CD

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

jobs:
  build-and-test:
    runs-on: macos-14
    steps:
      - name: Checkout
        uses: actions/checkout@v4
      
      - name: Select Xcode
        run: sudo xcode-select -s /Applications/Xcode_15.2.app
      
      - name: Build
        run: |
          xcodebuild build \
            -scheme MyApp \
            -destination 'platform=iOS Simulator,name=iPhone 15' \
            -derivedDataPath ./DerivedData
      
      - name: Test
        run: |
          xcodebuild test \
            -scheme MyApp \
            -destination 'platform=iOS Simulator,name=iPhone 15' \
            -derivedDataPath ./DerivedData
      
      - name: Upload Test Results
        uses: actions/upload-artifact@v4
        if: always()
        with:
          name: test-results
          path: ./DerivedData/Logs/Test/*.xcresult
```

### 2. Create Fastfile for Xcode Cloud

Create `fastlane/Fastfile`:

```ruby
default_platform(:ios)

platform :ios do
  desc "Build for Xcode Cloud"
  lane :build do
    # Use Xcode Cloud environment
    if ENV["CI"]
      # Xcode Cloud provides these
      build_number = ENV["BUILD_NUMBER"]
      version_number = ENV["VERSION_NUMBER"]
    else
      # Local development
      build_number = Time.now.strftime("%Y%m%d%H%M")
      version_number = "1.0.0"
    end
    
    # Update build settings
    update_app_info(
      xcodeproj: "MyApp.xcodeproj",
      bundle_identifier: "com.myorg.myapp"
    )
    
    # Build
    build_app(
      scheme: "MyApp",
      export_method: "app-store",
      output_directory: "./build"
    )
  end
  
  desc "Run tests"
  lane :test do
    scan(
      scheme: "MyApp",
      clean: true,
      code_coverage: true,
      output_types: "html,junit",
      output_directory: "./test_output"
    )
  end
end
```

### 3. Setup Code Signing

Create `fastlane/Appfile`:

```ruby
app_identifier("com.myorg.myapp")
apple_id("your-apple-id@email.com")
team_id("YOUR_TEAM_ID")
itc_team_id("YOUR_ITC_TEAM_ID")
```

### 4. Environment Variables

Set these in Xcode Cloud or GitHub Actions:

```yaml
env:
  FASTLANE_USER: ${{ secrets.FASTLANE_USER }}
  FASTLANE_PASSWORD: ${{ secrets.FASTLANE_PASSWORD }}
  FASTLANE_SESSION: ${{ secrets.FASTLANE_SESSION }}
  TEAM_ID: ${{ secrets.TEAM_ID }}
  MATCH_PASSWORD: ${{ secrets.MATCH_PASSWORD }}
```

## Xcode Cloud Configuration

### Post-Clone Script

Create `ci_scripts/post_clone.sh`:

```bash
#!/bin/bash

# Install dependencies
bundle install

# Install Tuist (if using)
curl -Ls https://install.tuist.io | bash
tuist fetch
tuist generate

# Run pre-build checks
swiftlint lint --strict
```

### Pre-Build Script

Create `ci_scripts/pre_build.sh`:

```bash
#!/bin/bash

# Run tests before build
bundle exec fastlane test

# Check code coverage
if [ $CODE_COVERAGE -lt 80 ]; then
  echo "Code coverage below 80%"
  exit 1
fi
```

### Post-Build Script

Create `ci_scripts/post_build.sh`:

```bash
#!/bin/bash

# Upload to TestFlight
bundle exec fastlane beta

# Notify team
echo "Build uploaded to TestFlight"
```

## GitHub Actions Integration

```yaml
name: iOS CI/CD

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: macos-14
    steps:
      - uses: actions/checkout@v4
      
      - name: Setup Ruby
        uses: ruby/setup-ruby@v1
        with:
          ruby-version: '3.2'
          bundler-cache: true
      
      - name: Install Tuist
        run: curl -Ls https://install.tuist.io | bash
      
      - name: Fetch dependencies
        run: tuist fetch
      
      - name: Generate project
        run: tuist generate
      
      - name: Run tests
        run: bundle exec fastlane test
      
      - name: Build
        run: bundle exec fastlane build
      
      - name: Upload to TestFlight
        if: github.ref == 'refs/heads/main'
        env:
          FASTLANE_USER: ${{ secrets.FASTLANE_USER }}
          FASTLANE_PASSWORD: ${{ secrets.FASTLANE_PASSWORD }}
          FASTLANE_SESSION: ${{ secrets.FASTLANE_SESSION }}
        run: bundle exec fastlane beta
```

## Best Practices

1. **Use Match** - Never commit certificates
2. **Automate everything** - Build, test, deploy
3. **Test before deploy** - Always run tests first
4. **Monitor builds** - Check Xcode Cloud dashboard
5. **Use fastlane** - Simplifies CI/CD scripts