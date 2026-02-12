#!/bin/bash
# Memory Vector Search - Semantic search using QMD
# Usage: memory-vsearch.sh <query>

MEMORY_DIR="${MEMORY_DIR:-/home/veryboy/.openclaw/workspace/memory}"
QUERY="$1"
LIMIT=10

if [ -z "$QUERY" ]; then
    echo "Usage: $0 <query> [--limit N]"
    exit 1
fi

if ! command -v qmd &> /dev/null; then
    echo "❌ QMD not installed. Install with: bun install -g qmd"
    exit 1
fi

echo "🧠 Vector search for: $QUERY"
echo ""

# Check if collection exists
if ! qmd ls openclaw-workspace &> /dev/null; then
    echo "Creating QMD collection for workspace..."
    cd /home/veryboy/.openclaw/workspace
    qmd collection add . --name openclaw-workspace --mask "**/*.md"
fi

# Perform vector search
qmd vsearch "$QUERY" -c openclaw-workspace --limit "$LIMIT"
