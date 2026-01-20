<!-- FILE: .claude/rules/40-debugging.md -->
# Debugging Rules (Evidence-Based)

## No guessing (NON-NEGOTIABLE)
- Do not claim a cause without evidence.
- If uncertain, propose concrete probes (commands/log locations) to gather evidence.
- Prefer using artifacts/logs produced by scripts/dev/*.

## Order of operations (DEFAULT CHAIN)
1) App/test logs (including .claude/artifacts/run and .claude/artifacts/test)
2) Service logs (docker logs / service logs)
3) DB checks (connectivity, schema, migrations, constraints)
4) Host/system checks (resources, permissions, ports, filesystem)

## Fix protocol (NON-NEGOTIABLE)
- Minimize blast radius.
- Add a regression test for the fixed bug (unless explicitly justified).
- Re-run scripts/dev/verify.sh (preferred) or scripts/dev/test.sh --full.
- Record verification command + log paths in docs/ai/40_SPRINT.md.

## Escalation triggers (STOP AND REPORT)
- You cannot reproduce reliably
- Evidence contradicts hypothesis
- Fix requires architectural/dependency change
- Failures persist after one minimal fix attempt

## Output discipline
- Summaries are concise; reference log files for full details.

