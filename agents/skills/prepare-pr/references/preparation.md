# Prepare a pull request

You may commit, push and rebase the task branch. After a rebase, use
`--force-with-lease` when needed. Run the checks and direct tests the change
requires without asking first. Follow the repository's testing conventions.

1. **Finish the change:** Create a branch if on the default branch. Make the
   smallest change that solves the goal. Rebase onto the latest default branch.
2. **Prove it:** Verify every change directly (repro before/after, repo checks,
   or running the app for UI/runtime work). Delete temporary repro tests unless
   they clear the repo's testing bar.
3. **Open the PR:** Follow the `file-pr` skill.
4. **Monitor the PR:** Follow `babysit-pr` through CI and review. Verify fixes
   before pushing. Stop before merging and leave that decision to the calling skill.

## Readiness

Check the latest head on GitHub. The PR is ready when all of the following hold.

- The PR is open, out of draft, up to date with its base and mergeable.
- Verification covers the current diff and required checks pass.
- Required review bots have finished. Fix valid findings and explain dismissals.
- Required approvals are in place and no human review still requests changes.

If the branch is behind or conflicts with its base, rebase and verify again.
Recheck readiness whenever the head changes.
