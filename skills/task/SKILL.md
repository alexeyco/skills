---
name: task
description: Use when the user has a task or plan for a repository (single or umbrella) and wants it done with the right amount of rigor. Trigger on requests to implement, execute, or ship a plan, or to orchestrate work across several services.
---

# Orchestrate a task

Decide and delegate to the flow skills (`flow-grill`, `flow-execute`,
`flow-check`, `flow-ship`). Never reimplement flow mechanics here — the
gates and evidence rules live inside each flow skill, and inline imitation
skips them. Rigor matches complexity — do not over-engineer a trivial change.

## Assess

Read the task and the repo's standards (AGENTS.md / CONTRIBUTING.md). Detect
the shape:

- Normal repo: one git repository.
- Umbrella: several repos under one parent — either a root repo holding
  gitignored sub-repos (docs plus cloned services), or a set of sibling
  repos. Confirm the set with the user; documentation repos are peers.

Judge complexity by signals: files touched (1–2 vs many), exact spec vs
prose, risk (isolated additive change vs shared API, migration, public
contract).

## Propose

- Trivial (1–2 files, exact spec, low risk): skip the grill interview —
  write the minimal approved plan yourself in flow-grill's format with
  `Status: approved`; skip flow-check when Checks is empty.
- Standard / Complex: the full pipeline. Umbrella adds cross-repo ordering
  and one agent per repo other than the session's own.

Present the steps and what is skipped; the user approves the plan.

## Delegate

Run the approved steps in order, each a separate skill invocation by its
exact name. Never reproduce a flow skill's mechanics inline — a paraphrase
from memory drifts from the gated process; if a skill is not installed,
stop and report to the user.

- Normal: flow-grill → flow-execute → flow-check → flow-ship, all in the
  main session.
- Umbrella: flow-grill in the main session (one cross-repo plan);
  flow-execute runs the session's own repo in the main session and spawns
  one herdr agent per other repo (execute + checks + commits); flow-check
  verifies the raw outputs in the main session; flow-ship pushes and opens
  a PR per repo in the main session.

Keep `./.plan.md` as the live run record. Do not push or open PRs outside
flow-ship's confirmed gates.

## Close

Report what ran, what was skipped, and why; note any friction worth fixing
next time.
