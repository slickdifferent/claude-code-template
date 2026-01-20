<!-- FILE: docs/spec/PROJECT_SPEC_TEMPLATE.md -->
# Project Spec (Template)

This document is **requirements-only**. It is intended to be used with the repo workflow:
- New project: run `/start-project docs/spec/PROJECT_SPEC.md`
- New feature in an existing project: create a feature spec in `docs/spec/features/` and run `/feature-intake <path>`

Make sure you make a copy of this file to this same directory with the name `PROJECT_SPEC.md` before running the `/start-project` slash command. 

Do not embed “operating system” instructions here (those already live in `CLAUDE.md`, `docs/ai/*`, `.claude/rules/*`, and slash commands).

---

## 1) Snapshot

Project name:
One-line summary:
Owner / decision maker:
Primary users:
Deadline / timebox (optional):

Why this matters (business/utility outcome):
- 

Success looks like (measurable):
- 
- 

Failure looks like:
- 
- 

---

## 2) Suggested Profile (helps the template pick the right defaults)

Choose one (or write TBD):
- Suggested Profile: WEB_APP | CUSTOM_TOOL | NETSUITE_SUITESCRIPT_2_1 | TBD

Why this profile fits (2–5 bullets):
- 

If the project is mixed (e.g., web + worker + infra), describe the shape:
- 

---

## 3) Goals and Non-Goals

Goals (must deliver)
- 
- 
- 

Non-goals (explicitly out of scope, even if “easy”)
- 
- 

Definition of Done (project-level)
- [ ] Core functionality complete
- [ ] Tests added/updated per repo testing rules
- [ ] Verification commands run successfully (as recorded in docs/ai/50_COMMANDS.md)
- [ ] Docs updated (docs/ai/*: sprint status + any decisions/architecture changes)

---

## 4) Users, Use Cases, and Flows

Primary use cases (top 3–7)
1. 
2. 
3. 

Key user flows (step-by-step, concrete)
Flow A: <name>
1) 
2) 
3) 

Flow B: <name>
1) 
2) 
3) 

Edge cases that matter (bullets)
- 
- 

---

## 5) Functional Requirements

Write requirements as short, testable statements. If unsure, write TBD.

Must-have requirements (MVP)
- FR-1 (MUST): The system SHALL …
- FR-2 (MUST): The system SHALL …
- FR-3 (MUST): The system SHALL …

Should-have requirements (post-MVP / if time)
- FR-4 (SHOULD): …
- FR-5 (SHOULD): …

Nice-to-have requirements (only if cheap)
- FR-6 (COULD): …

Permissions / roles (if applicable)
- Role: <name>
  - Can:
    - 
  - Cannot:
    - 

Error behavior requirements (important failures)
- If <condition>, the system SHALL …
- If <dependency unavailable>, the system SHALL …

---

## 6) Acceptance Criteria (what “done” means for the first shippable slice)

Keep this high-signal. These become sprint checkboxes.

MVP acceptance criteria
- [ ] 
- [ ] 
- [ ] 
- [ ] 
- [ ] 

If relevant, include “negative” criteria (what must NOT happen)
- [ ] 

---

## 7) Constraints, Assumptions, Dependencies

Constraints (hard limits)
- Tech stack constraints:
  - 
- Runtime/infra constraints:
  - 
- Data constraints:
  - 
- Compliance/security constraints:
  - 
- Performance constraints (if real):
  - 

Assumptions (if false, plan changes)
- 
- 

Dependencies (systems, teams, accounts, secrets, approvals)
- 
- 

---

## 8) Interfaces

Fill only what applies. Keep examples indented (no fenced blocks).

### API (if applicable)

Base URL (if known):
Auth model (if known):

Endpoint: <METHOD> <PATH>
- Purpose:
- Auth:
- Request example:
    {
      "example": true
    }
- Response example:
    {
      "ok": true
    }
- Error cases:
  - 4xx:
  - 5xx:

### UI (if applicable)

Screens/views
- Screen: <name>
  - Purpose:
  - Inputs:
  - Outputs:
  - Empty states:
  - Error states:

### CLI / scripts (if applicable)

Commands users/devs need (intent, not exact syntax)
- 
- 

### Events / messaging (if applicable)

Event: <name>
- Producer:
- Consumers:
- Payload example:
    {
      "event": "NAME",
      "data": {}
    }

---

## 9) Data Model (if applicable)

Entities (minimal; only what’s needed to build)
- Entity: <name>
  - Fields:
    - <field>: <type> — <notes>
  - Constraints:
    - 
  - Example:
    - <field>: <value>

Relationships
- <A> 1—N <B> because …

Storage expectations
- DB type (if known):
- Migration expectations (if any):
- Backward compatibility needs (if any):

---

## 10) Non-Functional Requirements

Only include what actually matters (otherwise “TBD”).

Performance
- Latency target:
- Concurrency target:
- Throughput target:

Reliability
- Expected uptime (dev/prod):
- Retry behavior:
- Graceful degradation expectations:

Security
- Secrets handling expectations:
- Data sensitivity:
- Audit logging expectations:

Maintainability
- Expected lifetime:
- Modularity constraints:
- Backward compatibility expectations:

---

## 11) Testing and Verification Expectations

Do not invent repo commands here; describe expectations. The repo will record actual commands in `docs/ai/50_COMMANDS.md`.

Test expectations
- Unit tests required for:
  - 
- Integration tests required for:
  - 
- E2E tests required for:
  - 
- What can be mocked vs must be real:
  - 

Acceptance tests (Given/When/Then)
- AT-1: Given … When … Then …
- AT-2: Given … When … Then …

---

## 12) Observability (if applicable)

Logging
- Must log:
  - 
- Must NOT log:
  - 

Metrics (if needed)
- 
Health checks (if needed)
- 

---

## 13) Rollout / Migration (if applicable)

Rollout approach
- Feature flags:
- Phased rollout:
- Rollback expectations:

Migration (data/API)
- Migration steps:
- Compatibility requirements:
- Backfill needs:

---

## 14) Risks and Open Questions

Risks (with mitigation)
- Risk:
  - Impact:
  - Likelihood:
  - Mitigation:

Open questions
- Blocking:
  - 
- Non-blocking:
  - 

---

## 15) Initial Slice Hint (optional, but helps reduce ambiguity)

If you can describe the smallest vertical slice that proves the architecture, do it here:
- Slice 1 goal (one sentence):
- Slice 1 includes:
  - 
- Slice 1 explicitly excludes:
  - 

---

## 16) References / Assets

Links, credentials locations (do not paste secrets), diagrams, example payloads, sample data:
- 
- 

