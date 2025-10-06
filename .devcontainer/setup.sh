#!/usr/bin/env bash

set -euo pipefail

echo "Setting up development environment..."

# Ensure global git preferences are aligned across environments
git config --global init.defaultBranch main
git config --global core.autocrlf input
git config --global pull.rebase false

# Removed installation attempts for Claude, Gemini, and Codex CLIs per request

PROJECT_DIR="/workspaces/interview-feedback-analyzer/feedback-tracker"
if [ -d "$PROJECT_DIR" ] && [ -f "$PROJECT_DIR/package.json" ]; then
	echo "Installing workspace application dependencies (feedback-tracker)..."
	pushd "$PROJECT_DIR" >/dev/null
	if [ -f package-lock.json ]; then
		npm ci || npm install
	else
		npm install
	fi
	popd >/dev/null
else
	echo "feedback-tracker project directory not found or missing package.json; skipping app dependency install"
fi

echo "Development environment setup complete!"
echo "Available tools:"
echo "  - Node.js $(node --version)"
echo "  - npm $(npm --version)"
echo "  - Next.js (via workspace dependencies)"
echo ""
echo ""
echo "Ready for Next.js development! 🚀"