# Memory Manager for OpenClaw

🧠 Intelligent memory and context management for OpenClaw sessions.

## Features

- 🔍 **Smart Search**: Full-text and semantic search across memory files
- 📅 **Auto-Organize**: Sort and archive memory by date/topic
- 📝 **Summarize**: Generate session summaries automatically
- 🔄 **Continuity**: Restore context across session restarts
- ⚡ **QMD Integration**: Vector similarity search when available

## Installation

```bash
# Copy to OpenClaw workspace skills directory
cp -r memory-manager ~/.openclaw/workspace/skills/

# Make scripts executable
chmod +x ~/.openclaw/workspace/skills/memory-manager/scripts/*.sh
```

## Usage

### Search Memory
```bash
./scripts/memory-search.sh "previous configuration"
./scripts/memory-vsearch.sh "OpenClaw setup"  # semantic search
```

### Organize
```bash
./scripts/memory-cleanup.sh --dry-run    # preview
./scripts/memory-cleanup.sh --archive    # archive old files
```

### Summarize
```bash
./scripts/memory-summarize.sh --today
```

## Sponsor

⭐ If this skill helps you, please star the repository!

💖 Support development via [GitHub Sponsors](https://github.com/sponsors/yourusername)

## License

MIT - see [LICENSE](LICENSE)
