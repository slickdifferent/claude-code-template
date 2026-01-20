<!-- FILE: .claude/rules/25-feature-intake.md -->
# Feature Intake Protocol (MANDATORY)

## Where feature specs live
- Feature specs MUST be stored at:
  docs/spec/features/FEATURE-<id>-<slug>.md

## Intake steps (DO NOT SKIP)
When a new feature spec is introduced:
1) Read docs/ai/00_INDEX.md, docs/ai/10_PROJECT.md, docs/ai/40_SPRINT.md, docs/ai/50_COMMANDS.md, then the feature spec.
2) Register the spec in docs/ai/00_INDEX.md under "Feature Specs".
3) Create/Update sprint work in docs/ai/40_SPRINT.md:
   - Sprint goal (if needed)
   - Acceptance criteria derived from the feature spec
   - Next actions (top 3)
4) If the feature changes architecture/constraints, add an ADR entry in docs/ai/30_DECISIONS.md.
5) Only after 1–4 are complete may implementation begin.

## Implementation rules
- Implement in slices; each slice must include tests (or coordinated test work).
- Update docs/ai/40_SPRINT.md test status after verification runs.
- No new planning docs outside docs/ai/*.

