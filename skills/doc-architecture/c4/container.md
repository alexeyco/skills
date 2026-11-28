# C4 Container (level 2)

**Diagram file:** `docs/architecture/diagrams/container.md`
**Used by:** §5 (mandatory).

Inside the system box: deployable applications and owned datastores.

## Requirements

- One element per deployable unit (service, SPA, CLI, job) and per owned
  datastore (database, cache, broker), each annotated with technology
  ("Spring Boot app", "PostgreSQL").
- Include the runtime boundary each element sits in only when it changes
  meaning (browser vs server); full node placement is §7's job.
- Every edge names protocol and, when meaningful, sync/async:
  `api -> db: SQL (sync)`, `api -> queue: AMQP order.created (async)`.
- The system boundary from level 1 stays visible as context edges to
  external systems.

## Tips

- "Deployable" test: separate process/image you start and stop alone. A
  library or module is not a container.
- Never show clusters, replicas, or failover here — that is
  `deployment.md` (level 4); here there is exactly one "api" box.
- 6–12 containers is normal; 25 means the system is a platform — draw one
  diagram per subsystem instead.
- Name containers by responsibility ("billing-calculator"), not by repo or
  team name — those change more often than the architecture.
