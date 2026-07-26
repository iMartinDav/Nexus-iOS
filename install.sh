#!/usr/bin/env bash
set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

TARGET=""
PROFILE="core"
DRY_RUN=0

usage() {
    echo -e "Usage: $0 [options]"
    echo -e "Options:"
    echo -e "  --target <tool>    Target AI tool (antigravity, cursor, claude, codex, hermes, zed, copilot)"
    echo -e "  --profile <level>  Install profile (minimal, core, full) [default: core]"
    echo -e "  --dry-run          Show what would be done without doing it"
    echo -e "  -h, --help         Show this help"
    exit 1
}

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --target) TARGET="$2"; shift ;;
        --profile) PROFILE="$2"; shift ;;
        --dry-run) DRY_RUN=1 ;;
        -h|--help) usage ;;
        *) echo "Unknown parameter passed: $1"; usage ;;
    esac
    shift
done

if [ -z "$TARGET" ]; then
    echo -e "${RED}Error: --target is required.${NC}"
    usage
fi

echo -e "${BLUE}🚀 Installing Nexus-iOS for $TARGET (Profile: $PROFILE)${NC}"

INSTALL_DIR=""
case $TARGET in
    antigravity) INSTALL_DIR="$HOME/.gemini/config/plugins/nexus-ios" ;;
    cursor) INSTALL_DIR="./.cursor" ;;
    claude) INSTALL_DIR="./.claude" ;;
    codex|hermes|zed|copilot) INSTALL_DIR="./.ai-agents" ;;
    *) echo -e "${RED}Unknown target: $TARGET${NC}"; exit 1 ;;
esac

if [ $DRY_RUN -eq 1 ]; then
    echo -e "${YELLOW}DRY RUN: Would create directory $INSTALL_DIR${NC}"
    echo -e "${YELLOW}DRY RUN: Would copy skills, agents, rules, commands${NC}"
    echo -e "${GREEN}✨ Dry run complete!${NC}"
    exit 0
fi

echo -e "📂 Creating directories..."
mkdir -p "$INSTALL_DIR/.skills"
mkdir -p "$INSTALL_DIR/.agents"
mkdir -p "$INSTALL_DIR/.rules"
mkdir -p "$INSTALL_DIR/.commands"
mkdir -p "$INSTALL_DIR/.hooks"

echo -e "📦 Copying files..."
cp -R .skills/* "$INSTALL_DIR/.skills/" 2>/dev/null || true
cp -R .agents/* "$INSTALL_DIR/.agents/" 2>/dev/null || true
cp -R .rules/* "$INSTALL_DIR/.rules/" 2>/dev/null || true
cp -R .commands/* "$INSTALL_DIR/.commands/" 2>/dev/null || true
cp -R .hooks/* "$INSTALL_DIR/.hooks/" 2>/dev/null || true

echo -e "🔌 Copying adapters..."
mkdir -p "$INSTALL_DIR/adapters"
cp -R adapters/* "$INSTALL_DIR/adapters/" 2>/dev/null || true

echo -e "${GREEN}✅ Nexus-iOS installed successfully for $TARGET!${NC}"
echo -e "Restart your agent/IDE to apply the changes."
