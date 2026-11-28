# 6. Runtime View

**Output file:** `docs/architecture/06-runtime-view.md`
**Diagrams:** `docs/architecture/diagrams/dynamic-<scenario>.md`, one per
scenario. Diagram guide: SKILL.md diagram map.

Purpose: how building blocks interact at runtime for the scenarios that
matter — timing, state, failure behaviour.

## Requirements

- 2–4 scenarios, each its own diagram plus short prose: the main request
  path, one startup/bootstrap scenario, and one failure/degradation
  scenario.
- Interactions are numbered; the prose explains only what the numbers
  cannot: why the step exists, what can go wrong, what guarantees hold
  (at-least-once, idempotency keys, timeouts).
- Name the concrete runtime artifacts on the arrows: process, queue topic,
  table, endpoint — enough to trace the scenario in the code.

## Tips

- Pick scenarios that cross at least three containers; a two-box call
  sequence is self-evident and documents nothing.
- The failure scenario is the one readers re-read during incidents — give it
  the same care as the happy path.
- Do not diagram CRUD endpoints; diagram the flows where state, retries, or
  concurrency make ordering observable.
- If a scenario needs a swimlane to stay readable, the containers are
  probably too coarse — consider splitting one in §5 first.
