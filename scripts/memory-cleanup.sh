#!/bin/bash
# Memory Cleanup - Archive old memory files
# Usage: memory-cleanup.sh [--dry-run] [--archive] [--days N]

MEMORY_DIR="${MEMORY_DIR:-/home/veryboy/.openclaw/workspace/memory}"
ARCHIVE_DIR="$MEMORY_DIR/archive"
DRY_RUN=false
DO_ARCHIVE=false
DAYS=30

while [[ $# -gt 0 ]]; do
    case $1 in
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        --archive)
            DO_ARCHIVE=true
            shift
            ;;
        --days)
            DAYS="$2"
            shift 2
            ;;
        *)
            shift
            ;;
    esac
done

echo "🧹 Memory Cleanup"
echo "📁 Directory: $MEMORY_DIR"
echo "📦 Archive: $ARCHIVE_DIR"
echo "⏰ Threshold: ${DAYS} days"
echo ""

# Find old files
OLD_FILES=$(find "$MEMORY_DIR" -name "*.md" -type f -mtime +$DAYS 2>/dev/null | grep -v "/archive/")

if [ -z "$OLD_FILES" ]; then
    echo "✅ No files older than $DAYS days found."
    exit 0
fi

echo "Found $(echo "$OLD_FILES" | wc -l) files to archive:"
echo "$OLD_FILES" | while read file; do
    echo "  - $(basename $file)"
done

if [ "$DRY_RUN" = true ]; then
    echo ""
    echo "(Dry run - no changes made)"
    exit 0
fi

if [ "$DO_ARCHIVE" = true ]; then
    mkdir -p "$ARCHIVE_DIR"
    echo "$OLD_FILES" | while read file; do
        mv "$file" "$ARCHIVE_DIR/"
        echo "📦 Archived: $(basename $file)"
    done
    echo ""
    echo "✅ Cleanup complete!"
else
    echo ""
    echo "Add --archive to move files to $ARCHIVE_DIR"
fi
