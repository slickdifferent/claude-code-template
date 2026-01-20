#!/usr/bin/env bash
# FILE: scripts/claude/hooks/stop_sync.sh
set -euo pipefail
cd "$CLAUDE_PROJECT_DIR"

dirty="$(git status --porcelain 2>/dev/null || true)"
if [ -n "$dirty" ]; then
  echo "REMINDER: Working tree has uncommitted changes. Consider running tests + committing a checkpoint." >&2
fi

echo "CHECK: Is docs/ai/40_SPRINT.md updated with current WIP + Next actions?"

