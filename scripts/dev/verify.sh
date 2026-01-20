#!/usr/bin/env bash
# FILE: scripts/dev/verify.sh
set -euo pipefail
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

mkdir -p ".claude/artifacts/test"
ts="$(date -u +"%Y-%m-%dT%H-%M-%SZ")"
log=".claude/artifacts/test/verify.${ts}.log"

echo "Verifying (lint/typecheck/tests)..." | tee -a "$log"
echo "NOTE: Template. Customize for this project." | tee -a "$log"

# Recommended: verify is stricter than test --quick.
# Customize examples:
# - npm run lint
# - npm run typecheck
# - ./scripts/dev/test.sh --full

echo "OK: verify.sh completed (template)" | tee -a "$log"
echo "Log: $log"

