#!/usr/bin/env bash
# FILE: scripts/claude/hooks/sessionstart_require_profile.sh
set -euo pipefail
cd "$CLAUDE_PROJECT_DIR"

project_file="docs/ai/10_PROJECT.md"

if [ ! -f "$project_file" ]; then
  echo "PROFILE GATE: Missing $project_file"
  echo "Create it from the template and set: Profile: WEB_APP | CUSTOM_TOOL | NETSUITE_SUITESCRIPT_2_1"
  exit 0
fi

profile_line="$(grep -E '^[[:space:]]*Profile:[[:space:]]*' "$project_file" || true)"
profile="$(echo "$profile_line" | sed -E 's/^[[:space:]]*Profile:[[:space:]]*//g' | tr -d '\r' | tr -d ' ')"

if [ -z "$profile" ] || [ "$profile" = "UNSET" ]; then
  echo "PROFILE GATE: Profile is UNSET in $project_file"
  echo "You MUST set one of:"
  echo "- WEB_APP"
  echo "- CUSTOM_TOOL"
  echo "- NETSUITE_SUITESCRIPT_2_1"
  echo ""
  echo "Until then, Claude Code will refuse writes/edits and shell commands."
else
  echo "PROFILE GATE: Active profile = $profile"
fi

