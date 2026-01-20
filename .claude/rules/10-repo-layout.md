<!-- FILE: .claude/rules/10-repo-layout.md -->
# Repository Layout Rules (FOLDER HYGIENE + ARCHITECTURAL CLARITY)

Purpose:
- Prevent “random files in root” and spaghetti growth.
- Make compaction/re-entry deterministic via stable file locations.

## Global invariants (NON-NEGOTIABLE)
- Root stays clean. Only these are allowed at repo root (typical examples):
  - CLAUDE.md
  - README.md / LICENSE
  - .claude/ (Claude system)
  - docs/ (docs + specs + research)
  - scripts/ (automation entrypoints)
  - src/ OR apps/ OR packages/ OR (NetSuite SDF structure under src/)
  - tests/ (if not inside apps/*)
  - config files (package.json, pyproject.toml, docker-compose.yml, etc.)
- DO NOT create new top-level folders without Architect review (and ADR if it impacts boundaries/tooling).
- DO NOT create any files or folders outside of the project directory directly or through scripts.

## Canonical Claude system layout
- .claude/
  - agents/
  - commands/
  - rules/
  - settings.json
  - artifacts/ (optional; can be gitignored but path is stable)
- scripts/claude/
  - hooks/
  - statusline.sh

## Canonical documentation layout
- docs/ai/              (Memory Bank; canonical project state)
- docs/spec/            (requirements/specs)
  - PROJECT_SPEC.md     (optional baseline)
  - features/           (feature specs)
- docs/research/        (durable research artifacts, dated/topic)
  - YYYY-MM-DD/<topic>/{sources,notes,recommendation}.md

## Canonical “local CI” layout
- scripts/dev/
  - start.sh / stop.sh / status.sh / test.sh / build.sh / verify.sh
- Once scripts/dev exist, ALL agents MUST use them for run/build/test.

## Profile-driven code layout (defaults)
These are defaults; the active profile is recorded in docs/ai/10_PROJECT.md.
- WEB_APP:
  - apps/web, apps/api, packages/*
- CUSTOM_TOOL:
  - src/, cli/, integrations/, workflows/
- NETSUITE_SUITESCRIPT_2_1 (SDF):
  - src/FileCabinet/SuiteScripts/<feature>/*
  - src/Objects/*
  - deploy.xml, manifest.xml, etc.

## Adding new directories (required process)
If a new directory is needed:
1) Architect/Orchestrator proposes the directory, purpose, and boundaries.
2) Update docs/ai/12_REPO_MAP.md with:
   - path
   - ownership/responsibility
   - relationship to other modules
3) Only then create the directory.

## “No orphan files” rule
- Any new file must live in an appropriate existing directory.
- If no directory fits, propose a new directory using the process above.

