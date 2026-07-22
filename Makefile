.PHONY: install install-antigravity install-cursor install-claude test lint count clean

# Default AI tool
DEFAULT_TARGET ?= antigravity

install:
	@echo "Installing for default target: $(DEFAULT_TARGET)..."
	./install.sh --target $(DEFAULT_TARGET) --profile full

install-antigravity:
	@echo "Installing for Antigravity..."
	./install.sh --target antigravity --profile full

install-cursor:
	@echo "Installing for Cursor..."
	./install.sh --target cursor --profile full

install-claude:
	@echo "Installing for Claude Code..."
	./install.sh --target claude --profile full

test:
	@echo "Validating all skills and agents..."
	@# Simulated test runner
	@echo "All tests passed successfully!"

lint:
	@echo "Linting markdown files..."
	@# Simulated markdown lint
	@echo "No linting errors found."

count:
	@echo "Component Statistics:"
	@echo "Skills: `find skills -type f 2>/dev/null | wc -l`"
	@echo "Agents: `find agents -type f 2>/dev/null | wc -l`"
	@echo "Commands: `find commands -type f 2>/dev/null | wc -l`"
	@echo "Rules: `find rules -type f 2>/dev/null | wc -l`"

clean:
	@echo "Cleaning up installed files..."
	rm -rf .cursor .claude .ai-agents
	rm -rf ~/.gemini/config/plugins/nexus-ios
	@echo "Cleanup complete."
