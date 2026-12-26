---
name: prepare-pr
description: Prepare a PR for review and leave it ready for the user to merge.
disable-model-invocation: true
license: MIT
metadata:
  author: Theo Browne
  source: https://github.com/t3dotgg/tstack/tree/b4260d887cf22bd26617cdf86847138577d46414/skills/full-stop
---

# Prepare PR

Complete the task end-to-end until the PR is ready for the user to merge. Never
merge it.

Before starting and before each push, disable auto-merge and remove the PR
from any merge queue. Never enable auto-merge, queue the PR, push to the
default branch or delegate merging.

Follow the [preparation workflow](references/preparation.md). Once ready,
confirm the PR is still open, unmerged and out of the queue with auto-merge
off. Stop watching and hand it back to the user.

## WIP on pushback

If the PR is open and the user pushes back in any way (disagrees, asks for
changes, or questions the diff), mark it WIP immediately before investigating or
editing:

1. Convert to draft (`gh pr ready --undo`) and prefix the title with `WIP:`.
2. Confirm auto-merge is off and not in a merge queue. (If already merged or
   closed, stop and report immediately.)
3. Keep draft + `WIP:` while iterating or if handing back unresolved. Once
   resolved and pushed, remove `WIP:` and mark ready (`gh pr ready`) so CI and
   bots run before handoff.

## Handoff and blockers

Report: PR link, head SHA, readiness state (ready / waiting on human approval /
blocked), proof, review outcome, risks, and explicit confirmation that the PR
is open, unmerged, and whether it is draft/WIP. If blocked (cannot prove,
ambiguous goal, obsolete PR, or out-of-scope action), stop watching and ask the
user with the question tool (recommendation first).
