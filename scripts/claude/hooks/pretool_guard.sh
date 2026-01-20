#!/usr/bin/env bash
# FILE: scripts/claude/hooks/pretool_guard.sh
#
# Enforces:
# - No sudo
# - Context-low tool block
# - Boot gate: require /recalibrate at session start
# - scripts/dev contract enforcement (no ad hoc docker/pytest/npm/etc when scripts exist)
# - Local-only fetch policy for curl/wget (localhost/127.0.0.1/0.0.0.0)
# - Venv and sg docker policies inferred from docs/ai/50_COMMANDS.md
#
set -euo pipefail
cd "$CLAUDE_PROJECT_DIR"

if ! command -v jq >/dev/null 2>&1; then
  echo "DENIED: jq is required for Claude hooks. Install jq and retry." >&2
  exit 2
fi

payload="$(cat)"

tool="$(
  echo "$payload" | jq -r '
    .tool_name // .tool // .name // .event?.tool // .event?.name // ""' 2>/dev/null || echo ""
)"

cmd="$(
  echo "$payload" | jq -r '
    .tool_input.command // .input.command // .command // ""' 2>/dev/null || echo ""
)"

trim() {
  local s="$1"
  echo "$s" | sed -E 's/^[[:space:]]+//; s/[[:space:]]+$//'
}

is_allowed_local_url() {
  # Accept only:
  #   http(s)://localhost[:PORT]/...
  #   http(s)://127.0.0.1[:PORT]/...
  #   http(s)://0.0.0.0[:PORT]/...
  #   localhost:PORT/...
  #   127.0.0.1:PORT/...
  #   0.0.0.0:PORT/...
  local u="$1"
  local hostport=""

  if echo "$u" | grep -Eq '^https?://'; then
    hostport="$(echo "$u" | sed -E 's#^https?://##' | sed -E 's#/.*$##')"
  else
    hostport="$(echo "$u" | sed -E 's#/.*$##')"
  fi

  # Strip any surrounding quotes
  hostport="$(echo "$hostport" | sed -E 's/^["\x27]+//; s/["\x27]+$//')"

  # Block credentials in URL (e.g., user:pass@host)
  if echo "$hostport" | grep -q '@'; then
    return 1
  fi

  # Allow localhost/127.0.0.1/0.0.0.0 with optional port (port strongly preferred)
  if echo "$hostport" | grep -Eq '^(localhost|127\.0\.0\.1|0\.0\.0\.0)(:[0-9]{1,5})?$'; then
    return 0
  fi

  return 1
}

enforce_local_fetch_policy() {
  local c="$1"
  local t
  t="$(trim "$c")"

  if echo "$t" | grep -Eq '^(curl|wget)([[:space:]]|$)'; then
    # Disallow common "escape hatches" that can route traffic externally even with a local-looking URL.
    if echo "$t" | grep -Eq '(^|[[:space:]])(--proxy|-x|--connect-to|--resolve|--unix-socket|-K|--config)([[:space:]]|$)'; then
      echo "DENIED: curl/wget proxy/resolve/config/unix-socket options are not allowed." >&2
      exit 2
    fi

    # Disallow non-http(s) schemes.
    if echo "$t" | grep -Eq '(^|[[:space:]])(file|ftp|ftps|sftp|scp|gopher|ws|wss)://'; then
      echo "DENIED: curl/wget are allowed only for http(s) to local dev endpoints." >&2
      exit 2
    fi

    # Extract URLs/host:port tokens we can reason about.
    # This is intentionally conservative: if we can't confidently determine a local URL, we deny.
    local urls
    urls="$(echo "$t" | grep -Eo '(https?://[^[:space:]]+|localhost:[0-9]{1,5}(/[^[:space:]]*)?|127\.0\.0\.1:[0-9]{1,5}(/[^[:space:]]*)?|0\.0\.0\.0:[0-9]{1,5}(/[^[:space:]]*)?)' || true)"

    if [ -z "${urls:-}" ]; then
      echo "DENIED: curl/wget are allowed only to local dev endpoints (localhost/127.0.0.1/0.0.0.0)." >&2
      echo "Use an explicit URL like: http://localhost:3000/health" >&2
      exit 2
    fi

    while IFS= read -r u; do
      [ -z "$u" ] && continue
      if ! is_allowed_local_url "$u"; then
        echo "DENIED: External fetch requires user approval. Only local endpoints are allowed by default." >&2
        echo "Allowed hosts: localhost, 127.0.0.1, 0.0.0.0 (with optional port)." >&2
        echo "Found: $u" >&2
        exit 2
      fi
    done <<< "$urls"

    # If the command contains any http(s) URL not in the extracted list (e.g., weird quoting), deny.
    # This errs on safety rather than letting an external URL slip through.
    if echo "$t" | grep -Eq 'https?://'; then
      local nonlocal
      nonlocal="$(echo "$t" | grep -Eo 'https?://[^[:space:]]+' | while read -r raw; do
        if ! is_allowed_local_url "$raw"; then
          echo "$raw"
        fi
      done)"
      if [ -n "${nonlocal:-}" ]; then
        echo "DENIED: External fetch requires user approval. Only local endpoints are allowed by default." >&2
        echo "$nonlocal" | head -n 1 >&2
        exit 2
      fi
    fi
  fi
}

# 1) Block sudo outright
if echo "$cmd" | grep -Eq '(^|[[:space:]])sudo([[:space:]]|$)'; then
  echo "DENIED: sudo is not allowed." >&2
  exit 2
fi

# 2) Context-low behavior: hard block tools once marker exists
if [ -f ".claude_context_low" ]; then
  echo "DENIED: Context is low. Update docs/ai/40_SPRINT.md + docs/ai/30_DECISIONS.md, then compact." >&2
  exit 2
fi

# 3) Boot gate: until .claude/.boot_ok exists, restrict tools to docs updates only.
boot_ok=".claude/.boot_ok"
if [ ! -f "$boot_ok" ]; then
  case "$tool" in
    Read|Grep|Glob)
      exit 0
      ;;
  esac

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

      if [ -z "${targets:-}" ]; then
        echo "DENIED (BOOT GATE): Run /recalibrate first." >&2
        exit 2
      fi

      while IFS= read -r t; do
        [ -z "$t" ] && continue
        if ! echo "$t" | grep -Eq '^(docs/ai/|docs/research/|\.claude/\.boot_ok$)'; then
          echo "DENIED (BOOT GATE): Only docs/ai/* and docs/research/* may be edited before /recalibrate completes." >&2
          exit 2
        fi
      done <<< "$targets"

      exit 0
      ;;
    Bash)
      echo "DENIED (BOOT GATE): No shell commands before /recalibrate completes." >&2
      exit 2
      ;;
    *)
      echo "DENIED (BOOT GATE): Run /recalibrate first." >&2
      exit 2
      ;;
  esac
fi

# Apply local-only fetch policy for curl/wget once Bash is enabled.
if [ "$tool" = "Bash" ] && [ -n "${cmd:-}" ]; then
  enforce_local_fetch_policy "$cmd"
fi

# 4) scripts/dev contract enforcement once scripts exist
scripts_exist="0"
if [ -d "scripts/dev" ]; then
  if [ -f "scripts/dev/test.sh" ] || [ -f "scripts/dev/verify.sh" ] || [ -f "scripts/dev/start.sh" ]; then
    scripts_exist="1"
  fi
fi

if [ "$scripts_exist" = "1" ] && [ "$tool" = "Bash" ]; then
  # Allow calling the canonical scripts
  if echo "$cmd" | grep -Eq '(^|[[:space:]])\./scripts/dev/(start|stop|status|test|build|verify)\.sh([[:space:]]|$)'; then
    :
  else
    # Deny common ad hoc commands that cause drift/token waste
    if echo "$cmd" | grep -Eq '(^|[[:space:]])(docker|docker-compose|pytest|python|python3|pip|pip3|npm|pnpm|yarn|uvicorn|node)([[:space:]]|$)'; then
      echo "DENIED: Use scripts/dev/* as the canonical interface (e.g., ./scripts/dev/test.sh --full)." >&2
      exit 2
    fi
  fi
fi

# 5) Enforce venv and sg docker policies based on docs/ai/50_COMMANDS.md content
commands_file="docs/ai/50_COMMANDS.md"
commands_text=""
if [ -f "$commands_file" ]; then
  commands_text="$(cat "$commands_file")"
fi

uses_venv="0"
if echo "$commands_text" | grep -Eq 'source[[:space:]]+\.venv/bin/activate|source[[:space:]]+venv/bin/activate|\.venv/bin/activate|venv/bin/activate'; then
  uses_venv="1"
fi

if [ "$uses_venv" = "1" ] && echo "$cmd" | grep -Eq '(^|[[:space:]])(python|python3|pip|pip3|pytest)([[:space:]]|$)'; then
  if [ -z "${VIRTUAL_ENV:-}" ]; then
    echo "DENIED: Python commands require venv activation (use scripts/dev/* or follow docs/ai/50_COMMANDS.md)." >&2
    exit 2
  fi
fi

requires_sg_docker="0"
if echo "$commands_text" | grep -Eq 'sg[[:space:]]+docker[[:space:]]+-c'; then
  requires_sg_docker="1"
fi

if [ "$requires_sg_docker" = "1" ] && echo "$cmd" | grep -Eq '(^|[[:space:]])docker([[:space:]]|$)'; then
  echo "DENIED: This project requires docker via sg docker -c (see docs/ai/50_COMMANDS.md or use scripts/dev/*)." >&2
  exit 2
fi

exit 0

