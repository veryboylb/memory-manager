# 🧠 Memory Manager for OpenClaw

> Never lose conversation context again

## Quick Start

```bash
# Search your memory
./scripts/memory-search.sh "previous work"

# Semantic search (requires QMD)
./scripts/memory-vsearch.sh "OpenClaw issues"

# Summarize today's sessions
./scripts/memory-summarize.sh --today

# Archive old files
./scripts/memory-cleanup.sh --archive
```

## Features

| Feature | Command | Description |
|---------|---------|-------------|
| 🔍 Full-text Search | `memory-search.sh` | Search across all memory files |
| 🧠 Semantic Search | `memory-vsearch.sh` | Vector similarity with QMD |
| 📝 Summarize | `memory-summarize.sh` | Generate session summaries |
| 🧹 Auto-Cleanup | `memory-cleanup.sh` | Archive old conversations |

## Installation

```bash
cp -r memory-manager ~/.openclaw/workspace/skills/
chmod +x ~/.openclaw/workspace/skills/memory-manager/scripts/*.sh
```

## Documentation

- [SKILL.md](SKILL.md) - Skill reference for OpenClaw
- [PUBLISH.md](PUBLISH.md) - Publishing guide
- [MARKETING.md](MARKETING.md) - Marketing templates
- [CHANGELOG.md](CHANGELOG.md) - Release notes

## Sponsor

If this skill helps you:

- ⭐ Star on GitHub
- 💖 [GitHub Sponsors](https://github.com/sponsors/yourusername)

## License

MIT - see [LICENSE](LICENSE)
