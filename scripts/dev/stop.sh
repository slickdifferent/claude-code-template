#!/usr/bin/env bash
# FILE: scripts/dev/stop.sh
set -euo pipefail
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

force="0"
if [ "${1:-}" = "--force" ]; then
  force="1"
fi

mkdir -p ".claude/artifacts/run"
ts="$(date -u +"%Y-%m-%dT%H-%M-%SZ")"
log=".claude/artifacts/run/stop.${ts}.log"

echo "Stopping..." | tee -a "$log"
echo "NOTE: Template. Customize for this project." | tee -a "$log"

# Customize examples:
# - docker compose down
# - kill stale processes by pidfiles / lsof / pkill patterns
# - ensure ports are freed

if [ "$force" = "1" ]; then
  echo "Force stop enabled (template)" | tee -a "$log"
fi

echo "OK: stop.sh completed (template)" | tee -a "$log"
echo "Log: $log"

