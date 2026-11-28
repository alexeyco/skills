# C4 Component (level 3)

**Diagram file:** `docs/architecture/diagrams/component-<container>.md`
**Used by:** §5 (optional, per container).

Inside one container: the modules/components that matter.

## Requirements

- One diagram per container whose internal structure carries real meaning
  (plugin seams, layering contracts, extension points) — not for every
  container.
- Components are units a developer would name in code review, with their
  responsibility in one line; edges show the actual call/data direction.
- Keep the parent container's inbound/outbound edges visible as context
  (which components serve which container-level interface).
- 5–9 components; more means the container should have been split at
  level 2.

## Tips

- This level ages fastest — if the repo can generate it (dependency
  graphs, package layouts), link the generator instead of hand-drawing a
  snapshot that will rot.
- Skip it for small services where packages are obvious from the tree.
- Do not draw classes; that is Code level, the IDE does it better.
- A component nobody owns in §11-risk terms and nobody touches is a
  candidate for removal from the diagram and the codebase.
