---
name: flow-execute
description: Use when the user asks to execute an approved task plan.
---

# Execute a plan

Do the tasks, commit each, mark them in the plan. No worktrees.

## Gates

- The plan must carry `Status: approved` — stamped by flow-grill, or by
  task when the user approved skipping the interview. Never stamp it
  yourself. A raw draft → refuse and point to flow-grill.
- Read `./.plan.md` in the shape flow-grill defines; its Plan format
  section is the single source of truth. Deviation → refuse, point to grill.

## Normal repo — main session

Work tasks in plan order. Per task:

1. Edit only the task's `files`.
2. Run the task's `checks` yourself; read full output. Green required.
3. Dirty-set gate: `git status --short` must equal the task's files. Any
   other modified file → stop, report the breach, ask the user (revert it,
   move it to a new task, or expand the row).
4. `git add <files>` and `git commit -m "<id>: <title>"`. Mark the task done
   in `./.plan.md`.

## Umbrella — one agent per repo

task spawns a sibling herdr workspace per ready repo
(`herdr workspace create --cwd <repo> --label <run>-<repo> --no-focus`) and
starts one opencode agent in it. Repos are disjoint; no worktrees.

Model selection: the opencode TUI takes no `--model` flag; the model comes
from a project `opencode.json` in the workspace cwd. Write an untracked
`<repo>/opencode.json` with `{"model": "<provider/model>"}`; when the repo
has a git remote, add `permissions` deny rules (push, merge, destructive
shell) to the same file — `--auto` is prompt-level isolation, not a sandbox.
If the repo already tracks `opencode.json`, do not clobber it: report and
fall back to the session default. The agent runs the normal-repo loop inside
its repo — execute, checks, commits — and reports.

- Dirty-set: the untracked `opencode.json` is allowed alongside the task
  files; delete it before closing the workspace.
- Cross-repo order: a consumer repo starts only after its provider's agent
  reports committed and checks green; the consumer bases on the provider's
  local branch tip.
- Evidence: read each agent's raw check output (`herdr agent read`), not
  its summary. Red → stop that repo and report.
- Close each finished workspace (`herdr workspace close`) after deleting its
  `opencode.json`.

## Return

Report per task: commit SHA and check results. Hand to flow-check. Return
control to task; a direct user is told the next step is flow-check.
