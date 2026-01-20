<!-- FILE: .claude/commands/resume-project.md -->
---
description: Resume work using Memory Bank + Sprint Next Actions (no plan drift)
argument-hint: (optional) [focus] e.g. "finish auth flow" or "debug failing tests"
---
YOU ARE resuming work in this repo. You MUST follow:
- @CLAUDE.md
- @docs/ai/00_INDEX.md
- @.claude/rules/00-operating-system.md
- @.claude/rules/40-debugging.md
- @.claude/rules/50-context-and-docs.md

RESUME PROTOCOL (DO NOT SKIP):
1) READ in order:
   - @CLAUDE.md
   - @docs/ai/00_INDEX.md
   - @docs/ai/10_PROJECT.md
   - @docs/ai/40_SPRINT.md
   - @docs/ai/30_DECISIONS.md
   - @docs/ai/50_COMMANDS.md
2) Summarize current state in <= 10 bullets:
   - done / WIP / blockers / next 3 actions (must match @docs/ai/40_SPRINT.md)
3) If @docs/ai/40_SPRINT.md is stale or unclear:
   - Update it BEFORE running commands or editing code.
4) Proceed with Next Action #1 only.
   - If it requires long tests/builds, delegate to tester and continue on independent tasks (do not idle).
5) If debugging is involved:
   - Follow evidence-based workflow from @.claude/rules/40-debugging.md (logs → services → DB → host). No guessing.

ANTI-DRIFT RULES:
- DO NOT rewrite plans/architecture “to make it easier”.
- DO NOT change decisions already recorded in @docs/ai/30_DECISIONS.md without a Decision Gate.
- DO NOT create new docs outside docs/ai/*.

OPTIONAL FOCUS:
If $ARGUMENTS is provided, treat it as a priority lens, but still obey the sprint Next Actions.

OUTPUT FORMAT:
A) Resume summary
B) Next action you will execute now
C) Verification commands (from @docs/ai/50_COMMANDS.md)

