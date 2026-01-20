<!-- FILE: docs/ai/99_TEMPLATE_SYSTEM_STATE.md -->
# Claude Code Universal Project Template — Current State (Verbose Preservation)

This document captures the **current state** of the universal Claude Code “project DNA” system, including the *why* behind each major decision, the *lessons learned*, and the *specific failure modes* it is intended to prevent. It is written to survive **context compaction** and long project lifecycles without relying on chat history.

---

## 1) The problem we are solving (explicitly)

You are using **Claude Code** (Opus 4.5) across many project types (web apps, automation/tools, ML pipelines, games, NetSuite SuiteScript/SDF). You consistently encounter systemic failures once the project grows:

1) **Doc sprawl and amnesia**
   - Claude creates many planning artifacts (plans, architecture, sprints, requirements) then:
     - stops updating them,
     - stops referencing them,
     - creates new variants,
     - or dumps everything into `CLAUDE.md`.
   - When context compacts, the model no longer has a coherent, stable project “memory.”

2) **Repeated command/environment mistakes**
   - Wrong directory, forgetting venv, trying sudo, forgetting `sg docker -c`, forgetting helper scripts exist, etc.
   - Token waste from re-discovering how to run/build/test and inconsistent operational practice.

3) **Low-context “death spiral”**
   - When context gets low, it continues running tests or doing expensive operations instead of dumping state.

4) **Subagent misuse**
   - Spawns agents to run tests then “waits,” forgets to check, forgets to stop them, or blocks progress instead of parallelizing.

5) **Weak engineering discipline**
   - Fails to update/run tests reliably, doesn’t treat tests as part of the slice, doesn’t checkpoint with Git.

6) **Shallow solution design**
   - Jumps into implementation with first idea; you correct it repeatedly; it re-writes plans prematurely.
   - At implementation time it sometimes tries to “simplify the plan” (even if that alternative was already rejected earlier).

7) **Non-evidence-based debugging**
   - Guesses causes without proof; stops investigating prematurely.

8) **Spaghetti escalation**
   - When codebase becomes large, it loses architecture boundaries and begins entangling concerns.

9) **Documentation too large**
   - Docs become so big the model can’t read them; they burn context.

10) **Folder hierarchy drift**
   - Saves random things in repo root; creates ad hoc directories without architectural intent.

The template system is designed to act like a **development department**, but with **one primary interface** (you talk to one orchestrator), while using agents and enforced structure to keep work reliable across compaction and growth.

---

## 2) Primary design philosophy (why this structure exists)

### 2.1 Single canonical “Memory Bank”
We chose to enforce a **single set of canonical docs** (under `docs/ai/*`) rather than many parallel plan files or relying on Claude’s internal plan/todo state, because:

- You observed that Claude will create multiple docs and then stop referencing/updating them.
- We need deterministic re-entry after compaction: the system must always know “where to look.”

Therefore:
- `docs/ai/*` is the **only canonical project state**.
- `CLAUDE.md` is **bootloader only**, not a dumping ground.

### 2.2 Enforce behavior with hooks, not good intentions
Claude “knowing the rules” is insufficient when:
- context compacts,
- it drifts mid-implementation,
- or it “optimizes” by skipping discipline.

Therefore:
- We use **hooks** as enforcement points (e.g., PreToolUse) to block known failure behaviors.
- Docs and scripts become the stable interface; the model’s memory becomes optional.

### 2.3 Reduce token waste with stable operational interfaces
The single most expensive and failure-prone loop is: “how do I run tests/build/start services?” repeated forever.

Therefore:
- We define a **scripts/dev contract** (start/stop/status/test/build/verify).
- Once present, hooks **force usage** of these scripts over ad hoc commands.
- Full outputs are stored to `.claude/artifacts/*` so we can be concise in chat without losing evidence.

### 2.4 Avoid lifecycle-mode complexity; favor a single “stop and think” command
We discussed lifecycle modes (discovery/build/harden/release). You explicitly do **not** want to manage modes manually.

Therefore:
- We avoided a global lifecycle system.
- We instead introduced a single “step back and realign” mechanism: `/recalibrate`:
  - mandatory at session start,
  - usable anytime Claude is stuck or drifting.
- This gives you an escape hatch without making you “drive” a lifecycle state machine.

### 2.5 Plan mode: use it carefully; don’t rely on it for file writes
We examined using plan mode for research agents. The core issue:
- You want researchers to dump research to files.
- But plan mode / restricted mode generally implies “no side-effect tools.”

Therefore:
- Researchers are **tool-restricted** and typically do **not** write files directly.
- Orchestrator writes the research artifacts to `docs/research/…` after receiving structured outputs.
- This avoids relying on plan mode semantics to enforce safety.

---

## 3) The “DNA”: what the template now consists of (system overview)

### 3.1 Canonical structure
The template is built from four layers:

1) **Bootloader**: `CLAUDE.md`
   - Short, high-signal rules and pointers to canonical state.
   - Explicit non-negotiables.
   - Explicit compaction discipline.
   - Explicit gates: profile + recalibrate.

2) **Memory Bank**: `docs/ai/*`
   - Stable, concise canonical documents that persist across compaction.
   - Includes index, architecture, decisions, sprint, commands, runbook, repo map, pitfalls.

3) **Enforcement**: `.claude/settings.json` + `scripts/claude/hooks/*`
   - Boot gate enforcement, context-low enforcement, command discipline enforcement.

4) **Department model**: `.claude/agents/*` + `.claude/commands/*` + `.claude/rules/*`
   - Agents have scoped responsibilities (orchestrator, implementer, tester, debugger, researcher, architect, reviewer).
   - Commands implement repeatable macros (recalibrate, feature-intake, start-project, resume-project).
   - Rules define stable constraints and workflows.

---

## 4) Critical enforcement mechanisms (what prevents regression)

### 4.1 Profile gate (you wanted to be forced to choose a profile)
Requirement:
- At project start, Claude must not “assume” what kind of repo this is.
- You want to be forced to choose a profile.

Decision:
- Profile is recorded in `docs/ai/10_PROJECT.md` as one of:
  - `WEB_APP`
  - `CUSTOM_TOOL`
  - `NETSUITE_SUITESCRIPT_2_1`

Enforcement:
- A PreToolUse hook (`pretool_require_profile.sh`) blocks work until profile is set.
- The system avoids “hardcoding stack choices” in the universal template; profile informs structure and defaults.

Rationale:
- Prevents Claude from starting implementation with wrong assumptions.
- Prevents drift between project types in a single repository.

### 4.2 Boot gate (mandatory /recalibrate every session)
Requirement:
- “At start of every project it should stop and think.”
- Must not rely on you remembering to say it.
- When context compacts, it must still find state.

Decision:
- Add a boot gate: `.claude/.boot_ok` marker.
- At session start, `.boot_ok` is deleted.
- Until `.boot_ok` exists:
  - Claude is restricted to updating docs/research only,
  - no running tests,
  - no implementing code.

Mechanism:
- `sessionstart_require_recalibrate.sh` deletes `.claude/.boot_ok`.
- `pretool_guard.sh` denies tools (especially Bash) until /recalibrate completes.

Rationale:
- Ensures every session begins by rehydrating from canonical docs.
- Prevents immediate “run tests/build” token consumption before memory is dumped.
- Eliminates the “start coding while confused” failure mode.

### 4.3 Context-low discipline (keep current compaction logic)
Requirement:
- At ~10% context left, it must dump state and stop doing expensive actions.

Decision:
- Keep the existing compaction logic “in place” (you explicitly approved leaving it as-is).
- We chose a hard block rather than allowing read-only work at low context (you dislike read-only behavior because it still burns tokens).

Mechanism:
- A marker (e.g., `.claude_context_low`) triggers hard tool-blocking.
- Claude must update canonical docs before continuing.
- Only after compaction does it re-read needed state.

Rationale:
- Token economics: reading many files at low context is expensive and pointless.
- Hard stop ensures state preservation wins over ongoing work.

### 4.4 Scripts/dev contract (local CI/CD interface)
Requirement:
- You want robust `./start.sh`, `./test --full`, `./build.sh`, etc.
- Must include dependency order, stale process cleanup, ports output.
- Must be updated whenever relevant architecture changes.
- Must be used by agents to avoid “forgot steps” loops.

Decision:
- Introduce a mandatory scripts interface (when repo is non-trivial):
  - `scripts/dev/start.sh`
  - `scripts/dev/stop.sh`
  - `scripts/dev/status.sh`
  - `scripts/dev/test.sh`
  - `scripts/dev/build.sh`
  - `scripts/dev/verify.sh`

Enforcement:
- `pretool_guard.sh` blocks common ad hoc commands (docker/pytest/npm/node/uvicorn/python, etc.) when scripts exist.
- `docs/ai/50_COMMANDS.md` is the canonical reference for these scripts.

Rationale:
- Converts fragile “remember build steps” into durable automation.
- Makes “how to run” independent of chat context.
- Reduces repeated errors and token burn.

### 4.5 Evidence-based debugging enforcement
Requirement:
- Debugging must follow evidence chain; no “it must be memory” speculation.

Decision:
- Make evidence-based debugging a first-class rule and agent expectation:
  - logs → services → DB → host/system
- Prefer `.claude/artifacts/*` logs as the canonical evidence store.

Rationale:
- Prevents random changes that introduce new bugs.
- Produces durable, inspectable investigations.
- Ensures debugging outcomes can be audited after compaction.

---

## 5) Agent architecture (the “development department”)

We converged on a structured agent set with clear responsibilities:

### 5.1 Orchestrator (Opus)
Role:
- The single interface you interact with.
- Owns delegation, sequencing, and canonical state updates.
- Keeps chat concise and pushes durable state to files.

Key duties:
- Enforce gates: profile + recalibrate.
- Manage research flow: spawn researchers, but write artifacts itself.
- Trigger tester/debugger pipeline on failures.
- Prevent plan drift and “simplify plan at implementation time.”
- Ensure docs/ai stays concise and current.

Why this exists:
- Without a strong orchestrator, the system degenerates into disconnected work fragments.
- You want to “talk to one agent as the client.”

### 5.2 Implementer (execution specialist)
We discussed implementer “leveling”:
- A too-thin implementer is risky (it will improvise).
- A too-bloated implementer duplicates governance.

Final intent:
- Implementer is execution-focused but with strong non-negotiables:
  - No plan simplification,
  - scripts/dev usage,
  - tests required,
  - commit-ready slices,
  - escalation triggers when architectural change is needed.

Why implementer should be narrower than orchestrator:
- Governance is enforced by hooks/rules/orchestrator.
- Implementer is optimized for “ship the slice.”

### 5.3 Tester
Role:
- Runs `scripts/dev/test.sh` or `scripts/dev/verify.sh`.
- Stores full logs in `.claude/artifacts/test/`.
- Returns minimal summary (pass/fail, failing tests, small excerpt, log path).

Why:
- Prevents huge logs consuming context while preserving evidence.
- Creates deterministic test telemetry for debugger.

### 5.4 Debugger
Role:
- Evidence-only.
- Reads `.claude/artifacts/*` logs, app logs, service logs, DB, host system as needed.
- Produces:
  - reproduction steps,
  - cited evidence,
  - root cause,
  - minimal fix plan,
  - regression tests,
  - verification commands.

Why:
- Prevents the “guess and patch” spiral.

### 5.5 Researcher (Opus; tool-restricted)
Role:
- Comprehensive research with version specificity.
- Does not write files (or is restricted); outputs structured findings.
- Orchestrator dumps research to `docs/research/…`.

Why:
- You want research-driven planning and hard bug resolution based on actual docs (not training).
- You want research preserved as durable artifacts without flooding orchestrator context.

### 5.6 Architect (optional; for major decisions only)
We explicitly constrained architect scope to avoid:
- bikeshedding,
- constant interruptions about UI microchoices.

Architect is invoked for:
- major dependency/framework changes,
- service boundary changes,
- persistence/auth/runtime model changes,
- replacing planned external dependencies with “homebrew.”

Why:
- You specifically dislike constant interruptions like “button on left vs right.”
- But you do want to prevent “heavy dependency is too complex, let me do something else” at implementation time.
- Architect + decision recording protects against that.

### 5.7 Reviewer (quality gate)
Role:
- Spot check modularity/spaghetti risk, tests, scripts drift, docs updates.

Why:
- Prevents architecture erosion as project grows.

---

## 6) Command interface (how you start/resume and intake work)

### 6.1 /recalibrate (mandatory at session start)
Purpose:
- Rehydrate from docs/ai.
- Identify drift, blockers, next actions.
- Spawn subagents (research/test) only if needed.
- Update docs/ai before implementation begins.
- Write `.claude/.boot_ok` to unlock normal work.

This is the main “stop and think” mechanism we chose instead of lifecycle modes.

### 6.2 /start-project and /resume-project
We planned explicit commands to:
- start from an existing complete spec in the repo,
- resume after time has passed/compaction.

Core principle:
- They always rely on the Memory Bank (docs/ai), not chat history.
- They naturally follow /recalibrate as the first step.

### 6.3 /feature-intake <spec-path>
Purpose:
- Intake a feature spec into the canonical system.
- Update index + sprint + (if major) decision records.
- Only after intake is complete does implementation begin.

Why:
- Prevents “random feature implementation” that breaks coherence.
- Maintains a stable history of feature work without doc sprawl.

---

## 7) Documentation discipline (concise but sufficient)

Your requirement was paradoxical but critical:
- “Be concise without sacrificing detail.”
- The docs Claude creates can become so large it can’t read them.

Our solution:
- **Short, structured canonical docs** in `docs/ai/*`
- Long content goes elsewhere:
  - specs in `docs/spec/*`
  - research in `docs/research/*`
  - logs in `.claude/artifacts/*`
- Canonical docs link to those artifacts rather than duplicating them.

Key canonical docs include:
- `docs/ai/00_INDEX.md`: rehydration order, pointers, invariants
- `docs/ai/12_REPO_MAP.md`: bullet-only layout map
- `docs/ai/62_PITFALLS.md`: golden paths + pitfalls (short)
- `docs/ai/40_SPRINT.md`: current WIP, blockers, next actions, test status
- `docs/ai/30_DECISIONS.md`: major decisions only (no bikeshedding)

---

## 8) Folder hierarchy strategy (why we added repo-layout rules)

You explicitly require:
- consistent hierarchy,
- no random root files,
- new folders only by architectural intent.

We discovered:
- You did not have a repo layout rule file.
- This is a key gap because folder drift is a major source of spaghetti.

Decision:
- Add `.claude/rules/10-repo-layout.md` as the enforcement policy.
- Combine it with the repo map (`docs/ai/12_REPO_MAP.md`) so the system can rehydrate structure deterministically.

---

## 9) Decisions we explicitly avoided (and why)

### 9.1 We avoided relying on internal plan/todo state as canonical memory
Why:
- You observed Claude stops referencing/updating those artifacts.
- Chat context compaction breaks continuity.
- Files are more stable than ephemeral internal state.

### 9.2 We avoided lifecycle-mode complexity
Why:
- You do not want to tell Claude “we’re in discovery/harden/release.”
- Development is messy, nonlinear, and Claude can get confused by rigid lifecycle state.
- /recalibrate provides a simpler “realign” primitive you can invoke when needed.

### 9.3 We avoided constant decision gates for trivial decisions
Why:
- You do not want interruptions for micro-decisions (button left/right).
- Decision gates are reserved for major architectural/dependency substitutions and high-impact changes.

### 9.4 We avoided “read-only work” during low-context mode
Why:
- It still burns tokens.
- Better to block, dump state, compact, then re-read what’s needed.

---

## 10) Implementation lessons learned during this chat (process-level)

1) **Your output constraints matter operationally**
   - You require “one file per code block” for copy/paste.
   - I initially violated that by putting many files into one giant block, which created practical friction.
   - We corrected to: one file per code block, complete file content.

2) **Full file outputs prevent manual merge errors**
   - You explicitly require that revisions be provided as full complete files, not partial diffs.
   - This reduces human error and speeds adoption.
   - We updated memory to enforce this preference going forward.

3) **Some file formats cannot include filename comments**
   - JSON cannot safely include comments without breaking validity.
   - For JSON, filename must be presented outside the code block (or otherwise preserved without invalid syntax).

4) **“Right level” means: enforceable, non-duplicative, minimal but strict**
   - Agents should not be bloated duplicates of policy.
   - Hooks and rules enforce invariants; agents execute within those constraints.

5) **Boot gating is superior to “trust the model to behave”**
   - If you don’t enforce “stop and think,” Claude will drift into expensive work at the worst time (low context, unclear state).
   - Boot gating makes correct behavior the path of least resistance.

---

## 11) Current template contents (what exists now conceptually)

At this point, the template includes (as designed in chat):

- Bootloader:
  - `CLAUDE.md` (short, pointers + non-negotiables)

- Claude configuration:
  - `.claude/settings.json` with hooks for:
    - SessionStart
    - PreToolUse
    - Stop
    - PreCompact

- Hooks (conceptual set):
  - `scripts/claude/hooks/sessionstart_require_profile.sh`
  - `scripts/claude/hooks/sessionstart_require_recalibrate.sh`
  - `scripts/claude/hooks/sessionstart_inject.sh`
  - `scripts/claude/hooks/pretool_require_profile.sh`
  - `scripts/claude/hooks/pretool_guard.sh`
  - `scripts/claude/hooks/precompact_snapshot.sh`
  - `scripts/claude/hooks/stop_sync.sh`
  - `scripts/claude/statusline.sh` (context-low marker)

- Commands:
  - `.claude/commands/recalibrate.md`
  - `.claude/commands/feature-intake.md`
  - (planned) `.claude/commands/start-project.md`
  - (planned) `.claude/commands/resume-project.md`

- Agents:
  - orchestrator
  - implementer
  - tester
  - debugger
  - researcher
  - architect
  - reviewer
  - (future) netsuite specialist agent(s)

- Rules:
  - `00-operating-system.md`
  - `10-repo-layout.md` (added to fill missing gap)
  - `15-project-profiles.md`
  - `20-dev-workflow.md`
  - `22-project-scripts.md`
  - `25-feature-intake.md`
  - `30-testing.md`
  - `40-debugging.md`
  - `50-context-and-docs.md`

- Canonical docs:
  - `docs/ai/00_INDEX.md`
  - `docs/ai/10_PROJECT.md`
  - `docs/ai/12_REPO_MAP.md`
  - `docs/ai/20_ARCHITECTURE.md`
  - `docs/ai/30_DECISIONS.md`
  - `docs/ai/40_SPRINT.md`
  - `docs/ai/50_COMMANDS.md`
  - `docs/ai/60_RUNBOOK.md`
  - `docs/ai/62_PITFALLS.md`

- Research and artifacts:
  - `docs/research/YYYY-MM-DD/<topic>/...`
  - `.claude/artifacts/{test,run,build}/...`

- Scripts/dev (local CI contract):
  - `scripts/dev/start.sh`
  - `scripts/dev/stop.sh`
  - `scripts/dev/status.sh`
  - `scripts/dev/test.sh`
  - `scripts/dev/build.sh`
  - `scripts/dev/verify.sh`

---

## 12) What is still explicitly “template-level” (not project-specific)

We intentionally kept certain details as “fill in per repo,” because the system is universal:

- The actual implementation details inside `scripts/dev/*`:
  - Each project will customize these to its stack (docker compose, venv, node scripts, ports, etc.)
- The repo map critical paths (`docs/ai/12_REPO_MAP.md`):
  - The template provides placeholders; each project fills them in.
- The runbook (`docs/ai/60_RUNBOOK.md`):
  - Project-specific operational steps get added as the project grows.
- The architecture doc (`docs/ai/20_ARCHITECTURE.md`):
  - Boundaries, module responsibilities, service diagram depend on project.

This is intentional:
- The universal template should provide enforcement + scaffolding.
- The project layers supply the specifics.

---

## 13) Key outcomes (why we expect this to work)

This system should prevent the exact failures you listed:

- Doc sprawl → prevented by single canonical docs + explicit “no doc sprawl” rules.
- Repeated command mistakes → prevented by scripts/dev contract + enforcement hook.
- Low-context death spiral → prevented by context-low hard block + doc-dump requirement.
- Subagent misuse → prevented by orchestrator-defined pipeline and strict agent roles (no “waiting,” instead parallelize + check results).
- Weak test discipline → prevented by testing rules + tester agent + verify script.
- Shallow design → mitigated by mandatory /recalibrate and explicit “options only for major decisions.”
- Plan simplification at implementation → prevented by implementer non-negotiables + ADR decision gate for major changes.
- Guess debugging → prevented by debugger constraints and evidence chain.
- Spaghetti growth → mitigated by repo layout rules + repo map + reviewer checks + architect on major boundary decisions.
- Oversized docs → prevented by concision rules + shifting bulk to research/log artifacts.
- Folder drift → prevented by repo layout invariants and “no new top-level dir without architect/ADR.”

---

## 14) Most important operational habit (the meta-lesson)

The entire system assumes one primary operational principle:

> **Anything that matters must be preserved in files, not chat.**
> The chat is transient; the Memory Bank and scripts are durable.

If the system is followed, compaction becomes a minor speed bump rather than a catastrophic amnesia event.

---

## 15) User-specific constraints (must be honored in future work)

These are hard preferences you stated and we treat as part of the system:

1) When providing code/doc artifacts, **one file per code block** (copyable, no giant combined blocks).
2) When providing revisions/changes, provide **full complete files**, not partial diffs/patches.
3) Include **filenames/paths as comments inside the files** whenever file format allows.
   - Exception: strict JSON (cannot include comments); filename must be presented outside the code block.

---

## Appendix A — The “why” behind the strictness (the core rationale)

You explicitly observed that Claude Code can “go insane” as complexity grows: it forgets decisions, forgets scripts, reintroduces rejected approaches, and floods docs with unusable text. The strictness is not aesthetic; it is a reliability strategy:

- Hooks are the guardrails.
- Scripts are the stable operational interface.
- docs/ai is the durable memory.
- Agents are scoped roles, not competing brains.
- /recalibrate is the single “always safe” reset that prevents drift.

This is designed to scale from “tiny repo” to “big repo” without degenerating into spaghetti.

---

