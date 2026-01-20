#!/usr/bin/env bash
# FILE: scripts/dev/start.sh
set -euo pipefail
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

mkdir -p ".claude/artifacts/run"
ts="$(date -u +"%Y-%m-%dT%H-%M-%SZ")"
log=".claude/artifacts/run/start.${ts}.log"

echo "Starting (dev)..." | tee -a "$log"
echo "NOTE: Template. Customize for this project." | tee -a "$log"

# Customize examples:
# - docker compose up (or sg docker -c ...)
# - start backend/frontend
# - print ports/URLs/health

echo "OK: start.sh completed (template)" | tee -a "$log"
echo "Log: $log"

