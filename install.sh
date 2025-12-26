#!/bin/bash

# Claude Skills Ecosystem Installer
# Installs skills and commands to ~/.claude/

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "🚀 Installing Claude Skills Ecosystem..."

# Create ~/.claude if it doesn't exist
mkdir -p "$CLAUDE_DIR"

# Backup existing skills/commands if they exist
if [ -d "$CLAUDE_DIR/skills" ] && [ ! -L "$CLAUDE_DIR/skills" ]; then
    echo "📦 Backing up existing skills to ~/.claude/skills.backup"
    mv "$CLAUDE_DIR/skills" "$CLAUDE_DIR/skills.backup.$(date +%Y%m%d%H%M%S)"
fi

if [ -d "$CLAUDE_DIR/commands" ] && [ ! -L "$CLAUDE_DIR/commands" ]; then
    echo "📦 Backing up existing commands to ~/.claude/commands.backup"
    mv "$CLAUDE_DIR/commands" "$CLAUDE_DIR/commands.backup.$(date +%Y%m%d%H%M%S)"
fi

# Remove existing symlinks if they exist
[ -L "$CLAUDE_DIR/skills" ] && rm "$CLAUDE_DIR/skills"
[ -L "$CLAUDE_DIR/commands" ] && rm "$CLAUDE_DIR/commands"

# Create symlinks
echo "🔗 Creating symlinks..."
ln -s "$SCRIPT_DIR/skills" "$CLAUDE_DIR/skills"
ln -s "$SCRIPT_DIR/commands" "$CLAUDE_DIR/commands"

echo ""
echo "✅ Installation complete!"
echo ""
echo "Skills installed:"
find "$SCRIPT_DIR/skills" -name "SKILL.md" | wc -l | xargs echo "  -"
echo ""
echo "Commands installed:"
find "$SCRIPT_DIR/commands" -name "command.md" | wc -l | xargs echo "  -"
echo ""
echo "Location: $CLAUDE_DIR"
echo ""
echo "To update skills, just 'git pull' in this repo."
