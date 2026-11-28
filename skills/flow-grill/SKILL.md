---
name: flow-grill
description: Use when the user has a task or plan and wants it sharpened, completed, and approved before execution. Trigger on "grill me", "sharpen/refine this plan", or a draft plan that needs approval.
---

# Grill a plan

Interview the user until the plan is complete and approved. Always in the
main session. Facts are yours; decisions are the user's.

## Plan format (single source of truth)

flow-execute, flow-check, and flow-ship read this exact shape:

    # Plan: <title>
    Status: draft | approved
    branch: <name>

    ## Checks
    - c1: <exact command> — <what it proves>

    ## Tasks
    ### t1: <title>
    files: <exact paths, comma-separated>
    checks: c1, c2        (optional; which checks prove this task)
    brief: <what to build, exact values, out of scope>

Umbrella runs add `repo: <path>` per task and optional `deps: <ids>` for
cross-repo ordering. No per-task branches, tests, or models: checks live in
Checks, the branch is plan-wide, models are the orchestrator's call.

A filled single-repo example:

    # Plan: rate-limit-auth
    Status: approved
    branch: feat/rate-limit

    ## Checks
    - c1: pytest tests/test_rate_limit.py — limiter behaves per spec

    ## Tasks
    ### t1: token bucket
    files: middleware.py, config.py
    checks: c1
    brief: Add a Redis token bucket, 60 req/min per user; 429 over limit.
      No change to the existing auth happy path.

## Facts vs decisions

- A frontier question that needs an environment fact (file existence,
  command runnability, an API's shape, RED at base): dispatch a background
  research subagent. The round does not wait — ask the independent
  questions now; only questions downstream of the lookup wait. Fold
  findings into the plan as facts with `file:line`.
- A decision (scope, trade-off, naming, what proves correctness): ask the
  user. Never answer it yourself.

## Interview in rounds

Map the plan as a design tree. Each round ask the whole frontier — every
gap whose prerequisites are settled — numbered, each with a recommended
answer worded so "yes" accepts it. Wait for the user before the next round.
Rounds end when the frontier is empty and every task passes the checklist.

## Check every task

- Brief: behavior and exact values; out of scope stated; nothing left to guess.
- Files: exact paths, no directories; modify targets exist.
- Checks: every task references at least one check. Run each new check at
  base yourself: expected RED; an already-green check is a finding —
  rewrite it. A repo with no checks at all: ask the user what proves
  correctness, then write that as a check.
- Granularity: one sequential step, sized to commit cleanly on its own.

## Approve and write

1. Present the completed plan and resolved decisions; agree the branch name.
2. Ensure `./.plan.md` is git-ignored (`git check-ignore .plan.md`; else
   append `.plan.md` to `.git/info/exclude`).
3. Write `./.plan.md` only after the user approves the exact text; set
   `Status: approved`.
4. Return control to the orchestrator (task); a direct user is told the
   next step is flow-execute.
