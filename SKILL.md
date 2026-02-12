---
name: memory-manager
description: Smart context and memory management for OpenClaw sessions. Automatically organizes, searches, and retrieves conversation history, decisions, and important context across sessions. Use when: (1) User asks about previous work or decisions, (2) Need to recall past conversation context, (3) Organizing scattered memory files, (4) Finding specific information from earlier sessions, (5) Maintaining continuity across session restarts.
---

# Memory Manager

Intelligent memory and context management for OpenClaw.

## Features

- **Auto-organize**: Sort memory files by date, topic, importance
- **Smart search**: Find relevant context using QMD integration
- **Continuity**: Restore session context after restart
- **Summarize**: Generate summaries of long conversations
- **Archive**: Clean up old memory files automatically

## Quick Start

### Search Memory
```bash
# Search by keyword
./scripts/memory-search.sh "heartbeat configuration"

# Search by date range
./scripts/memory-search.sh --date 2026-02-12

# Vector semantic search
./scripts/memory-vsearch.sh "OpenClaw configuration issues"
```

### Organize Memory Files
```bash
# Auto-archive old files (>30 days)
./scripts/memory-cleanup.sh --archive

# Reorganize by topic
./scripts/memory-organize.sh --by-topic
```

### Generate Session Summary
```bash
# Create summary of current session
./scripts/memory-summarize.sh --today

# Restore last session context
./scripts/memory-restore.sh --last
```

## Integration with QMD

This skill integrates with QMD (if available) for powerful semantic search:
- Falls back to grep/ripgrep if QMD unavailable
- Automatically indexes memory files
- Supports vector similarity search

## Scripts Reference

| Script | Purpose |
|--------|---------|
| `memory-search.sh` | Full-text search across memory |
| `memory-vsearch.sh` | Vector semantic search (requires QMD) |
| `memory-organize.sh` | Reorganize memory files |
| `memory-cleanup.sh` | Archive/delete old files |
| `memory-summarize.sh` | Generate session summaries |
| `memory-restore.sh` | Restore previous session context |

## Configuration

Edit `references/config.json` to customize:
- Archive threshold (default: 30 days)
- Search result limit (default: 10)
- Auto-summarize on exit (default: true)

## Sponsor

Like this skill? Support development:
- GitHub Sponsors: github.com/sponsors/[username]
- Buy me a coffee: buymeacoffee.com/[username]
