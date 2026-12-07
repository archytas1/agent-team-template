# agent-team-template

A ready-to-use **multi-agent team for Claude Code**: a product owner, a business analyst,
frontend/backend/devops engineers and a code reviewer, coordinated by your main Claude Code
session acting as orchestrator. Work flows through GitHub Issues → spec → parallel build →
review → PR → acceptance, with you approving the spec and every merge.

## What's inside

| Path | Purpose |
|---|---|
| `CLAUDE.md` | Orchestrator manual: team, pipeline, rules, Definition of Done, and the **project config block you fill in** |
| `.claude/agents/*.md` | The six specialist subagents |
| `.claude/commands/*.md` | `/refine`, `/task`, `/ship`, `/fix-ci`, `/standup` |
| `.claude/settings.json` | Permissions: no push to `main`, no force-push, no secret reads; merges/cluster changes ask first |
| `.agents/templates/spec.md` | Spec template the business analyst fills per issue |
| `.agents/work/` | Per-issue scratch (`po-brief.md`, `spec.md`, notes, review, acceptance); only `spec.md` is committed |
| `.github/` | Issue and PR templates |
| `scripts/setup-labels.sh` | Creates the status/area/type/priority labels |

## Start a new project

1. Click **Use this template** on GitHub (or `gh repo create <name> --private --template <owner>/agent-team-template --clone`).
2. Fill in the **Project config** block in `CLAUDE.md` (product, paths per agent, test/lint/typecheck
   commands, how a change is proven end-to-end). Adjust the stack hints in `.claude/agents/*.md`
   and the allow-list in `.claude/settings.json` to your tools.
3. Create the labels: `bash scripts/setup-labels.sh` (needs an authenticated `gh`).
4. Open Claude Code in the repo and run `/refine <your idea>` to get an epic and stories,
   then `/task <issue>` to build them one by one.

## How a `/task` runs

1. **Intake** and **PO value gate** — sized ≤ 2 days or split; owner-level decisions (security, cost,
   contracts) are brought to you with a recommendation.
2. **Spec** by the business analyst — Given/When/Then ACs, contract, task split with strict file ownership.
3. **Your approval** of the spec.
4. **Parallel build** — backend, frontend and devops agents in separate git worktrees.
5. **Integrate**, run lint/typecheck/tests, run CI on the branch.
6. **Code review** — up to two fix loops, then escalation to you.
7. **PR** with CI evidence, **PO acceptance** against every AC, then **you merge**.

## Lessons baked in

- Specs are verified against real code and library source, not assumed.
- Partial deliveries use `Refs #n`, not `Closes #n` (and the PR's closing references are checked).
- Workers record deviations in the spec; the orchestrator resolves the predictable merge conflict there.
- Tests that need infrastructure skip locally but fail under `CI=true`, so CI can't pass by skipping.
- Every third-party action, image and binary is pinned and re-verified before use.
- "Passes locally" and "proven in CI" are reported as different things.
