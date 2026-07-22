#!/bin/bash
echo "==> Session Start: Loading project context..."
cat .nexus/sessions/last.md 2>/dev/null || echo "No previous session data."
git log -n 5 --oneline
