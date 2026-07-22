#!/bin/bash
echo "==> Session End: Saving context..."
mkdir -p .nexus/sessions
echo "Session ended at $(date)" > .nexus/sessions/last.md
