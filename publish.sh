#!/bin/bash
# Auto-publish script for Memory Manager
# Run this after setting up GitHub repo

set -e

REPO_NAME="memory-manager"
VERSION="1.0.0"

echo "🚀 Publishing Memory Manager v${VERSION}"
echo ""

# Check prerequisites
if ! command -v git &> /dev/null; then
    echo "❌ git not installed"
    exit 1
fi

# Check if remote exists
if ! git remote get-url origin &> /dev/null; then
    echo "❌ No git remote configured"
    echo "Run: git remote add origin https://github.com/YOUR_USERNAME/${REPO_NAME}.git"
    exit 1
fi

echo "📦 Creating release package..."
./package.sh

echo ""
echo "🏷️ Creating git tag..."
git tag -a "v${VERSION}" -m "Release v${VERSION}"

echo ""
echo "📤 Pushing to GitHub..."
git push origin main
git push origin "v${VERSION}"

echo ""
echo "✅ Code pushed!"
echo ""
echo "Next steps:"
echo "1. Go to GitHub → Releases → Create new release"
echo "2. Choose tag: v${VERSION}"
echo "3. Upload: dist/memory-manager-${VERSION}.skill.tar.gz"
echo "4. Publish!"
echo ""
echo "🎉 Done!"
