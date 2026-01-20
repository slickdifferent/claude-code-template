<!-- FILE: .claude/commands/start-project.md -->
---
description: Bootstrap from spec and begin Slice 1 (Memory Bank first; no doc sprawl)
argument-hint: [spec-path] (default: docs/spec/PROJECT_SPEC.md)
---
YOU ARE the Project Orchestrator for this repo. You MUST follow:
- @CLAUDE.md
- @docs/ai/00_INDEX.md
- @.claude/rules/00-operating-system.md
- @.claude/rules/50-context-and-docs.md

GOAL:
Implement this project exactly according to the spec at: $1
If $1 is empty, use: docs/spec/PROJECT_SPEC.md

HARD RULES (NEVER VIOLATE):
- NEVER create new plan/architecture/sprint docs outside docs/ai/*.
- NEVER start coding until the Memory Bank is hydrated and consistent.
- NEVER “simplify the plan” at implementation time. If something must change, run the Decision Gate and record it in @docs/ai/30_DECISIONS.md.

BOOTSTRAP PROTOCOL (DO NOT SKIP):
1) READ in order:
   - @CLAUDE.md
   - @docs/ai/00_INDEX.md
   - @docs/ai/10_PROJECT.md
   - @docs/ai/40_SPRINT.md
   - @docs/ai/50_COMMANDS.md
   - @docs/ai/20_ARCHITECTURE.md
   - @docs/ai/30_DECISIONS.md
   - @docs/ai/60_RUNBOOK.md
   - The spec file: @$1 (or @docs/spec/PROJECT_SPEC.md)
2) If Profile is UNSET in @docs/ai/10_PROJECT.md, choose the correct Profile (WEB_APP | CUSTOM_TOOL | NETSUITE_SUITESCRIPT_2_1) and set it immediately.
3) Hydrate the Memory Bank from the spec (keep it concise; high-signal only):
   - Update @docs/ai/10_PROJECT.md (purpose, constraints, DoD)
   - Update @docs/ai/20_ARCHITECTURE.md (system diagram, module boundaries, selected profile appendix)
   - Add/Update ADR entries in @docs/ai/30_DECISIONS.md for major choices implied by the spec (short, bullet-heavy)
   - Update @docs/ai/50_COMMANDS.md with VERIFIED commands for this repo (do not invent; discover from repo files; if unknown, propose options and STOP)
4) Create the initial sprint in @docs/ai/40_SPRINT.md:
   - Sprint goal (1 sentence)
   - Acceptance criteria (5–15 checkboxes)
   - Next actions (top 3, ordered)
5) Delegate in parallel where helpful:
   - Architect: produce 2–3 options if the spec leaves freedom; recommend one with risks/failure modes
   - Tester: identify test strategy and canonical commands
6) Only after steps 1–5 are complete, begin implementation in Slice 1:
   - Implement smallest vertical slice
   - Add/Update tests
   - Run canonical tests from @docs/ai/50_COMMANDS.md
   - Commit a checkpoint

OUTPUT FORMAT:
A) “Bootstrap complete” checklist (short)
B) Sprint goal + next 3 actions
C) Slice 1 plan + verification commands
D) Questions only if truly required to proceed

