#!/usr/bin/env bash
# FILE: scripts/claude/hooks/sessionstart_require_recalibrate.sh
set -euo pipefail
cd "$CLAUDE_PROJECT_DIR"

mkdir -p ".claude"
rm -f ".claude/.boot_ok" >/dev/null 2>&1 || true

echo "BOOT GATE: You MUST run /recalibrate at the start of this session."
echo "Until /recalibrate completes, tools are restricted to docs/ai/* and docs/research/* maintenance."

