#!/usr/bin/env bash
# FILE: scripts/claude/hooks/pretool_require_profile.sh
set -euo pipefail
cd "$CLAUDE_PROJECT_DIR"

if ! command -v jq >/dev/null 2>&1; then
  echo "DENIED (PROFILE GATE): jq is required for Claude hooks. Install jq and retry." >&2
  exit 2
fi

payload="$(cat)"

tool="$(
  echo "$payload" | jq -r '
    .tool_name // .tool // .name // .event?.tool // .event?.name // ""' 2>/dev/null || echo ""
)"

# Allow read-only tooling even before profile is set.
case "$tool" in
  Read|Grep|Glob)
    exit 0
    ;;
esac

project_file="docs/ai/10_PROJECT.md"

# FIX: Allow setting the Profile by editing docs/ai/10_PROJECT.md even when profile is invalid/unset.
case "$tool" in
  Write|Edit|MultiEdit)
    targets="$(
      echo "$payload" | jq -r '
        [
          .tool_input.path,
          .tool_input.file_path,
          .input.path,
          .path,
          (.tool_input.edits[]?.path),
          (.tool_input.edits[]?.file_path),
          (.input.edits[]?.path),
          (.input.edits[]?.file_path)
        ]
        | map(select(. != null and . != ""))
        | .[]
      ' 2>/dev/null || true
    )"

    if [ -n "${targets:-}" ]; then
      all_ok="1"
      while IFS= read -r t; do
        [ -z "$t" ] && continue
        if [ "$t" != "$project_file" ]; then
          all_ok="0"
          break
        fi
      done <<< "$targets"

      if [ "$all_ok" = "1" ]; then
        exit 0
      fi
    fi
    ;;
esac

if [ ! -f "$project_file" ]; then
  echo "DENIED (PROFILE GATE): Missing $project_file" >&2
  echo "Create it and set: Profile: WEB_APP | CUSTOM_TOOL | NETSUITE_SUITESCRIPT_2_1" >&2
  exit 2
fi

profile_line="$(grep -E '^[[:space:]]*Profile:[[:space:]]*' "$project_file" || true)"
profile="$(echo "$profile_line" | sed -E 's/^[[:space:]]*Profile:[[:space:]]*//g' | tr -d '\r' | tr -d ' ')"

case "$profile" in
  WEB_APP|CUSTOM_TOOL|NETSUITE_SUITESCRIPT_2_1)
    exit 0
    ;;
  *)
    echo "DENIED (PROFILE GATE): Profile is not set to a valid value in $project_file" >&2
    echo "Set one of: WEB_APP | CUSTOM_TOOL | NETSUITE_SUITESCRIPT_2_1" >&2
    echo "Current: ${profile:-<empty>}" >&2
    exit 2
    ;;
esac

