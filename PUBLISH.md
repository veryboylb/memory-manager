# Publish Guide

## 1. Create GitHub Repository

Visit: https://github.com/new

Repository name: `memory-manager`
Description: `🧠 Intelligent memory management skill for OpenClaw`
Visibility: Public
✅ Add README (we'll replace it)

## 2. Push Code

```bash
cd /home/veryboy/.openclaw/workspace/skills/memory-manager

# Add remote (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/memory-manager.git
git branch -M main
git push -u origin main
```

## 3. Enable GitHub Sponsors

Visit: https://github.com/sponsors

1. Complete profile setup
2. Add payout method (PayPal/Bank)
3. Choose sponsorship tiers (suggested: $5, $10, $25)

Update `.github/FUNDING.yml` with your username.

## 4. Create Release

```bash
# Tag version
git tag -a v1.0.0 -m "Release v1.0.0"
git push origin v1.0.0
```

Then on GitHub: Create release from tag, attach `.skill` file.

## 5. Promote

### OpenClaw Community
- Discord: https://discord.com/invite/clawd
- Post in #skills-showcase

### Reddit
- r/OpenClaw
- r/selfhosted
- r/productivity

### Template Post

```
🧠 Memory Manager - Smart context for OpenClaw

Tired of losing conversation context between sessions?

Features:
✅ Search across all memory files
✅ Semantic search with QMD
✅ Auto-archive old conversations
✅ Session summaries

Free & open source: [link]
Support development: [GitHub Sponsors]
```

## 6. Future Updates

Monitor issues and PRs. Version bump:
```bash
# Update version
vim SKILL.md  # Update version note
git add .
git commit -m "v1.1.0: [changes]"
git tag v1.1.0
git push origin main --tags
```
