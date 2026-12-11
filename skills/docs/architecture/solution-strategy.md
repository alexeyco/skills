# 4. Solution Strategy

**Output file:** `docs/architecture/solution-strategy.md`

**When to add:** When several core decisions interact; one dominant decision can
live in Architectural Decisions alone.

Purpose: the handful of core decisions that shape the architecture, in prose a
non-architect can follow.

## Requirements

- One short paragraph per core decision: what was chosen, the main alternative
  rejected, the driving reason. Cover architecture style
  (monolith/services/edge), datastores, integration style (sync/async),
  deployment target, multi-tenancy model — whatever actually shapes this system.
- Reference the ADR in §9 (or its link) for each decision; §4 summarizes, it
  never re-argues in full.
- Tie back to §1: each decision should visibly serve a listed quality goal or
  constraint.

## Tips

- 3–7 decisions is the healthy range. More means you are writing §9 again; fewer
  means the strategy is really one decision plus consequences.
- The test for "core": would a new team member building an adjacent service need
  to know this? If not, it belongs deeper (a component README).
- Write the rejected alternative honestly — a strategy that names no losers
  reads as after-the-fact justification.
- If the system grew without a strategy, reconstruct one from evidence and mark
  it "as-is"; do not invent intent.
