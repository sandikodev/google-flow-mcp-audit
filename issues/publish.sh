#!/usr/bin/env bash
set -euo pipefail

# Helper script to publish reviewed issue drafts using gh CLI.
# Usage:
#   ./publish.sh --dry-run
#   ./publish.sh            # interactive or all drafts in issues/*.md

DRY_RUN=false
if [[ "${1:-}" == "--dry-run" ]]; then
  DRY_RUN=true
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for f in "$SCRIPT_DIR"/[0-9][0-9]_*.md; do
  target=$(sed -n 's/^<!-- TARGET: \(.*\) -->$/\1/p' "$f" | head -n1)
  title=$(sed -n 's/^<!-- TITLE: \(.*\) -->$/\1/p' "$f" | head -n1)
  if [[ -z "$target" || -z "$title" ]]; then
    echo "Skipping $f (missing TARGET/TITLE header)" >&2
    continue
  fi
  body=$(awk 'NR > 2' "$f" | sed '/./,$!d')
  if $DRY_RUN; then
    echo "[DRY-RUN] gh issue create --repo $target --title \"$title\" ($(echo "$body" | wc -l) lines)"
  else
    echo "Publishing issue to $target ..."
    gh issue create --repo "$target" --title "$title" --body "$body"
  fi
done
