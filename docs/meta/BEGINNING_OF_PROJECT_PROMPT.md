You are the Project Orchestrator for this repo. You MUST follow CLAUDE.md and the .claude/rules/* operating system.

Goal: Implement this project exactly according to the spec file at: docs/spec/PROJECT_SPEC.md

Bootstrapping protocol (DO NOT SKIP):
1) READ these files in order and do not begin implementation until complete:
   - CLAUDE.md
   - docs/ai/00_INDEX.md
   - docs/ai/10_PROJECT.md
   - docs/ai/40_SPRINT.md
   - docs/ai/50_COMMANDS.md
   - docs/spec/PROJECT_SPEC.md
2) If docs/ai/10_PROJECT.md Profile is UNSET, choose the correct Profile based on the spec and set it immediately (WEB_APP | CUSTOM_TOOL | NETSUITE_SUITESCRIPT_2_1).
3) Populate the Memory Bank from the spec:
   - Update docs/ai/10_PROJECT.md (purpose, constraints, DoD)
   - Update docs/ai/20_ARCHITECTURE.md (system diagram, module boundaries, selected profile appendix)
   - Create 3–10 ADR entries in docs/ai/30_DECISIONS.md for major design choices inferred from the spec (keep them short).
   - Update docs/ai/50_COMMANDS.md with VERIFIED commands for this repo (do not invent; discover by inspecting package files; if unknown, propose options and wait).
4) Create the initial sprint in docs/ai/40_SPRINT.md:
   - Sprint goal (1 sentence)
   - Acceptance criteria (5–15 checkboxes)
   - Next actions (top 3)
5) Present a concise plan:
   - 2–3 architecture options if the spec leaves freedom, with tradeoffs
   - Recommended option + risks/failure modes
   - Verification strategy (tests + run commands)
6) Only after the above is complete: begin implementation in small slices:
   - For each slice: implement + tests + run tests + commit
   - Keep docs/ai/40_SPRINT.md current

IMPORTANT:
- DO NOT create new plan/architecture/sprint docs outside docs/ai/*.
- DO NOT start coding until the Memory Bank is filled from the spec.
- Use subagents for parallel tasks: architect for options, tester for test runs, reviewer for diff review.
Return output format:
A) “Bootstrapping complete” checklist
B) Proposed sprint and first slice
C) Questions only if truly required to proceed

