---
name: flow-execute
description: Use when the user asks to execute an approved task plan. Trigger on "execute/run/launch the plan" once it is approved.
---

# Execute a plan

Do the tasks, commit each, mark them in the plan. No worktrees.

## Gates

- The plan must carry `Status: approved` — stamped by flow-grill, or by
  task when the user approved skipping the interview. Never stamp it
  yourself: the stamp records the user's approval, not yours. A raw draft →
  refuse and point to flow-grill.
- Read `./.plan.md` in the shape flow-grill defines; its Plan format
  section is the single source of truth. Deviation → refuse, point to grill.
- Umbrella execution runs inside herdr: `test "${HERDR_ENV:-}" = 1`. If
  unset, say you are outside herdr and stop.

## Normal repo — main session

Work tasks in plan order. Per task:

1. Edit only the task's `files`.
2. Run the task's `checks` yourself; read full output. Green required.
3. Dirty-set gate: `git status --short` must equal the task's files. Any
   other modified file → stop, report the breach, ask the user (revert it,
   move it to a new task, or expand the row).
4. `git add <files>` and `git commit -m "<id>: <title>"`. Mark the task done
   in `./.plan.md`.

## Umbrella — local root, agents for the rest

An umbrella is either a root repo holding gitignored sub-repos (docs plus
cloned services) or a set of sibling repos under one parent. Discover the
repos by scanning for nested `.git` directories: the root's `.gitignore`
hides cloned services, so `git -C <root>` alone will not list them.

Split by where the session lives:

- The repo the orchestrator session runs in (the root, when it is a repo)
  executes locally via the normal-repo loop above — main session, no agent.
- Every other repo gets one opencode agent in its own herdr workspace:
  `herdr workspace create --cwd <repo> --label <run-id>/<repo> --no-focus`.
  The `<run-id>/` prefix groups the run's workspaces in the sidebar. Repos
  are disjoint; no worktrees.

Model selection (delegated repos only): the opencode TUI takes no `--model`
flag; the model comes from a project `opencode.json` in the workspace cwd.
Write an untracked `<repo>/opencode.json` with `{"model": "<provider/model>"}`;
when the repo has a git remote, add `permissions` deny rules (push, merge,
destructive shell) to the same file — `--auto` is prompt-level isolation, not
a sandbox. If the repo already tracks `opencode.json`, do not clobber it:
report and fall back to the session default. The agent runs the normal-repo
loop inside its repo — execute, checks, commits — and reports.

- Dirty-set: the untracked `opencode.json` is allowed alongside the task
  files; delete it before closing the workspace.
- Cross-repo order: a consumer starts only after its provider reports
  committed and checks green — whether the provider ran locally or in an
  agent; the consumer bases on the provider's local branch tip.
- Evidence: read each agent's raw check output (`herdr agent read`), not its
  summary; for the local root, read your own command output. Red → stop that
  repo and report.
- Close each finished workspace (`herdr workspace close`) after deleting its
  `opencode.json`. The local root needs no workspace.

## Return

Report per task: commit SHA and check results. Hand to flow-check. Return
control to task; a direct user is told the next step is flow-check.
