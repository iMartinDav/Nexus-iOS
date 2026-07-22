#!/bin/bash
echo "==> Scanning for hardcoded secrets..."
grep -r -i "api_key" Sources/ || echo "No hardcoded API keys found."
grep -r -i "NSAppTransportSecurity" Nexus/Info.plist || echo "No ATS exceptions found."
grep -r -i "UserDefaults.standard.set" Sources/ | grep -i "password\|token" || echo "No insecure storage of credentials."
