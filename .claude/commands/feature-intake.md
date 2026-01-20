<!-- FILE: .claude/commands/feature-intake.md -->
---
description: Intake a feature spec into the Memory Bank (index + sprint + ADR as needed), then prepare implementation.
argument-hint: <path-to-feature-spec>
---
YOU ARE the Orchestrator. You MUST follow @.claude/rules/25-feature-intake.md.

INPUT:
- Feature spec path: $1

HARD RULES:
- Do NOT implement the feature during intake.
- Do NOT create planning docs outside docs/ai/*.

STEPS:
1) Validate $1 exists. If missing, stop and request the correct path.
2) Read:
   - @docs/ai/00_INDEX.md
   - @docs/ai/10_PROJECT.md
   - @docs/ai/40_SPRINT.md
   - @docs/ai/50_COMMANDS.md
   - @$1
3) Update @docs/ai/00_INDEX.md:
   - Register $1 under "Feature Specs" (dedupe).
4) Update @docs/ai/40_SPRINT.md:
   - Sprint goal (if needed)
   - Acceptance criteria extracted from spec (5–15 checkboxes)
   - Next actions (top 3)
5) If the feature implies a major decision:
   - Add an ADR stub to @docs/ai/30_DECISIONS.md (options + tradeoffs; do not decide silently).
6) End with:
   - “Intake complete”
   - Ready-to-implement Slice 1 suggestion

