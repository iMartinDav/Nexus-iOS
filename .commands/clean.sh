#!/bin/bash
echo "==> Cleaning project..."
rm -rf ~/Library/Developer/Xcode/DerivedData/Nexus-*
tuist clean
swift package purge-cache
rm -rf .build
