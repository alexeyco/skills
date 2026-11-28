# 5. Building Block View

**Output file:** `docs/architecture/05-building-block-view.md`
**Diagrams:** `docs/architecture/diagrams/container.md` (level 2, mandatory);
`diagrams/component-<container>.md` (level 3, optional) → `c4/container.md`,
`c4/component.md`.

Purpose: the white-box decomposition — what the system consists of and how
the pieces talk.

## Requirements

- Level 1: a one-paragraph restatement of §3 (the system as a single box).
- Level 2: the Container diagram is mandatory — every deployable
  application and every datastore the system owns, with technology and a
  one-line responsibility; each edge names protocol and direction.
- Level 3: per-container component diagrams only where the container's
  internal structure carries real meaning (plugin seams, module boundaries,
  layering contracts).
- Prose accompanies every diagram: a block is not "documented" by a box
  alone; each gets 2–4 sentences.

## Tips

- One container per deployable unit: if two "containers" always ship and
  scale together, they are one.
- Shared infrastructure (database cluster, broker) that the system does not
  own belongs to §3 context, not here; own the schema, not the server.
- Level 3 ages fastest: prefer deriving it from code (package layout,
  dependency graphs) and link the generator instead of hand-drawing.
- A block with no inbound or outbound edge in the diagram is either missing
  an edge or doesn't exist — fix one of the two before publishing.
