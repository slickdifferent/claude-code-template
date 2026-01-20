Feature Intake + Implementation request:

Feature spec: docs/spec/features/FEATURE-000-FEATURE_NAME.md

You MUST follow CLAUDE.md + .claude/rules/* and keep using the established framework.

Required steps (DO NOT SKIP):
1) Read: docs/ai/00_INDEX.md, docs/ai/10_PROJECT.md, docs/ai/40_SPRINT.md, docs/ai/50_COMMANDS.md, then the feature spec.
2) Update docs/ai/00_INDEX.md to include the feature spec under “Feature Specs”.
3) Update docs/ai/40_SPRINT.md:
   - Add/Update sprint goal (if needed)
   - Add acceptance criteria derived from the feature spec
   - Add Next Actions (top 3) to implement this feature
4) If architecture/constraints change, add a short ADR entry in docs/ai/30_DECISIONS.md.
5) Implement in small slices with tests and regular commits.
6) Run verification commands from docs/ai/50_COMMANDS.md and record test status in docs/ai/40_SPRINT.md.

Do not create any new planning docs outside docs/ai/*.

