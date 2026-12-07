# Spec — #<issue> <title>

Status: DRAFT | APPROVED  ·  Owner: business-analyst  ·  Base branch: main

## 1. Problem & outcome
<from po-brief.md — one paragraph>

## 2. Acceptance criteria
- **AC-1** Given … When … Then …
- **AC-2** Given … When … Then …   (include error / empty / auth cases)

## 3. API contract
```
METHOD /path
Request:  { ... }
200:      { ... }
4xx/5xx:  { "error": { "code": "...", "message": "..." } }
Auth: <who can call it>
```
Contract/types file (owned by backend): `<path>`

## 4. Data changes
| Table | Change | Backward-compatible? | Migration/backfill |
|---|---|---|---|

## 5. UI
Screens/components: …  States: loading / empty / error / success / disabled. A11y notes: …

## 6. Task split (no file in two blocks)
### BACKEND — owner: backend-engineer
Files: `…` · ACs: … · Depends on: —
### FRONTEND — owner: frontend-engineer
Files: `…` · ACs: … · Depends on: contract file (mock until merged)
### INFRA — owner: devops-engineer
Files: `…` · New config values / schema fields: `…` · Permission changes: … · E2E fixtures: …

## 7. Test plan
| AC | Unit | Integration | E2E |
|---|---|---|---|

## 8. Risks & rollout
Feature flag? Migration order? Rollback plan?

## 9. Open questions
- …

## 10. Deviations (appended by workers during build/review)
- …
