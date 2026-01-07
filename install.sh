#!/bin/bash

set -e

REPO_URL="https://raw.githubusercontent.com/etaynaor/claude-model-switcher/main"

echo "Installing Claude Model Switcher..."

# Create directories
mkdir -p ~/.claude/commands
mkdir -p ~/.claude/skills/with-opus
mkdir -p ~/.claude/skills/with-sonnet
mkdir -p ~/.claude/skills/with-haiku

# Download commands
echo "Downloading commands..."
curl -fsSL "$REPO_URL/commands/opus.md" -o ~/.claude/commands/opus.md
curl -fsSL "$REPO_URL/commands/sonnet.md" -o ~/.claude/commands/sonnet.md
curl -fsSL "$REPO_URL/commands/haiku.md" -o ~/.claude/commands/haiku.md

# Download skills
echo "Downloading skills..."
curl -fsSL "$REPO_URL/skills/with-opus/SKILL.md" -o ~/.claude/skills/with-opus/SKILL.md
curl -fsSL "$REPO_URL/skills/with-sonnet/SKILL.md" -o ~/.claude/skills/with-sonnet/SKILL.md
curl -fsSL "$REPO_URL/skills/with-haiku/SKILL.md" -o ~/.claude/skills/with-haiku/SKILL.md

echo ""
echo "Done! Restart Claude Code to use:"
echo "  /opus, /sonnet, /haiku"
echo "  or natural language: 'do this with Haiku'"
