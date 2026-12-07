---
description: Board status - what is in progress, blocked, in review, and what to pick next
---

Use `gh issue list` / `gh pr list` (JSON output) to build a status report grouped by status label:
in-progress, review, qa, blocked (any `BLOCKED:` in `.agents/work/*/`), ready.
Include failing PR checks and the status of the latest `main` CI and e2e runs.
Then ask **product-owner** to recommend the next 3 issues to pick up, with one-line reasons.
Keep it under 25 lines.
