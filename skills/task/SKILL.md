---
name: task
description: Use when the user has a task or plan for a repository (single or umbrella) and wants it done with the right amount of rigor.
---

# Orchestrate a task

Decide and delegate to the flow skills (`flow-grill`, `flow-execute`,
`flow-check`, `flow-ship`). Never reimplement flow mechanics here. Rigor
matches complexity — do not over-engineer a trivial change.

## Assess

Read the task and the repo's standards (AGENTS.md / CONTRIBUTING.md). Detect
the shape:

- Normal repo: one git repository.
- Umbrella: a root holding several sub-repositories (docs plus services).
  Confirm the set with the user; documentation repos are peers.

Judge complexity by signals: files touched (1–2 vs many), exact spec vs
prose, risk (isolated additive change vs shared API, migration, public
contract).

## Propose

- Trivial (1–2 files, exact spec, low risk): skip the grill interview —
  write the minimal approved plan yourself in flow-grill's format with
  `Status: approved`; skip flow-check when Checks is empty.
- Standard / Complex: the full pipeline. Umbrella adds one agent per repo
  and cross-repo ordering.

Present the steps and what is skipped; the user approves the plan.

## Delegate

Run the approved steps in order, each a separate skill invocation by its
exact name. Never reproduce a flow skill's mechanics inline; if a skill is
not installed, stop and report to the user.

- Normal: flow-grill → flow-execute → flow-check → flow-ship, all in this
  session.
- Umbrella: flow-grill here (one cross-repo plan); flow-execute spawns one
  herdr agent per repo (execute + checks + commits); flow-check verifies the
  raw outputs here; flow-ship pushes and opens a PR per repo here.

Keep `./.plan.md` as the live run record. Do not push or open PRs outside
flow-ship's confirmed gates.

## Close

Report what ran, what was skipped, and why; note any friction worth fixing
next time.
