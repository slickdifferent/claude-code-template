#!/usr/bin/env bash
# FILE: scripts/claude/hooks/precompact_snapshot.sh
set -euo pipefail
cd "$CLAUDE_PROJECT_DIR"

ts="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
snap_dir="docs/ai/.snapshots"
mkdir -p "$snap_dir"

cp -f docs/ai/40_SPRINT.md "${snap_dir}/40_SPRINT.${ts}.md" 2>/dev/null || true
cp -f docs/ai/30_DECISIONS.md "${snap_dir}/30_DECISIONS.${ts}.md" 2>/dev/null || true
cp -f docs/ai/50_COMMANDS.md "${snap_dir}/50_COMMANDS.${ts}.md" 2>/dev/null || true

echo "PreCompact snapshot saved to ${snap_dir}/ (Sprint/Decisions/Commands)."
echo "If sprint doc is stale, update it NOW before continuing."

