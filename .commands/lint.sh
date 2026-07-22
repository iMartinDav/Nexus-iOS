#!/bin/bash
echo "==> Running SwiftFormat..."
swiftformat .
echo "==> Running SwiftLint..."
swiftlint --fix
swiftlint
