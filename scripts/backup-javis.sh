#!/usr/bin/env bash
set -euo pipefail

cd ~/.openclaw/workspace

git add ./*.md scripts/backup-javis.sh 2>/dev/null || true

if compgen -G "memory/*.md" > /dev/null; then
  git add memory/*.md
fi

if git diff --cached --quiet; then
  echo "No Javis changes to back up."
else
  git commit -m "Update Javis revival files"
  git push
fi
