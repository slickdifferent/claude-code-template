<!-- FILE: .claude/rules/50-context-and-docs.md -->
# Context and Documentation Discipline

## Canonical docs only (NON-NEGOTIABLE)
- Planning/architecture/sprint state lives in docs/ai/*.
- Do not create parallel plan docs elsewhere.
- CLAUDE.md stays a bootloader (no dumping plans into it).

## Concision requirements (NON-NEGOTIABLE)
docs/ai/* must remain readable:
- bullets over prose
- avoid duplicating long specs
- link to docs/spec/* and docs/research/* instead of copying

## Research handling (REQUIRED)
- Raw research goes to docs/research/YYYY-MM-DD/<topic>/ (sources + notes).
- Canonical decisions and architectural implications are summarized in:
  - docs/ai/30_DECISIONS.md and/or docs/ai/20_ARCHITECTURE.md
- Orchestrator ingests summaries; raw dumps remain on disk.

## Compaction survival (CRITICAL)
- When context is low, stop tool-heavy work.
- Keep docs/ai/40_SPRINT.md current and short:
  - WIP
  - blockers
  - next actions (top 3)
  - latest verification status (commands + log paths)
- If a major decision surfaced, record it in docs/ai/30_DECISIONS.md before compaction.

