---
description: Turn an idea into a refined epic + user stories on GitHub (PO + BA)
argument-hint: <idea in plain words>
---

Idea: **$ARGUMENTS**

1. Delegate to **product-owner** in backlog-creation mode: define the outcome, scope and a split into
   user stories (each ≤ 2 days). Show me the proposed epic and stories and **wait for my OK** before creating anything.
2. After my OK, the product-owner creates the epic and child issues with `gh issue create`
   (labels `type:feature`, `status:refining`, priority).
3. For the top-priority story, delegate to **business-analyst** to write a spec and mark the issue `status:ready`.
4. Report the issue numbers and the recommended order to build them.
