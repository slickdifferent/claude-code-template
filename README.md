<!-- FILE: README.md -->
# Claude Code Development Template (Project DNA)

This repo is a **development template** designed to keep Claude Code effective on real projects as they grow:
- Prevents “context drift” (Claude forgetting how the repo works)
- Enforces a predictable workflow (profiles, boot/rehydration, scripts/dev contract)
- Stores durable project state in a canonical “Memory Bank” (docs/ai/*)
- Uses hooks as the enforcement layer so rules don’t depend on model obedience

If you use Claude Code in longer projects, this template is the guardrail system that keeps it from going off the rails.

---

## What this template is for

Use this template when you want:
- Consistent project startup / rehydration after compaction
- Strong control over what commands Claude may run
- A repeatable pattern for specs → implementation → verification
- A structure that scales without requiring huge prompt walls

Use cases:
- Web apps
- CLIs / dev tooling
- NetSuite SuiteScript projects
- “Mixed” repos (UI + API + worker), with a profile that declares the shape

---

## Quick start (typical flow)

1) Create a repo from this template (or copy it into an existing repo).

2) Ensure hooks and scripts are executable:
   - chmod +x scripts/claude/hooks/*.sh
   - chmod +x scripts/dev/*.sh

3) Open Claude Code in the repo and start a session.
   - Claude will be gated until you complete boot steps.

4) Set the project Profile:
   - Edit docs/ai/10_PROJECT.md and set:
       Profile: WEB_APP
     (or CUSTOM_TOOL / NETSUITE_SUITESCRIPT_2_1)

5) Run the mandatory session boot command:
   - /recalibrate

6) Start building:
   - New project: /start-project docs/spec/PROJECT_SPEC.md
   - Feature work: create a spec under docs/spec/features/ then run:
       /feature-intake docs/spec/features/FEATURE-###-NAME.md

7) Run verification using scripts/dev:
   - ./scripts/dev/test.sh
   - ./scripts/dev/build.sh
   - ./scripts/dev/verify.sh

---

## How it works (high-level)

This template uses three layers that reinforce each other:

### 1) Bootloader + Memory Bank (durable state)
- CLAUDE.md is a **short bootloader** that points Claude to canonical state.
- The canonical state lives in docs/ai/* (“Memory Bank”) so it survives:
  - context compaction
  - switching models
  - switching sessions
  - long projects

### 2) Profile-driven behavior
A “Profile” selects the project shape and constraints (e.g., WEB_APP vs CUSTOM_TOOL):
- Stored in: docs/ai/10_PROJECT.md
- Enforced by hooks: Claude cannot do real work until a valid profile exists
- Profiles let you keep the OS consistent while allowing per-project variance

### 3) Hooks enforce compliance (not vibes)
The hooks are the policy firewall. They enforce:
- Profile must be set before risky actions
- /recalibrate must run at session start (boot gate)
- When scripts/dev exists, Claude must use scripts/dev instead of ad-hoc commands
- Local-only fetch rules for curl/wget (if enabled in this repo)
- Context-low behavior: stop tools and update docs before compaction

Hooks matter because models sometimes:
- skip reading
- invent commands
- “helpfully” bypass process
Hooks make that impossible.

---

## Repo structure

Core directories you will interact with:

- CLAUDE.md
  Short bootloader that routes Claude to canonical state and rules.

- docs/ai/
  The Memory Bank (canonical project state):
  - 00_INDEX.md        Router / map of the Memory Bank
  - 10_PROJECT.md      Project definition + Profile selection
  - 12_REPO_MAP.md     How the repo is laid out (ground truth)
  - 20_ARCHITECTURE.md Current architecture summary
  - 30_DECISIONS.md    Decision log (tradeoffs, changes, why)
  - 40_SPRINT.md       Work-in-progress, blockers, next actions, verification status
  - 50_COMMANDS.md     Canonical commands (dev/test/run/build) for THIS repo
  - 60_RUNBOOK.md      Operational notes (setup, common procedures)
  - 62_PITFALLS.md     Known failure modes + avoidances

- docs/spec/
  Project-level specs and feature specs:
  - PROJECT_SPEC.md                  Project spec (requirements-only, used with /start-project)
  - features/FEATURE-... .md         Feature specs (requirements-only, used with /feature-intake)
  - features/FEATURE_SPEC_TEMPLATE.md  Template for new feature specs

- .claude/
  Claude Code configuration:
  - settings.json          Permissions + hook wiring
  - commands/              Slash command definitions (recalibrate, start-project, resume-project, feature-intake)
  - rules/                 The repo “OS rules” Claude should follow
  - agents/                Role definitions for delegation (orchestrator, implementer, tester, etc.)
  - artifacts/             Generated outputs, logs, snapshots (kept out of canonical docs)

- scripts/claude/hooks/
  The enforcement layer that runs automatically:
  - sessionstart_*         Session boot gating and message injection
  - pretool_*              Blocks/disallows tools/commands that violate policy
  - precompact_snapshot.sh Snapshot important state before compaction
  - stop_sync.sh           Reminder to sync state when session ends

- scripts/dev/
  The canonical interface for running/testing/building:
  - start.sh / stop.sh / status.sh
  - test.sh / build.sh / verify.sh

---

## The gating model (what you’ll notice in practice)

### Profile gate
- Claude is blocked from risky actions until Profile is valid in docs/ai/10_PROJECT.md.
- This prevents “wrong assumptions” about how to operate the repo.

### Boot gate
- At session start, Claude must run /recalibrate.
- Until /recalibrate completes, Claude is restricted to updating docs only:
  - docs/ai/*
  - docs/research/* (if used)
  - writing the boot marker file

This forces early rehydration and prevents token-wasting chaos.

### scripts/dev contract
Once scripts/dev exists, ad-hoc commands are discouraged or blocked.
Why:
- reduces drift
- makes verification consistent
- makes logs predictable
- makes automation easier

### Context-low stop
When context is low, the system forces Claude to stop tool use and update the Memory Bank.
This prevents “compaction amnesia.”

---

## Custom commands (slash commands)

This template expects you to use slash commands rather than “freeform prompting” for major workflow steps.

Typical commands:

- /recalibrate
  Mandatory at session start. Rehydrates minimal state and updates sprint/decision docs.

- /start-project <spec-path>
  Used when you have a project spec (docs/spec/PROJECT_SPEC.md).
  It turns requirements into a scoped implementation plan and begins work using repo rules.

- /resume-project
  Used after compaction or returning to a project. Rehydrates from docs/ai/40_SPRINT.md and continues.

- /feature-intake <feature-spec-path>
  Used for a feature spec under docs/spec/features/.
  It integrates the feature into current sprint and ensures decisions/architecture/test expectations are recorded.

If you add new commands, keep them:
- short
- procedural
- aligned to docs/ai/* as the state source

---

## Specs: how to use them with this system

### Project spec
The project spec file is requirements-only. It should not contain workflow instructions.
Use:
- docs/spec/PROJECT_SPEC.md
- then run:
    /start-project docs/spec/PROJECT_SPEC.md

### Feature spec
Feature specs live under docs/spec/features/ and are requirements-only.
Use:
- docs/spec/features/FEATURE-###-NAME.md
- then run:
    /feature-intake docs/spec/features/FEATURE-###-NAME.md

Why requirements-only?
Because the workflow and enforcement already exists in:
- CLAUDE.md
- docs/ai/*
- .claude/rules/*
- hooks
If the spec tries to re-define the OS, you get conflicts and drift.

---

## Modifying the template

### Adding a new Profile (example: DATA_PIPELINE)

This is the most common “template extension.” A profile is a controlled variance point.

Checklist:

1) Add the profile name to the allowed set used by the profile gate hook.
   - Update: scripts/claude/hooks/pretool_require_profile.sh
   - Add the new string to the allowed profile list.

2) Update docs/ai/10_PROJECT.md guidance to include the new Profile.
   - Add it to the profile options list.
   - Add a short “when to use” note.

3) Add a profile rules file (recommended).
   - Example path: .claude/rules/15-project-profiles.md or a dedicated profile section
   - Include:
     - what commands are “normal”
     - what scripts/dev should expose
     - testing expectations

4) (Optional) Add profile-specific agent guidance.
   - If the profile has unique patterns, add them to:
     - .claude/agents/implementer.md or a profile-specific agent doc

5) Ensure docs/ai/50_COMMANDS.md will cover the new profile.
   - The repo should define canonical build/test/run commands appropriate to the profile.

6) Validate enforcement with a fresh session:
   - Remove boot marker (or start new session)
   - Ensure Claude can set Profile in docs/ai/10_PROJECT.md
   - Ensure Profile gate blocks non-doc edits until Profile is valid
   - Run /recalibrate and confirm gates lift as expected

### Expanding the Bash allowlist (safe utilities, local curl/wget, git commit)

This template supports a controlled set of terminal utilities and policies.

Where to change:
- .claude/settings.json
  Adds commands that do not require user approval.

- scripts/claude/hooks/pretool_guard.sh
  Enforces “safe shape” rules even if a command is allowed by settings.

Common safe utility additions:
- ls, cat, rg, jq, wc, head, tail, stat, du, df, ps, ip, ss

Local-only curl/wget policy (typical for dev):
- Allow curl/wget broadly in settings
- Enforce local-only endpoints in the hook:
  - allow only localhost, 127.0.0.1, 0.0.0.0
  - deny proxy/resolve/config escape hatches
This enables local API/UI checks without approvals while blocking external fetch.

Git policy:
- Allow: git status/diff/log/show/branch/add/commit
- Deny: git push
If you want PR creation or remote operations, treat those as explicit actions that require approval.

### Changing the “scripts/dev contract”
If you change how the project runs/tests/builds:
- Update scripts/dev/*.sh (these are the canonical interface)
- Update docs/ai/50_COMMANDS.md to reflect the intended usage
- Keep the hook policy consistent with the new interface

---

## What to update during development (the “Memory Bank discipline”)

Keep these current:

- docs/ai/40_SPRINT.md
  Always keep:
  - what’s in progress
  - what is blocked
  - next 3 actions
  - latest verification status (what was run, what passed/failed)

- docs/ai/30_DECISIONS.md
  Record:
  - major tradeoffs
  - any scope changes
  - architectural pivots
  - reasons (so future sessions don’t re-litigate decisions)

- docs/ai/20_ARCHITECTURE.md
  Update when the architecture actually changes.

- docs/ai/62_PITFALLS.md
  Add things Claude repeatedly gets wrong so future sessions avoid repeating them.

This structure is intentionally designed to survive compaction and long projects.

---

## Troubleshooting

Hooks erroring / “permission denied”
- Ensure scripts are executable:
  - chmod +x scripts/claude/hooks/*.sh
  - chmod +x scripts/dev/*.sh
- If you edited on Windows and see “/usr/bin/env^M”, fix line endings:
  - sed -i 's/\r$//' scripts/claude/hooks/*.sh scripts/dev/*.sh

jq missing
- Hooks depend on jq. Install it in your dev environment.

Claude blocked by Profile gate
- Set Profile in docs/ai/10_PROJECT.md to a valid value, then proceed.

Claude blocked by Boot gate
- Run /recalibrate, which writes the boot marker and rehydrates state.

Claude blocked by scripts/dev contract
- Use ./scripts/dev/* instead of ad-hoc tooling commands.

---

## Philosophy (why this works)

Models aren’t reliable because they’re “obedient.”
They’re reliable when:
- the repo contains canonical durable state (docs/ai/*)
- the workflow is procedural (/recalibrate, /start-project, /feature-intake)
- enforcement is mechanical (hooks)
- verification is standardized (scripts/dev)

That combination reduces token waste, prevents drift, and keeps long projects maintainable.

