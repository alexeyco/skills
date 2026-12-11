# 3. Context & Scope

**Output file:** `docs/architecture/context-and-scope.md`

**When to add:** Always: the boundary view is the first thing an outsider needs.

Purpose: the system as a black box with every boundary — who talks to it, over
what protocol, with what data.

## Requirements

- A context table listing every interface: partner (person or system),
  input/output data, protocol/format, direction. One row per edge in the
  diagram; no diagram edge without a row and vice versa.
- Distinguish business context (domain partners) from technical context
  (infrastructure: auth, registry, mail, observability backends) — separate
  diagrams or clearly separated lanes.
- Every external system gets a one-line purpose; otherwise readers cannot judge
  whether an edge is core or incidental.

## Diagram: System Context (C4 level 1) — always

The system as one box: people and external systems it directly talks to.

- Exactly one central element: the system under documentation.
- Every person (role, not job title) and external system that crosses the
  boundary; nothing else — no containers, no databases you own.
- Each edge: direction + purpose + protocol/format, e.g.
  `Customer --> System: places orders (HTTPS)`.
- Render as Mermaid `flowchart`; keep the element count under ~12.

Tips:

- Draw from the code, not the org chart or the old slide deck: config, client
  constructors, and webhooks reveal the real edges; the "official" integration
  may be dead.
- External systems that merely observe (metrics, logs) are still edges — include
  them, annotate "telemetry".
- If you feel the urge to split the box, you are drawing level 2 — wrong
  diagram.
- Group by audience when edges crowd: customers on one side, back office and
  integrations on the other; more than ~12 elements means split business and
  technical, or per channel.

## Diagram: System Landscape — when several systems interact

The portfolio view: all systems in the domain as boxes, before zooming into one.

- One box per system (each system documented by its own arc42 document); people
  grouped by role at the top.
- Edges between systems: purpose + protocol + direction; shared infrastructure
  (enterprise bus, IdP) drawn explicitly.
- The system under documentation visually distinguished (border or emphasis).
- Only direct integrations; if two systems talk through a third, show the path,
  not a shortcut edge.

Tips:

- Use it when the context diagrams of several repos keep repeating the same
  neighbours — one landscape, then each context links back to it.
- A landscape with 30 boxes is an org chart, not an architecture: group by
  domain or bounded context and draw the domain-level edges.
- Ownership annotations (team per system) answer the "who do I call" question
  the diagram is asked.
- Keep it in the umbrella's docs, not per service, to avoid N copies drifting
  apart.
