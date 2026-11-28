# C4 System Landscape

**Diagram file:** `docs/architecture/diagrams/landscape.md`
**Used by:** §3 (when several systems interact).

The portfolio view: all systems in the domain as boxes, before zooming
into one.

## Requirements

- One box per system (each system is itself documented by its own arc42
  document); people grouped by role at the top.
- Edges between systems: purpose + protocol + direction; shared
  infrastructure (enterprise bus, IdP) drawn explicitly.
- The system under documentation visually distinguished (border or
  emphasis) so readers know where they are.
- Only direct integrations; if two systems talk through a third, show the
  path, not a shortcut edge.

## Tips

- Use this when §3 context diagrams of several repos keep repeating the
  same neighbours — one landscape, then each context links back to it.
- A landscape with 30 boxes is an org chart, not an architecture: group
  by domain/bounded context and draw the domain-level edges.
- Ownership annotations (team per system) prevent the "who do I call"
  question the diagram is asked to answer.
- Keep it in the docs repo of the umbrella, not per service, to avoid
  N copies drifting apart.
