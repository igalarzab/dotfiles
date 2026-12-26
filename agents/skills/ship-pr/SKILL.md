---
name: ship-pr
description: Finish, verify, and merge a PR once all required checks pass.
disable-model-invocation: true
license: MIT
metadata:
  author: Theo Browne
  source: https://github.com/t3dotgg/tstack/tree/b4260d887cf22bd26617cdf86847138577d46414/skills/full-send
---

# Ship PR

Complete the task end-to-end unattended, from current state to a merged PR.
Only assume this autonomy when the user explicitly invokes `ship-pr`.

Follow the [prepare-pr workflow](../prepare-pr/references/preparation.md).
If the PR is already prepared, reuse the existing proof and recheck readiness
on the current head.

## Merge and report

Once the PR meets the readiness criteria, merge the verified head using the
repository's normal method. Never use `--admin`. If the head changes, repeat
the relevant preparation checks before merging.

If the repository uses a merge queue or auto-merge, wait until GitHub confirms
the merge. Report the PR link, merge commit, verification and decisions made.

## Asking the user

If blocked (cannot prove the change, PR cannot become ready, ambiguous goal,
obsolete PR, or out-of-scope action like prod/data deletion), stop watching the
PR and use the harness question tool with the PR link, blocker, and options
(recommendation first). Decide everything else yourself and list those calls in
the final report.
