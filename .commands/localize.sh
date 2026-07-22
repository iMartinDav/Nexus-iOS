#!/bin/bash
echo "==> Extracting localizations..."
xcodebuild -exportLocalizations -localizationPath . -project Nexus.xcodeproj
echo "==> Checking for missing translations..."
