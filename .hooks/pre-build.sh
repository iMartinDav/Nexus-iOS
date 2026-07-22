#!/bin/bash
echo "==> Pre-Build: Validating Tuist manifest..."
swiftc -parse Project.swift || exit 1
