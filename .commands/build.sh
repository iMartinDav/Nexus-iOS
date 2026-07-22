#!/bin/bash
# Nexus Command: /build
# Description: Generates the Tuist project and builds the app using xcodebuild.

set -e

echo "🌌 Nexus: Starting Build Pipeline..."

# Check if mise/tuist is installed
if ! command -v tuist &> /dev/null; then
    echo "❌ Tuist is not installed or not in PATH."
    exit 1
fi

echo "📦 Generating project with Tuist..."
tuist generate

# Find the generated workspace
WORKSPACE=$(find . -maxdepth 1 -name "*.xcworkspace" | head -n 1)

if [ -z "$WORKSPACE" ]; then
    echo "❌ No workspace generated."
    exit 1
fi

echo "🔨 Building Workspace: $WORKSPACE"
xcodebuild clean build -workspace "$WORKSPACE" -scheme "App" -destination 'platform=iOS Simulator,name=iPhone 15,OS=latest' | xcpretty

echo "✅ Build Successful!"
