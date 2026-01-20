#!/usr/bin/env bash
# FILE: scripts/claude/hooks/sessionstart_inject.sh
set -euo pipefail
cd "$CLAUDE_PROJECT_DIR"

echo ""
echo "=== Project Boot ==="
echo "1) Ensure Profile is set in docs/ai/10_PROJECT.md (WEB_APP | CUSTOM_TOOL | NETSUITE_SUITESCRIPT_2_1)."
echo "2) Run: /recalibrate   (mandatory at session start)"
echo ""
echo "Minimal rehydrate set: docs/ai/00_INDEX.md, 10_PROJECT.md, 40_SPRINT.md, 50_COMMANDS.md."
echo "Canonical state lives in docs/ai/*."
echo "Once scripts/dev/* exist, use only scripts/dev/* for run/test/build."
echo "===================="
echo ""

