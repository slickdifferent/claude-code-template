<!-- FILE: docs/ai/20_ARCHITECTURE.md -->
# Architecture (High Signal Only)

## System Diagram (1 screen)
- <components and arrows in bullets>

## Module Boundaries (MUST KEEP)
- <module>: responsibilities / public interface / invariants

## Data Model
- Entities:
- Relations:
- Migration strategy:

## Observability
- Logs:
- Metrics:
- Tracing:

## Security
- Authn/Authz:
- Secrets management:
- Risk hotspots:

---

# Profile Appendix (COMPLETE THE SELECTED PROFILE ONLY)

## WEB_APP Appendix
### Frontend
- Framework:
- Routing strategy:
- State management:
- API client strategy:

### Backend
- Framework:
- API style:
- Auth strategy:
- Background jobs:

### DB
- Engine:
- Migrations tooling:
- Transaction strategy:

### Deployment
- Docker strategy:
- Environments:
- CI gates:

## CUSTOM_TOOL Appendix
### Ingestion
- Inputs:
- Validation:

### Processing
- Pipeline stages:
- Idempotency keys:
- Batching/backpressure:

### Outputs
- Sinks:
- Failure handling:
- Retry policy:

## NETSUITE_SUITESCRIPT_2_1 Appendix
### SDF layout
- src/FileCabinet/SuiteScripts/<feature>/*
- src/Objects/*
- deploy.xml scope rules

### Script types in use
- UE / CS / MR / RL / Scheduled details

### Governance strategy
- Pagination/search:
- Batching:
- Rescheduling:
- Caching:

### Deployment flow
- validate:
- deploy:
- rollback plan:

