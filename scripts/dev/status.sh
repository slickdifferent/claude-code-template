#!/usr/bin/env bash
# FILE: scripts/dev/status.sh
set -euo pipefail
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

mkdir -p ".claude/artifacts/run"
ts="$(date -u +"%Y-%m-%dT%H-%M-%SZ")"
log=".claude/artifacts/run/status.${ts}.log"

echo "Status..." | tee -a "$log"
echo "NOTE: Template. Customize for this project." | tee -a "$log"

# Customize examples:
# - docker compose ps
# - curl health endpoints
# - ss -lntp to show ports
# - print URLs/ports

echo "OK: status.sh completed (template)" | tee -a "$log"
echo "Log: $log"

