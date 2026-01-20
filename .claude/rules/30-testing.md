<!-- FILE: .claude/rules/30-testing.md -->
# Testing Rules (MANDATORY)

## Default expectation (NON-NEGOTIABLE)
- Every functional change requires tests unless explicitly justified in docs/ai/40_SPRINT.md.
- Bug fixes MUST include regression tests unless technically impossible (justify if so).

## Verification interface (NON-NEGOTIABLE)
- scripts/dev/test.sh and scripts/dev/verify.sh are canonical once present.
- DO NOT run ad hoc pytest/npm test/etc when scripts/dev/* exist.
- Every run MUST write full logs to:
  - .claude/artifacts/test/<timestamp>.log (or verify.<timestamp>.log)

## Test quality (REQUIRED)
Prefer meaningful behavioral tests over shallow mocks. Cover:
- happy path
- failure modes
- boundary conditions
- critical integrations (when applicable)

## Reporting (REQUIRED)
docs/ai/40_SPRINT.md must record:
- the command used (scripts/dev/*)
- pass/fail
- log path(s)

## Minimizing token burn (REQUIRED)
- Tester outputs must be concise:
  - failing test names
  - minimal error excerpt
  - log path pointer
- Full output stays in .claude/artifacts/test/*.

