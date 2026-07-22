#!/bin/bash
echo "==> Profiling memory..."
xcrun instruments -t Leaks -w "iPhone 15 Pro"
