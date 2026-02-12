#!/bin/bash
# Memory Search - Full text search across memory files
# Usage: memory-search.sh <query> [--date YYYY-MM-DD]

MEMORY_DIR="${MEMORY_DIR:-/home/veryboy/.openclaw/workspace/memory}"
QUERY="$1"
DATE_FILTER=""
LIMIT=10

# Parse args
while [[ $# -gt 0 ]]; do
    case $1 in
        --date)
            DATE_FILTER="$2"
            shift 2
            ;;
        --limit)
            LIMIT="$2"
            shift 2
            ;;
        *)
            QUERY="$1"
            shift
            ;;
    esac
done

if [ -z "$QUERY" ]; then
    echo "Usage: $0 <query> [--date YYYY-MM-DD] [--limit N]"
    exit 1
fi

echo "🔍 Searching for: $QUERY"
echo "📁 Directory: $MEMORY_DIR"
echo ""

# Try QMD first if available
if command -v qmd &> /dev/null && qmd ls openclaw-workspace &> /dev/null; then
    echo "Using QMD vector search..."
    qmd search "$QUERY" -c openclaw-workspace --limit "$LIMIT" 2>/dev/null && exit 0
fi

# Fallback to ripgrep/grep
if command -v rg &> /dev/null; then
    echo "Using ripgrep..."
    rg --smart-case --max-count "$LIMIT" --line-number --with-filename \
       --heading --context 2 "$QUERY" "$MEMORY_DIR" 2>/dev/null | head -100
else
    echo "Using grep..."
    grep -rni --max-count="$LIMIT" "$QUERY" "$MEMORY_DIR" 2>/dev/null | head -100
fi
