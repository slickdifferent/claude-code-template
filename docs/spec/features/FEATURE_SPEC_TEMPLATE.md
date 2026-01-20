<!-- FILE: docs/spec/features/FEATURE_SPEC_TEMPLATE.md -->
# Feature Spec (Template)

This document is **requirements-only** and is designed to work with the repo workflow:
- Create a new feature spec file in `docs/spec/features/` using this template
- Then run: `/feature-intake <path-to-this-file>`

Make sure you make a copy of this file in the same directory with the naming template `FEATURE-00X-FEATURE_NAME.md` before running the `/feature-intake` slash command.

Do not embed “operating system” instructions here (those live in `CLAUDE.md`, `docs/ai/*`, `.claude/rules/*`, and slash commands).

---

## 1) Feature Snapshot

Feature name:
Feature ID (optional, but recommended): FEATURE-###-SHORT_NAME
Requested by:
Priority: P0 | P1 | P2 | P3
Target release/milestone (optional):
Owner / approver:

One-line summary:
- 

Why this feature matters (outcome):
- 

---

## 2) Context (what exists today)

Current behavior (what happens now):
- 

Current pain / limitation:
- 

Where this fits (system area / module / service / UI screen):
- 

Related work (links to issues/specs/PRs):
- 
- 

---

## 3) Goals and Non-Goals

Goals (what this feature must accomplish)
- 
- 
- 

Non-goals (explicitly out of scope)
- 
- 

---

## 4) Users, Use Cases, and Flows

Primary users:
- 

Primary use cases (top 1–5)
1. 
2. 

User flows (step-by-step)
Flow A: <name>
1) 
2) 
3) 

Edge cases that matter
- 
- 

---

## 5) Requirements

Keep requirements short, testable, and unambiguous.

Must-have (MVP)
- FR-1 (MUST): The system SHALL …
- FR-2 (MUST): The system SHALL …
- FR-3 (MUST): The system SHALL …

Should-have
- FR-4 (SHOULD): …
- FR-5 (SHOULD): …

Nice-to-have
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

## 6) Acceptance Criteria (what “done” means)

These should be checkable outcomes.

Acceptance criteria
- [ ] 
- [ ] 
- [ ] 
- [ ] 

Negative criteria (what must NOT happen)
- [ ] 

---

## 7) Interfaces (only fill what applies)

API changes
- Endpoints affected:
  - 
- New endpoint (if any):
  - Method/path:
  - Request example:
      {
        "example": true
      }
  - Response example:
      {
        "ok": true
      }
- Auth/permissions impact:
  - 
- Backward compatibility expectations:
  - 

UI changes
- Screens/views impacted:
  - 
- New UI elements:
  - 
- Empty/error states:
  - 

Data changes
- Entities/tables/records impacted:
  - 
- Fields added/changed:
  - 
- Migration/backfill required:
  - 

Events/messaging changes
- Events added/changed:
  - 
- Payload example:
      {
        "event": "NAME",
        "data": {}
      }

---

## 8) Constraints, Assumptions, Dependencies

Constraints
- 
- 

Assumptions
- 
- 

Dependencies
- External systems:
  - 
- Secrets/credentials (where located, not the secret itself):
  - 
- Approvals needed:
  - 

---

## 9) Testing and Verification Expectations

Do not invent repo commands here; describe expectations. The repo records actual commands in `docs/ai/50_COMMANDS.md`.

Tests required
- Unit tests:
  - 
- Integration tests:
  - 
- E2E tests:
  - 

Acceptance tests (Given/When/Then)
- AT-1: Given … When … Then …
- AT-2: Given … When … Then …

---

## 10) Observability (if applicable)

Logging
- Must log:
  - 
- Must NOT log:
  - 

Metrics / health checks (if needed)
- 

---

## 11) Rollout / Risk

Rollout approach
- Feature flag needed: Yes | No
- Rollback expectations:
  - 

Risks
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

## 12) Slice Hint (optional, but helps reduce ambiguity)

Smallest vertical slice that proves value
- Slice goal:
- Slice includes:
  - 
- Slice excludes:
  - 

---

## 13) References / Assets

Links, screenshots, diagrams, example payloads, sample data (no secrets):
- 
- 

