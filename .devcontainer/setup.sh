#!/usr/bin/env bash

set -euo pipefail

echo "Setting up development environment..."

sudo apt-get update
sudo apt-get install -y --no-install-recommends curl wget git build-essential

# Keep global JavaScript tooling in sync across local Dev Containers and Codespaces
npm install -g pnpm @next/eslint-plugin-next eslint prettier typescript @types/node create-next-app

# Removed installation attempts for Claude, Gemini, and Codex CLIs per request

git config --global init.defaultBranch main
git config --global core.autocrlf input
git config --global pull.rebase false

mkdir -p ~/workspace/projects

PROJECT_DIR="/workspaces/interview-feedback-analyzer/feedback-tracker"
if [ -d "$PROJECT_DIR" ] && [ -f "$PROJECT_DIR/package.json" ]; then
	echo "Installing workspace application dependencies (feedback-tracker)..."
	pushd "$PROJECT_DIR" >/dev/null
	if command -v pnpm >/dev/null 2>&1 && [ -f pnpm-lock.yaml ]; then
		pnpm install
	elif [ -f package-lock.json ]; then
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
echo "  - pnpm $(pnpm --version)"
echo "  - Next.js CLI"
echo ""
echo ""
echo "Ready for Next.js development! 🚀"