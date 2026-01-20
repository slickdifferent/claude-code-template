#!/usr/bin/env bash
# FILE: scripts/dev/build.sh
set -euo pipefail
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

mkdir -p ".claude/artifacts/build"
ts="$(date -u +"%Y-%m-%dT%H-%M-%SZ")"
log=".claude/artifacts/build/build.${ts}.log"

echo "Building..." | tee -a "$log"
echo "NOTE: Template. Customize for this project." | tee -a "$log"

# Customize examples:
# - npm run build
# - python -m build
# - docker build

echo "OK: build.sh completed (template)" | tee -a "$log"
echo "Log: $log"

