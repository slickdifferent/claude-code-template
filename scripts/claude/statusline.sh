#!/usr/bin/env bash
# FILE: scripts/claude/statusline.sh
set -euo pipefail

input="$(cat)"

# Defensive parsing: if jq isn't available, fail open with a minimal line.
if ! command -v jq >/dev/null 2>&1; then
  echo "[Claude] (jq missing) Context:?%"
  exit 0
fi

ctx_size="$(echo "$input" | jq -r '.context_window.context_window_size // 0')"
usage_obj="$(echo "$input" | jq -r '.context_window.current_usage // empty')"
model="$(echo "$input" | jq -r '.model.display_name // "model"')"
dir="$(echo "$input" | jq -r '.workspace.current_dir // "."')"

percent_used=0
if [ -n "$usage_obj" ] && [ "$ctx_size" -gt 0 ]; then
  current_tokens="$(echo "$input" | jq -r '.context_window.current_usage | ((.input_tokens // 0) + (.cache_creation_input_tokens // 0) + (.cache_read_input_tokens // 0))')"
  percent_used=$(( current_tokens * 100 / ctx_size ))
fi

# If 90%+ used, drop a marker file in the *repo root* for hooks to enforce.
# We use $CLAUDE_PROJECT_DIR if present; otherwise fall back to current dir.
repo="${CLAUDE_PROJECT_DIR:-$dir}"
if [ "$percent_used" -ge 90 ]; then
  echo "1" > "${repo}/.claude_context_low"
else
  rm -f "${repo}/.claude_context_low" >/dev/null 2>&1 || true
fi

echo "[$model] ${dir##*/}  Context:${percent_used}%"

