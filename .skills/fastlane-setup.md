---
name: fastlane-setup
description: Setup and configure fastlane for iOS app automation
tags: [ios, fastlane, automation, ci-cd, deployment]
version: 1.0.0
author: Nexus-iOS
---

# Fastlane Setup Skill

This skill configures fastlane for automated iOS builds, testing, and deployment.

## Prerequisites

```bash
# Install fastlane via Homebrew (recommended)
brew install fastlane

# Or via Ruby gem
gem install fastlane
```

## Quick Setup

When user asks to setup fastlane, run these commands:

### 1. Initialize Fastlane

```bash
cd /path/to/ios/project
fastlane init
```

### 2. Create Fastfile

Create `fastlane/Fastfile` with this content:

```ruby
default_platform(:ios)

platform :ios do
  desc "Push a new beta build to TestFlight"
  lane :beta do
    # Increment build number
    increment_build_number(
      xcodeproj: "YourApp.xcodeproj"
    )
    
    # Build the app
    build_app(
      scheme: "YourApp",
      export_method: "app-store"
    )
    
    # Upload to TestFlight
    upload_to_testflight(
      skip_waiting_for_build_processing: true
    )
  end

  desc "Push a new build to App Store"
  lane :release do
    # Run tests first
    scan(
      scheme: "YourApp",
      clean: true
    )
    
    # Build the app
    build_app(
      scheme: "YourApp",
      export_method: "app-store"
    )
    
    # Upload to App Store
    upload_to_app_store(
      force: true,
      skip_screenshots: true,
      skip_metadata: false
    )
  end

  desc "Take screenshots"
  lane :screenshots do
    capture_screenshots(
      scheme: "YourApp"
    )
  end

  desc "Run tests"
  lane :test do
    scan(
      scheme: "YourApp",
      clean: true,
      code_coverage: true
    )
  end

  # Error handling
  error do |lane, exception|
    # This block is called if there was an error in the lane
    UI.error("Error in lane: #{lane}")
    UI.error("Exception: #{exception}")
  end
end
```

### 3. Create Appfile

Create `fastlane/Appfile`:

```ruby
app_identifier("com.yourcompany.yourapp")
apple_id("your-apple-id@email.com")
team_id("YOUR_TEAM_ID")
```

### 4. Create Matchfile (for code signing)

Create `fastlane/Matchfile`:

```ruby
git_url("git@github.com:your-org/certificates.git")
storage_mode("git")
type("appstore")
app_identifier(["com.yourcompany.yourapp"])
```

### 5. Create Gemfile

Create `Gemfile`:

```ruby
source "https://rubygems.org"

gem "fastlane"
```

Then run:

```bash
bundle install
bundle exec fastlane beta
```

## Common Commands

```bash
# Build and upload to TestFlight
bundle exec fastlane beta

# Run tests
bundle exec fastlane test

# Deploy to App Store
bundle exec fastlane release

# Take screenshots
bundle exec fastlane screenshots

# Clean build
fastlane clean
```

## Code Signing with Match

```bash
# Setup match
fastlane match init

# Fetch certificates
fastlane match appstore

# Reset certificates
fastlane match nuke appstore
```

## CI/CD Integration

### GitHub Actions

```yaml
name: iOS CI/CD

on:
  push:
    branches: [ main ]

jobs:
  build:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Setup Ruby
        uses: ruby/setup-ruby@v1
        with:
          ruby-version: '3.2'
          bundler-cache: true
      
      - name: Install dependencies
        run: bundle install
      
      - name: Build and deploy to TestFlight
        env:
          FASTLANE_USER: ${{ secrets.FASTLANE_USER }}
          FASTLANE_PASSWORD: ${{ secrets.FASTLANE_PASSWORD }}
          FASTLANE_SESSION: ${{ secrets.FASTLANE_SESSION }}
          TEAM_ID: ${{ secrets.TEAM_ID }}
        run: bundle exec fastlane beta
```

## Environment Variables

Set these in your CI environment:

```bash
export FASTLANE_USER="your-apple-id@email.com"
export FASTLANE_PASSWORD="your-apple-password"
export FASTLANE_SESSION="your-2fa-session"
export TEAM_ID="YOUR_TEAM_ID"
export MATCH_PASSWORD="your-match-password"
```

## Troubleshooting

### Common Issues

1. **"No profiles for application"**
   - Run: `fastlane match appstore`
   - Check: `fastlane match diagnose`

2. **"Build failed"**
   - Clean: `fastlane clean`
   - Check scheme: `xcodebuild -list`

3. **"TestFlight upload failed"**
   - Check API key: `fastlane spaceauth`
   - Verify bundle ID matches App Store Connect

## Best Practices

1. **Use Match for code signing** - Never store certificates in repo
2. **Pin fastlane version** - Use Gemfile.lock
3. **Run tests before deploy** - Always test in beta lane
4. **Use environment variables** - Never hardcode secrets
5. **Separate lanes** - Keep beta and release separate