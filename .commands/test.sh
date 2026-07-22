#!/bin/bash
echo "==> Running tests..."
xcodebuild test -workspace Nexus.xcworkspace -scheme Nexus -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 15 Pro' -resultBundlePath TestResults.xcresult | xcpretty
echo "==> Tests completed. Check TestResults.xcresult."
