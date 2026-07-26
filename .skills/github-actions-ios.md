---
name: github-actions-ios
description: Setup GitHub Actions CI/CD for iOS projects
tags: [ios, github-actions, ci-cd, automation, testing]
version: 1.0.0
author: Nexus-iOS
---

# GitHub Actions iOS Skill

This skill configures GitHub Actions for automated iOS builds, testing, and deployment.

## Prerequisites

- GitHub repository
- Apple Developer Program membership
- Fastlane installed

## Quick Setup

When user asks to setup GitHub Actions, follow these steps:

### 1. Create workflow.yml

Create `.github/workflows/ios-ci.yml`:

```yaml
name: iOS CI/CD

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

env:
  DEVELOPER_DIR: /Applications/Xcode_15.2.app
  IOS_DESTINATION: 'platform=iOS Simulator,name=iPhone 15'

jobs:
  build-and-test:
    runs-on: macos-14
    steps:
      - name: Checkout
        uses: actions/checkout@v4
      
      - name: Setup Ruby
        uses: ruby/setup-ruby@v1
        with:
          ruby-version: '3.2'
          bundler-cache: true
      
      - name: Install dependencies
        run: bundle install
      
      - name: Run tests
        run: bundle exec fastlane test
      
      - name: Build
        run: bundle exec fastlane build
      
      - name: Upload test results
        uses: actions/upload-artifact@v4
        if: always()
        with:
          name: test-results
          path: fastlane/test_output

  deploy-testflight:
    needs: build-and-test
    if: github.ref == 'refs/heads/main'
    runs-on: macos-14
    steps:
      - name: Checkout
        uses: actions/checkout@v4
      
      - name: Setup Ruby
        uses: ruby/setup-ruby@v1
        with:
          ruby-version: '3.2'
          bundler-cache: true
      
      - name: Install dependencies
        run: bundle install
      
      - name: Deploy to TestFlight
        env:
          FASTLANE_USER: ${{ secrets.FASTLANE_USER }}
          FASTLANE_PASSWORD: ${{ secrets.FASTLANE_PASSWORD }}
          FASTLANE_SESSION: ${{ secrets.FASTLANE_SESSION }}
          TEAM_ID: ${{ secrets.TEAM_ID }}
        run: bundle exec fastlane beta
```

### 2. Create Fastfile

Create `fastlane/Fastfile`:

```ruby
default_platform(:ios)

platform :ios do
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

  desc "Build app"
  lane :build do
    build_app(
      scheme: "MyApp",
      export_method: "ad-hoc",
      output_directory: "./build"
    )
  end

  desc "Deploy to TestFlight"
  lane :beta do
    increment_build_number(
      xcodeproj: "MyApp.xcodeproj"
    )
    
    build_app(
      scheme: "MyApp",
      export_method: "app-store"
    )
    
    upload_to_testflight(
      skip_waiting_for_build_processing: true
    )
  end

  desc "Deploy to App Store"
  lane :release do
    build_app(
      scheme: "MyApp",
      export_method: "app-store"
    )
    
    upload_to_app_store(
      force: true,
      skip_screenshots: true,
      skip_metadata: false
    )
  end
end
```

### 3. Create Gemfile

Create `Gemfile`:

```ruby
source "https://rubygems.org"

gem "fastlane"
```

### 4. Setup Secrets

Add these secrets in GitHub repository settings:

```
FASTLANE_USER=your-apple-id@email.com
FASTLANE_PASSWORD=your-apple-password
FASTLANE_SESSION=your-2fa-session
TEAM_ID=YOUR_TEAM_ID
MATCH_PASSWORD=your-match-password
```

## Advanced Workflow

### Matrix Build

```yaml
jobs:
  build:
    runs-on: macos-14
    strategy:
      matrix:
        destination:
          - 'platform=iOS Simulator,name=iPhone 15'
          - 'platform=iOS Simulator,name=iPhone 15 Pro'
          - 'platform=iOS Simulator,name=iPad Pro 11-inch'
    steps:
      - uses: actions/checkout@v4
      - name: Build
        run: |
          xcodebuild build \
            -scheme MyApp \
            -destination '${{ matrix.destination }}'
```

### Caching

```yaml
jobs:
  build:
    runs-on: macos-14
    steps:
      - uses: actions/checkout@v4
      
      - name: Cache SPM
        uses: actions/cache@v4
        with:
          path: |
            ~/Library/Caches/org.swift.swiftpm
          key: ${{ runner.os }}-spm-${{ hashFiles('**/Package.resolved') }}
      
      - name: Cache DerivedData
        uses: actions/cache@v4
        with:
          path: |
            ~/Library/Developer/Xcode/DerivedData
          key: ${{ runner.os }}-deriveddata-${{ hashFiles('**/*.swift') }}
```

## Best Practices

1. **Use fastlane** - Simplifies CI/CD scripts
2. **Cache dependencies** - Speed up builds
3. **Matrix builds** - Test on multiple simulators
4. **Secret management** - Never commit secrets
5. **Parallel jobs** - Run tests and builds in parallel