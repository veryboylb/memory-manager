#!/bin/bash
# Package the skill for distribution

SKILL_NAME="memory-manager"
VERSION="1.0.0"
OUTPUT_DIR="./dist"

mkdir -p "$OUTPUT_DIR"

# Create .skill package (zip format)
zip -r "$OUTPUT_DIR/${SKILL_NAME}-${VERSION}.skill" \
    SKILL.md \
    LICENSE \
    README.md \
    scripts/ \
    references/ \
    -x "*.git*"

echo "✅ Packaged: $OUTPUT_DIR/${SKILL_NAME}-${VERSION}.skill"
