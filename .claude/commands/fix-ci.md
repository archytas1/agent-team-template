---
description: Diagnose and fix a failing GitHub Actions run (CI or e2e/preview)
argument-hint: [pr-number | run-id]
---

Target: $ARGUMENTS (if empty, use the current branch's latest run).

1. Delegate to **devops-engineer** to find the root cause from `gh run view --log-failed` and the uploaded e2e/preview diagnostics artifacts.
2. If it is infra/config, devops-engineer fixes it. If it is code, re-delegate to the owning
   **frontend-engineer** or **backend-engineer** with the exact error and file.
3. Re-run checks until green, then summarize cause → fix in a PR comment.
