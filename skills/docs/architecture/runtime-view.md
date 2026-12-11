# 6. Runtime View

**Output file:** `docs/architecture/runtime-view.md`

**When to add:** When timing, state, or failure behaviour across blocks is worth
recording; plain request/response does not need it.

Purpose: how building blocks interact at runtime for the scenarios that matter —
timing, state, failure behaviour.

## Requirements

- 2–4 scenarios, each its own diagram plus short prose: the main request path,
  one startup/bootstrap scenario, and one failure/degradation scenario.
- Interactions are numbered; the prose explains only what the numbers cannot:
  why the step exists, what can go wrong, what guarantees hold (at-least-once,
  idempotency keys, timeouts).
- Name the concrete runtime artifacts on the arrows: process, queue topic,
  table, endpoint — enough to trace the scenario in the code.

## Diagram: Dynamic (sequence) — one per scenario

How containers/components interact over time for one scenario.

- One scenario per diagram — the happy path, a startup, or a failure case are
  three diagrams, never one.
- Participants are level-2 containers or level-3 components (consistent within a
  diagram); messages are numbered and name the concrete artifact: endpoint,
  topic, table.
- Failure and retry paths shown when they are part of the scenario: alt/opt
  blocks with the timeout and fallback behaviour.
- Render as Mermaid `sequenceDiagram` with numbered messages matching the prose.

Tips:

- Pick scenarios that cross at least three containers; a two-box call sequence
  is self-evident and documents nothing.
- Do not diagram CRUD endpoints; diagram the flows where state, retries, or
  concurrency make ordering observable.
- The on-call failure diagram is the most valuable one — write it so it can be
  read at 3 a.m.: fewer participants, explicit timeouts.
- Async edges need the durability statement: "publish (at-least-once)" vs
  "enqueue in same transaction (outbox)".
- If you need colours or lanes to survive reading, the scenario is too big —
  split it.
