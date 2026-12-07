---
description: Cut a release - tag, publish artifacts and (if the project deploys) promote to production (DevOps, with approval gate)
argument-hint: [version e.g. v0.2.0]
---

Delegate to **devops-engineer** to prepare a release for version: $ARGUMENTS (propose the next semver if empty).

1. List what changed since the last tag (`git log`, merged PRs, API/schema changes, new config values, permission changes, migrations).
2. Confirm `main` CI and the end-to-end/preview check (`PREVIEW_ENV` in CLAUDE.md) are green on the commit to be released.
3. Flag breaking changes: API or schema changes, removed config, wider permissions, irreversible migrations.
4. Show me the release notes, the exact tag and artifact versions, and the rollback plan, then **ask for my explicit "yes"**.
5. Only after "yes": create the tag and GitHub release, let the release workflow publish/deploy, verify the
   published artifacts or deployment health, and report the result. If unhealthy, propose an immediate rollback.
