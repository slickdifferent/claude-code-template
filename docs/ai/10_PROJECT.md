<!-- FILE: docs/ai/10_PROJECT.md -->
# Project Overview

## Profile (REQUIRED — MUST SET BEFORE ANY WORK)
Profile: UNSET

Allowed values:
- WEB_APP
- CUSTOM_TOOL
- NETSUITE_SUITESCRIPT_2_1

## Purpose (1–3 sentences)
- <what this project does>

## Constraints (NON-NEGOTIABLE)
- <e.g., must run in Docker, must support SQLite, must deploy via SDF, etc.>

## Definition of Done (GLOBAL)
- Tests pass (unit + integration as required)
- Lint/format checks pass (if applicable)
- docs/ai/40_SPRINT.md updated with next actions
- Any new decisions recorded in docs/ai/30_DECISIONS.md

## Stack Selector Protocol (MANDATORY)
When selecting or changing stack components:
1) Produce 2–3 viable options
2) Score each on: correctness, maintainability, testability, operational risk, time cost
3) Choose ONE, record in docs/ai/30_DECISIONS.md
4) ONLY THEN implement

