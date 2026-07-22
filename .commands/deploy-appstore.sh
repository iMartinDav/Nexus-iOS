#!/bin/bash
echo "==> Deploying to App Store..."
fastlane gym
fastlane deliver
git tag "release-$(date +%Y%m%d)"
git push --tags
