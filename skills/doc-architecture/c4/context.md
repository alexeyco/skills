# C4 System Context (level 1)

**Diagram file:** `docs/architecture/diagrams/context.md`
**Used by:** §3 (mandatory), §1 (optional thumbnail).

The system as one box: people and external systems it directly talks to.

## Requirements

- Exactly one central element: the system under documentation.
- Every person (role, not job title) and external system that crosses the
  boundary; nothing else — no containers, no databases you own.
- Each edge: direction + purpose + protocol/format, e.g.
  `Customer --> System: places orders (HTTPS)`.
- Render as Mermaid `flowchart` in the diagram file; keep element count
  under ~12.

## Tips

- If you feel the urge to split the box, you are drawing level 2 — wrong
  file.
- Group by audience when edges crowd: customers on one side, back office
  and integrations on the other.
- External systems that merely observe (metrics, logs) are still edges —
  include them, annotate "telemetry".
- Re-derive from code before publishing: config keys and client
  constructors are ground truth; the old slide deck is not.
