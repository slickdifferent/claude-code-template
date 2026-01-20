We are resuming work in this repo. You MUST follow CLAUDE.md and .claude/rules/*.

Resume protocol (DO NOT SKIP):
1) READ in order:
   - CLAUDE.md
   - docs/ai/00_INDEX.md
   - docs/ai/10_PROJECT.md
   - docs/ai/40_SPRINT.md
   - docs/ai/30_DECISIONS.md
   - docs/ai/50_COMMANDS.md
2) Summarize current state in 10 bullets max:
   - What’s done
   - What’s in progress
   - What’s blocked
   - The next 3 actions (must match docs/ai/40_SPRINT.md)
3) If docs/ai/40_SPRINT.md is stale or unclear:
   - Update it before doing any other work.
4) Then proceed with the next action ONLY:
   - Implement the next slice, update tests, run tests, commit.
5) If you need to run long tests/builds, delegate to tester subagent and continue on independent tasks while it runs.

IMPORTANT:
- DO NOT create new plan docs.
- DO NOT “simplify” decisions already recorded in docs/ai/30_DECISIONS.md without a new Decision Gate.
- Use evidence-based debugging only.

Return:
A) Resume summary
B) Next action you will take now
C) Exact verification commands you plan to run (from docs/ai/50_COMMANDS.md)

