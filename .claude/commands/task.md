---
description: Run the full agent pipeline (PO → BA → FE/BE/DevOps → Review → Ship → Acceptance) on a GitHub issue
argument-hint: <issue-number> [--auto]
---

Run the **Standard pipeline** from CLAUDE.md for GitHub issue **#$ARGUMENTS**.

1. `gh issue view` the issue with comments. Create `.agents/work/<n>/`. Label `status:refining`.
2. Delegate to **product-owner** (value gate). Stop if not `GO`.
3. Delegate to **business-analyst** to write `spec.md` from `.agents/templates/spec.md`.
4. Unless `--auto` was given: show me the spec summary (ACs, contract, task split) and **wait for my approval**.
5. Create the feature branch. Label `status:in-progress`.
6. Delegate **backend-engineer** and **frontend-engineer** in parallel (and **devops-engineer** if the
   spec has an INFRA block). Pass each: issue number, spec path, its file ownership, base branch.
7. Merge their branches into the feature branch; run lint, typecheck and tests. Re-delegate failures to the owner.
8. Delegate **code-reviewer**. On `CHANGES_REQUESTED`, send blocking findings to owners. Max 2 loops. Label `status:review`.
9. Delegate **devops-engineer** to push, open the PR, watch CI and the e2e/preview check.
10. Delegate **product-owner** for acceptance. Label `status:qa`.

Keep me updated with one line per phase. Finish with: PR URL, e2e result, AC table, open risks.
