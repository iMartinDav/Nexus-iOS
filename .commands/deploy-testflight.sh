#!/bin/bash
echo "==> Deploying to TestFlight..."
fastlane increment_build_number
fastlane gym
fastlane pilot upload
