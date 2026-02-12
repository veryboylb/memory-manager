#!/bin/bash
# Memory Summarize - Generate summary of session
# Usage: memory-summarize.sh [--today] [--file <path>]

MEMORY_DIR="${MEMORY_DIR:-/home/veryboy/.openclaw/workspace/memory}"
MODE="today"
TARGET_FILE=""

while [[ $# -gt 0 ]]; do
    case $1 in
        --today)
            MODE="today"
            shift
            ;;
        --file)
            MODE="file"
            TARGET_FILE="$2"
            shift 2
            ;;
        *)
            shift
            ;;
    esac
done

if [ "$MODE" == "today" ]; then
    DATE=$(date +%Y-%m-%d)
    echo "📅 Summarizing sessions from: $DATE"
    
    # Find today's memory files
    FILES=$(find "$MEMORY_DIR" -name "${DATE}*.md" -type f 2>/dev/null)
    
    if [ -z "$FILES" ]; then
        echo "No memory files found for today."
        exit 0
    fi
    
    echo ""
    echo "## Session Summary for $DATE"
    echo ""
    
    for file in $FILES; do
        echo "### $(basename $file)"
        echo ""
        # Extract summary/decisions section
        grep -A 20 "## Summary\|## 总结\|## Decisions\|## Key Decisions" "$file" 2>/dev/null | head -30
        echo ""
    done
    
elif [ "$MODE" == "file" ] && [ -n "$TARGET_FILE" ]; then
    echo "📝 Summarizing: $TARGET_FILE"
    # Count sections, decisions, etc.
    echo ""
    echo "## File Statistics"
    echo "- Lines: $(wc -l < "$TARGET_FILE")"
    echo "- Words: $(wc -w < "$TARGET_FILE")"
    echo "- Headers: $(grep -c "^#" "$TARGET_FILE")"
fi
