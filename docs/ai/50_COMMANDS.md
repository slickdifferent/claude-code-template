<!-- FILE: docs/ai/50_COMMANDS.md -->
# Canonical Commands (DO NOT DEVIATE)

## Canonical interface (PREFERRED)
If scripts/dev/* exist, they are canonical:
- Start:  ./scripts/dev/start.sh --dev
- Stop:   ./scripts/dev/stop.sh --force
- Status: ./scripts/dev/status.sh
- Test:   ./scripts/dev/test.sh --full
- Verify: ./scripts/dev/verify.sh
- Build:  ./scripts/dev/build.sh

Hooks may block ad hoc commands when scripts exist.

## Repo Root
- ALWAYS run from repo root.

## Profile
- Active profile: UNSET

## Notes
- Customize scripts/dev/* to match the project’s architecture.
- Keep scripts updated whenever build/run/test steps change.

## Python (if used)
- Create venv: python -m venv .venv
- Activate:   source .venv/bin/activate
- Install:    pip install -r requirements.txt

## Docker (if used)
- Compose up (if sg policy used): sg docker -c "docker compose up -d"
- Logs:                      sg docker -c "docker compose logs -f --tail=200"

## NetSuite SDF (if used)
- Validate: suitecloud project:validate
- Deploy:   suitecloud project:deploy

