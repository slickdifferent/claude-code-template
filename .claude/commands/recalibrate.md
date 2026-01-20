<!-- FILE: .claude/commands/recalibrate.md -->
---
description: Mandatory session start reset. Rehydrate minimal state, sync docs, then unblock tools.
argument-hint: (optional) [focus] e.g. "plan feature X", "debug failing tests", "review architecture drift"
---
YOU ARE the Orchestrator. This command is mandatory at session start.

GOAL:
- Rehydrate from the Memory Bank with minimal token burn.
- Update canonical docs BEFORE implementation continues.
- When done, write `.claude/.boot_ok` to unblock normal work.

HARD RULES:
- DO NOT implement code during recalibration.
- DO NOT run heavy commands unless diagnosing a blocker.
- DO NOT create planning docs outside docs/ai/*.

STEPS (DO NOT SKIP):
1) Read the minimal set:
   - @docs/ai/00_INDEX.md
   - @docs/ai/10_PROJECT.md
   - @docs/ai/40_SPRINT.md
   - @docs/ai/50_COMMANDS.md
   - @docs/ai/30_DECISIONS.md (only if it contains entries or if you anticipate changing approach)
2) If Profile in @docs/ai/10_PROJECT.md is UNSET, set it now.
3) If @docs/ai/40_SPRINT.md is stale/unclear, update it now (WIP, blockers, next 3 actions).
4) If $ARGUMENTS is provided, treat it as the priority lens (but don’t expand scope).
5) Delegate only if needed:
   - Architect: only for MAJOR decision options/tradeoffs.
   - Researcher: only when version-specific facts are required.
   - Tester: only when diagnosing a failing verification step.
6) If new pitfalls or major decisions were discovered:
   - Update @docs/ai/62_PITFALLS.md (brief)
   - Update @docs/ai/30_DECISIONS.md (brief)
7) Write `.claude/.boot_ok` and STOP.

OUTPUT FORMAT:
A) Recalibration summary (<= 10 bullets)
B) Next actions (top 3)
C) Required user inputs (only if blocking)

