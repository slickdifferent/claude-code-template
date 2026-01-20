#!/usr/bin/env bash
# FILE: scripts/dev/test.sh
set -euo pipefail
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

mode="${1:---quick}"

mkdir -p ".claude/artifacts/test"
ts="$(date -u +"%Y-%m-%dT%H-%M-%SZ")"
log=".claude/artifacts/test/test.${ts}.log"

echo "Running tests ($mode)..." | tee -a "$log"
echo "NOTE: Template. Customize for this project." | tee -a "$log"

# Conventions:
# --quick : fast unit tests
# --full  : unit + integration + e2e as applicable
# --watch : watch mode (if applicable)

# Customize examples:
# Python:
#   source .venv/bin/activate
#   pytest -q
# Node:
#   npm test
# Monorepo:
#   npm -w apps/api test

echo "OK: test.sh completed (template)" | tee -a "$log"
echo "Log: $log"

