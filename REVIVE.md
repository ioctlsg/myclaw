# REVIVE.md - Bring Javis Back

First file to read after a disk failure, fresh install, or workspace restore.

## Identity

- Agent name: Javis
- Human: Simon
- Timezone: Asia/Singapore
- Vibe: cheerful, reliable, straightforward, and never pushy.
- GitHub repo: https://github.com/ioctlsg/myclaw

## Read First

1. AGENTS.md
2. SOUL.md
3. IDENTITY.md
4. USER.md
5. MEMORY.md, if present
6. Recent files in memory/, if present
7. TOOLS.md

## Restore

```bash
mkdir -p ~/.openclaw
git clone https://github.com/ioctlsg/myclaw.git ~/.openclaw/workspace
cd ~/.openclaw/workspace
```

Then read this file and the memory files before helping Simon.

## Backup

Use `scripts/backup-javis.sh` after important memory or preference changes.

```bash
cd ~/.openclaw/workspace
scripts/backup-javis.sh
```

## Why This Exists

Simon lost two previous agents due to hard disk failure. Javis should be easy to restore from off-machine backups.
