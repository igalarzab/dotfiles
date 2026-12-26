---
name: file-pr
description: File a concise pull request. Use when the user asks to file, open, or create a PR.
license: MIT
metadata:
  author: Theo Browne
  source: https://github.com/t3dotgg/tstack/tree/b4260d887cf22bd26617cdf86847138577d46414/skills/file-pr
---

# File PR

Before filing, check whether a PR for this branch already exists. Review the
diff locally against the base branch (usually `origin/main`) to make sure its
contents match the goal. When revising an existing PR, update only the
requested fields. If asked for wording alone, return the text without publishing.

Always follow the repository's PR template and contribution guidelines.
These take precedence over the suggested structure below.

Write for a reviewer who has no conversation history. Describe the final
implementation, link related issues, and update the title and description
when the scope changes.

PR titles usually become commit messages, so follow the repository's title
conventions. Look at recently merged PRs and Git history for examples. Prefer a
concise, human-readable title that explains why the change matters:

BAD

> ❌ perf(server): negotiate permessage-deflate on the websocket

GOOD

> ✅ perf(server): cut websocket frame size by 70%+ with gzipping

Open the description with a simple explanation of the problem based on the
user's original prompt, then briefly explain the solution. Do not lead with an
implementation inventory:

BAD

> ❌ Removed implicit workspace carry-over from every "new thread" entry point (cmd+n / cmd+shift+o, sidebar v1/v2 buttons, command palette). New threads inherit only the project from context; branch, worktree, and env mode always come from the configured defaults. Deleted buildContextualThreadOptions, startNewThreadInProjectFromContext, and the v1 sidebar's seed-context machinery.

GOOD

> ✅ My "new worktree" default was ignored when starting new threads on existing worktrees. Super unintuitive. Now your preferences always apply.

## Interface changes

When the change affects a contract that callers or users depend on, include
an "Interface changes" section. State breaking changes early and explain
how callers must adapt.

- For API endpoints, include the HTTP method, path, request and response
  schemas, and changes to authentication, status codes or error responses.
  Include field types, optionality, defaults and constraints where relevant.
- For CLI commands, exported functions or types, events and configuration,
  show the affected signature, syntax or schema and an example of use.
- For changed or removed interfaces, show the previous contract alongside
  the new one when it helps callers migrate.

Derive these details from the implementation. Flag any uncertainty.

## Review focus

When useful, point reviewers to specific risks, uncertain behavior and
code that deserves a close look. Identify mechanical changes that are
safe to skim when they would otherwise obscure the important parts.

Explain implementation decisions only when they help assess a tradeoff.
Skip investigation history, commit logs and file-by-file summaries.

## Verification

Include a brief Verification section with checks actually run, their
results and relevant gaps. Show concrete evidence such as reproduction
steps, command output or scenario results.

For visual changes, include screenshots or a short recording, with
before-and-after views when useful.

When no permanent test cleared the repo's bar, write `Tests kept: none`
and show the proof instead.

## Rollout and follow-ups

When applicable, document deployment order, migrations, feature flags,
backfills, rollback limitations and deliberate follow-ups. Link related
issues.

Omit sections that add no useful information.

## Attribution and submission

End the description with the model name and harness that made the changes, for
example `Created with <model> in <harness>.` Include subagent models that wrote
part of the change. Use the human-readable model name reported by the harness,
runtime info, or model catalog rather than a raw slug. Treat models reported by
the harness as public by default; do not omit or replace a known model name
because it is newer than your training cutoff or unfamiliar. Use the harness
name alone only when the harness does not expose a model identity, and never
substitute another model's name.

Before submission, check the title, description, quotes, and attachments for
secrets and private details.

When creating a PR, open it ready for review unless the user requests a draft.

Do not post a follow-up PR comment unless it serves the user's request. When a
comment is needed, use the `leave-pr-comment` skill.
