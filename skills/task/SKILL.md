---
name: task
description: Use when the user has a task or plan for a single repository and wants it done with the right amount of rigor.
---

# Orchestrate a single-repo task

Pick the minimal sufficient flow for the task and delegate to the flow
skills (`flow-grill`, `flow-execute`, `flow-complete`, `flow-review`,
`flow-ship`, `flow-reflect`). Decide and delegate; never reimplement flow
mechanics here. Rigor matches complexity — do not over-engineer a trivial
change.

## Assess

Read the task or plan and the repo's standards (AGENTS.md / CONTRIBUTING.md).
Judge complexity by signals:

- files touched (1–2 vs many), exact spec vs prose;
- dependencies between tasks (none / independent / gated);
- risk (additive isolated change vs shared API, data migration, public contract).

## Propose the flow plan

Choose a tier and say which steps run:

- Trivial (1–2 files, exact spec, low risk): one task; skip the flow-grill
  interview (write the minimal approved plan instead, see below) and skip
  flow-ship's whole-run review pass.
- Standard (several clear tasks): the pipeline in order — flow-grill →
  flow-execute → flow-complete → flow-ship, with flow-review running inside
  flow-complete per task.
- Complex (many tasks, deps, or high risk): the Standard chain plus dependent
  waves and flow-ship's whole-run review pass.

Present the tier, the steps, and what is skipped. The user approves the plan.
A skipped flow-grill still produces an approved `./.plan.md` — write the
minimal plan in the shape flow-grill defines and set `Status: approved`;
flow-execute refuses plans without it.

## Delegate

Run the approved steps in order, each as a separate skill invocation by its
exact name (`flow-grill`, `flow-execute`, `flow-complete`, `flow-ship`).
Never reproduce a flow skill's mechanics inline; if a skill is not installed,
stop and report to the user. Keep the run table; hand off between steps. Do
not merge or push outside flow-ship's confirmed gates.

## Close

Run flow-reflect at every tier. Report what ran, what was skipped, and why.
