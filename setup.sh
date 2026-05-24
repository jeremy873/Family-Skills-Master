#!/bin/bash

SHARED_DIR="/Users/Shared/.agents/skills"
USER_CLAUDE_DIR="$HOME/.claude/skills"

echo "🚀 Initializing Family AI Skills Deployment..."

mkdir -p "$SHARED_DIR"
mkdir -p "$USER_CLAUDE_DIR"

echo "📦 Syncing master toolboxes to Shared directory..."
cp -R ./skills/* "$SHARED_DIR/" 2>/dev/null

sudo chmod -R 755 /Users/Shared/.agents

echo "🔗 Wiring up your Claude session shortcuts..."
for dir in "$SHARED_DIR"/*/; do
  skill_name=$(basename "$dir")
  ln -s "$dir" "$USER_CLAUDE_DIR/$skill_name" 2>/dev/null
done

echo "✅ Success! Boot up Claude and type 'list my skills' to verify your new superpowers."
