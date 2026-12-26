---
name: council
description: Trigger this if the user talks about using the council or doing adversarial reviews.
license: MIT
metadata:
  author: Theo Browne
  source: https://github.com/t3dotgg/tstack/tree/b4260d887cf22bd26617cdf86847138577d46414/skills/council
---

# Council

Before auditing, address outstanding PR comments, fix known issues, and run
checks (skip fixes to code being replaced).

## Default models

- Latest available Claude Opus
- Latest available GPT Astra

Check the current model catalog and honor any models or versions the user
requests instead. Run one read-only delegate per model in parallel at high
reasoning effort.

For code reviews or `council N`, ask each delegate for a score out of 10. Tell
them to flag low-value or redundant tests and not deduct points for missing
permanent tests on narrow fixes or UI polish when proof is provided.

## Running rounds

- If a model runs out of tokens, keep any findings it returned and note the
  interruption in the report. Continue this round and all subsequent rounds
  with the remaining models. If none remain, stop and report an incomplete review.
- Verify findings as they arrive. Wait for all remaining delegates to finish
  the round before editing.
- Run at most 10 rounds, counting the initial review as round 1. Stop early
  when every remaining delegate meets the requested score or, if no target
  was set, is satisfied.
- Fix confirmed issues between rounds. If round 10 ends without agreement,
  stop and report the review as incomplete with final scores and any
  unresolved findings.
- Fight scope creep: never add tests or helpers just to chase nits or higher
  scores. If the PR size starts to grow meaningfully from review changes, stop
  immediately and check with the user.

## Reporting

Report all results in the thread. If a PR is open, edit the PR description (do
not post a comment) to place this table before the final attribution line:

```markdown
## Council review

Rounds: 2

|   Delegate   | Round 1 | Round 2 |
| ------------ | ------- | ------- |
| Claude Opus  | 7/10    | 9/10    |
| GPT Astra    | 8/10    | 10/10   |
```

Write `no score` if a delegate omits one; never invent a score.
