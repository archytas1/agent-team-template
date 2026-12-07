#!/usr/bin/env bash
# Create the agent-team label set in a GitHub repo (idempotent; existing labels are left as they are).
# Usage: scripts/setup-labels.sh [owner/repo]   (defaults to the repo of the current directory)
set -euo pipefail

repo_args=()
if [ "${1:-}" != "" ]; then repo_args=(--repo "$1"); fi

existing="$(gh label list "${repo_args[@]}" --limit 500 --json name --jq '.[].name')"

create() { # name color description
  if grep -qxF -- "$1" <<<"$existing"; then
    echo "exists: $1"
  else
    gh label create "$1" --color "$2" --description "$3" "${repo_args[@]}" >/dev/null && echo "created: $1"
  fi
}

# Status (state machine)
create "status:triage"      "ededed" "New / needs a decision"
create "status:refining"    "c5def5" "PO gate and spec in progress"
create "status:ready"       "0e8a16" "Spec approved, ready to build"
create "status:in-progress" "fbca04" "Being built"
create "status:review"      "1d76db" "In code review"
create "status:qa"          "5319e7" "Accepted by PO, waiting for merge"
create "status:done"        "0b6623" "Merged"

# Area
create "area:frontend" "bfd4f2" "Frontend paths"
create "area:backend"  "d4c5f9" "Backend paths"
create "area:infra"    "f9d0c4" "CI, build, deploy, e2e"

# Type
create "type:feature" "a2eeef" "New capability"
create "type:bug"     "d73a4a" "Something is broken"
create "type:chore"   "cfd3d7" "Maintenance"
create "type:spike"   "fef2c0" "Time-boxed research"
create "type:epic"    "3e4b9e" "Groups stories"

# Priority
create "priority:p0" "b60205" "Must have now"
create "priority:p1" "d93f0b" "Next"
create "priority:p2" "fbca04" "Later"
create "priority:p3" "c2e0c6" "Nice to have"
