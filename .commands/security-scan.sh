#!/usr/bin/env bash
set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}🔒 Nexus-iOS Security Scanner${NC}"
echo -e "Scanning for vulnerabilities and security issues..."
echo ""

ISSUES=0

# Check for hardcoded secrets
echo -e "${YELLOW}Checking for hardcoded secrets...${NC}"
if grep -r "sk_live_\|sk_test_\|password\s*=\s*\"" --include="*.swift" . 2>/dev/null; then
    echo -e "${RED}❌ Found hardcoded secrets${NC}"
    ISSUES=$((ISSUES + 1))
else
    echo -e "${GREEN}✅ No hardcoded secrets found${NC}"
fi

# Check for insecure network calls
echo -e "${YELLOW}Checking for insecure network calls...${NC}"
if grep -r "http://" --include="*.swift" . 2>/dev/null | grep -v "localhost" | grep -v "127.0.0.1"; then
    echo -e "${RED}❌ Found insecure HTTP URLs${NC}"
    ISSUES=$((ISSUES + 1))
else
    echo -e "${GREEN}✅ No insecure HTTP URLs${NC}"
fi

# Check for deprecated APIs
echo -e "${YELLOW}Checking for deprecated APIs...${NC}"
DEPRECATED_APIS=("UIWebView" "UIAlertView" "UIActionSheet" "NSURLConnection")
for api in "${DEPRECATED_APIS[@]}"; do
    if grep -r "$api" --include="*.swift" . 2>/dev/null; then
        echo -e "${RED}❌ Found deprecated API: $api${NC}"
        ISSUES=$((ISSUES + 1))
    fi
done
if [ $ISSUES -eq 0 ]; then
    echo -e "${GREEN}✅ No deprecated APIs found${NC}"
fi

# Check for weak cryptography
echo -e "${YELLOW}Checking for weak cryptography...${NC}"
WEAK_CRYPTO=("MD5" "SHA1" "DES" "RC4")
for algo in "${WEAK_CRYPTO[@]}"; do
    if grep -r "$algo" --include="*.swift" . 2>/dev/null | grep -v "// " | grep -v "test"; then
        echo -e "${RED}❌ Found weak cryptography: $algo${NC}"
        ISSUES=$((ISSUES + 1))
    fi
done
if [ $ISSUES -eq 0 ]; then
    echo -e "${GREEN}✅ No weak cryptography found${NC}"
fi

# Check for missing Sendable conformances
echo -e "${YELLOW}Checking for missing Sendable conformances...${NC}"
if grep -r "class.*{" --include="*.swift" . 2>/dev/null | grep -v "Sendable" | grep -v "@unchecked"; then
    echo -e "${YELLOW}⚠️  Some classes may need Sendable conformance${NC}"
fi

# Check for force unwraps
echo -e "${YELLOW}Checking for force unwraps...${NC}"
FORCE_UNWRAPS=$(grep -r "!" --include="*.swift" . 2>/dev/null | grep -v "!=" | grep -v "// " | grep -v "IBOutlet" | wc -l)
if [ $FORCE_UNWRAPS -gt 0 ]; then
    echo -e "${YELLOW}⚠️  Found $FORCE_UNWRAPS potential force unwraps${NC}"
fi

echo ""
if [ $ISSUES -eq 0 ]; then
    echo -e "${GREEN}✅ Security scan complete - no critical issues found${NC}"
else
    echo -e "${RED}❌ Security scan found $ISSUES critical issues${NC}"
    exit 1
fi