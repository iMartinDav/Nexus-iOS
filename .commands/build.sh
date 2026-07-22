#!/bin/bash
echo "==> Generating project with Tuist..."
tuist generate
echo "==> Building project..."
xcodebuild -workspace Nexus.xcworkspace -scheme Nexus -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 15 Pro' | xcpretty
