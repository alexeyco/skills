# Changelog

## 0.2.0

### Changed

- Simplified the flow to four stages: `flow-grill` → `flow-execute` →
  `flow-check` → `flow-ship`. `task` is the only orchestrator and now handles
  both single repos and umbrellas.
- `flow-grill` writes a lean plan (checks plus tasks, no per-task branches,
  tests, or models) and researches environment facts via background subagents
  while the interview continues.
- `flow-execute` commits per task with a dirty-set gate and marks the plan;
  umbrellas run one herdr agent per repo (no worktrees). `flow-check` runs the
  plan's checks; `flow-ship` pushes and opens the PR with confirmed gates.

### Removed

- `crosstask` (folded into `task`), `flow-complete`, `flow-review`, and
  `flow-reflect`.

## 0.1.0

### Added

- Initial release of the skill family: `task` and `crosstask` orchestrators,
  the `flow-grill`, `flow-execute`, `flow-complete`, `flow-review`,
  `flow-ship`, and `flow-reflect` flow skills, and the `doc-spec`,
  `doc-architecture`, and `doc-runbook` documentation skills.
- Repository documentation: `README.md` with install and skill overview,
  `CONTRIBUTING.md`, and `AGENTS.md` guide for contributors and agents.
