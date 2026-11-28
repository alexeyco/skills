---
name: flow-ship
description: Use when the user asks to merge or push a completed run.
---

# Ship a completed run

Merge task branches into the run branch (the caller's current branch), one
human confirmation per task, then push once. Inputs are committed task
branches produced by flow-complete: ship creates no task commits — its only
commits are the merge commits from the merges below — and never commits
pending work on anyone's behalf. Never force, never merge without
confirmation. Confirmation comes from the human directly in this session;
relayed or third-party approval does not count. No deadline or authority
waives a gate.

## Prepare

1. Read `./.plan.md` and the run table: run branch, task ids, branches, base
   SHA, commit SHAs, review outcomes. Skip tasks without a commit and every
   task that depends on a skipped task; report them.
2. Order tasks topologically: dependencies before dependents.
3. Confirm the target: the caller must be on the run branch from the run
   table. Show the current branch; if it differs, stop and ask the user to
   switch — do not switch yourself. The caller tree must be clean
   (`git status --short` empty); dirty → stop and hand back to
   flow-complete to commit or stash.

## Per task, in order

1. Present the card: `git diff <base>..<branch> --stat`; the test command with
   its result before (base) and after (merged); review findings or CLEAN;
   blast radius (one word + who breaks if wrong); door — one-way = destructive
   or hard-to-reverse (data migration, public API removal, published artifact),
   else two-way.
2. Ask for explicit confirmation of this exact merge. No answer → stop.
3. `git merge --no-edit <branch>` (fast-forward when possible).
4. Re-run the task's test command on the merged tree; read the full output.
   Red → stop everything; branches and worktrees stay in place; report.
5. Record the merge and continue.

## Whole-run gate

After the last merge, run the repo's full test command (documented in
AGENTS.md / CONTRIBUTING.md, else ask) once on the merged tree. Do not push
until the full suite completes green; red → stop before push. Then offer one
whole-run review pass: a fresh read-only reviewer over `run-base..merged-tip`
on the most capable model (reuse flow-review machinery); findings go to
the user, one fix wave max.

## Push

Show `git log --oneline <run-base>..HEAD` (the base SHA recorded by
flow-execute) and the exact refspec, ask for a
separate explicit confirmation, then `git push origin <current-branch>`. No
origin → report and skip. Push rejected → report the divergence and
investigate; never force, never auto-rebase.

## Integrate the run branch

After push, confirm the run branch's fork point, then offer: open a PR against
the confirmed base (`gh pr create`, report the URL) or keep the branch as-is.
Fill the PR body from this template — no extra sections, no boilerplate:

    - <what changed and why — plain bullets, 2–5 lines, no heading; for
      multi-task runs one bullet per shipped task: `<id>: <title> — <commit>`>

    ## Evidence
    - [x] `<task test command>` — red at base, green after merge
    - [x] `<full-run suite command>` — green on the merged branch
    - [ ] <check not run or failed — which, and why>

Check a box only when the command was actually run and passed; never
pre-check. Title: one line naming the change; the body carries the detail.

### Slop pass (built-in, up to 3 rounds)

Before creating the PR, sweep the draft body:

1. Hunt slop line by line: filler adjectives ("robust", "seamless",
   "properly"), restating what the diff already shows, hedges ("should
   work", "hopefully"), marketing tone, bullets that only echo the
   heading, padding between sections.
2. Delete or rewrite every hit into a factual line: commands, results,
   SHAs, names — no adjectives, one idea per bullet.
3. Verify the Markdown: body opens with the summary list, headings start
   at `##` with no skipped levels, lists consistent, commands and paths in
   backticks, fences closed, links render, checkboxes well-formed
   (`- [ ]` / `- [x]`).
4. If anything changed, run the pass again; stop when a full round finds
   nothing, at 3 rounds max.

The final body must be short, on-point, and easy to skim: every line
carries information a reviewer cannot get faster from the diff itself.

## Clean up

When ship finishes its pass (not stopped early), delete `./.plan.md`. Deletion
is mandatory. A ship that stopped early leaves the plan in place for resume.

Report the merged tasks, skipped tasks, and the push result. If the user
invoked flow-ship directly, offer flow-reflect for the session retrospective;
if an orchestrator (task or crosstask) delegated this step, return control
to it.