# 5. Building Block View

**Output file:** `docs/architecture/building-block-view.md`

**When to add:** Always: the Container diagram is mandatory.

Purpose: the white-box decomposition — what the system consists of and how the
pieces talk.

## Requirements

- Level 1: a one-paragraph restatement of §3 (the system as a single box).
- Prose accompanies every diagram: a block is not "documented" by a box alone;
  each gets 2–4 sentences.

## Diagram: Container (C4 level 2) — always

Inside the system box: deployable applications and owned datastores.

- One element per deployable unit (service, SPA, CLI, job) and per owned
  datastore (database, cache, broker), each annotated with technology ("Spring
  Boot app", "PostgreSQL").
- Every edge names protocol and, when meaningful, sync/async:
  `api -> db: SQL (sync)`, `api -> queue: AMQP order.created (async)`.
- Include the runtime boundary each element sits in only when it changes meaning
  (browser vs server); full node placement is §7's job.
- The system boundary from level 1 stays visible as context edges to external
  systems.

Tips:

- "Deployable" test: separate process/image you start and stop alone. A library
  or module is not a container; two "containers" that always ship and scale
  together are one.
- Never show clusters, replicas, or failover here — that is the Deployment
  diagram; here there is exactly one "api" box.
- Shared infrastructure the system does not own belongs to §3 context, not here;
  own the schema, not the server.
- 6–12 containers is normal; 25 means the system is a platform — draw one
  diagram per subsystem instead.
- Name containers by responsibility ("billing-calculator"), not by repo or team
  name — those change more often than the architecture.
- A block with no inbound or outbound edge is either missing an edge or doesn't
  exist — fix one of the two before publishing.

## Diagram: Component (C4 level 3) — per container, where internals matter

Inside one container: the modules/components that matter.

- One diagram per container whose internal structure carries real meaning
  (plugin seams, layering contracts, extension points) — not for every
  container.
- Components are units a developer would name in code review, with their
  responsibility in one line; edges show the actual call/data direction.
- Keep the parent container's inbound/outbound edges visible as context (which
  components serve which container-level interface).
- 5–9 components; more means the container should have been split at level 2.

Tips:

- This level ages fastest — if the repo can generate it (dependency graphs,
  package layouts), link the generator instead of hand-drawing a snapshot that
  will rot.
- Skip it for small services where packages are obvious from the tree; do not
  draw classes — that is Code level, the IDE does it better.
- A component nobody owns in §11-risk terms and nobody touches is a candidate
  for removal from the diagram and the codebase.
