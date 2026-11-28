# C4 Dynamic (sequence)

**Diagram file:** `docs/architecture/diagrams/dynamic-<scenario>.md`
**Used by:** §6 (one file per scenario).

How containers/components interact over time for one scenario.

## Requirements

- One scenario per diagram — the happy path, a startup, or a failure case
  are three diagrams, never one.
- Participants are level-2 containers or level-3 components (be
  consistent within a diagram); messages are numbered and name the
  concrete artifact: endpoint, topic, table.
- Failure and retry paths shown when they are part of the scenario:
  alt/opt blocks with the timeout and fallback behaviour.
- Render as Mermaid `sequenceDiagram` with numbered messages matching the
  prose in §6.

## Tips

- Choose scenarios where ordering, retries, or concurrency are observable;
  a two-box CRUD call teaches nothing.
- The on-call failure diagram is the most valuable file in the repo —
  write it so it can be read at 3 a.m.: fewer participants, explicit
  timeouts.
- Async edges need the durability statement: "publish (at-least-once)"
  vs "enqueue in same transaction (outbox)".
- If you need colours or lanes to survive reading, the scenario is too
  big — split it.
