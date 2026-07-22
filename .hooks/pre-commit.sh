#!/bin/bash
echo "==> Pre-Commit: Running lint and security scan..."
.commands/lint.sh
.commands/security-scan.sh
