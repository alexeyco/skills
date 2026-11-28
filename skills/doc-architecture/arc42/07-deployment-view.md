# 7. Deployment View

**Output file:** `docs/architecture/07-deployment-view.md`
**Diagrams:** `docs/architecture/diagrams/deployment-<env>.md`, one per
environment. Diagram guide: SKILL.md diagram map.

Purpose: where the containers actually run — nodes, instances, ports,
networks — per environment.

## Requirements

- One diagram per environment that differs materially (dev, staging,
  prod, and any regional/on-prem variant); near-identical environments
  share a diagram with a delta table.
- Each node names: infrastructure type (VM, k8s namespace, managed
  service), the processes/containers running on it, ports and protocols
  on the edges, and instance counts (2× api, 1× worker).
- Redundancy and failover live here, never in the container diagram:
  replicas, availability zones, leader election, external LB.
- Prose covers the mapping rules: how a container in §5 becomes a
  deployment unit here (image, chart, manifest) and where those
  definitions live in the repo (`helm/`, `k8s/`, `Dockerfile`).

## Tips

- Derive from the actual manifests, not from the design doc that predates
  them; cite the manifest paths so the section can be re-verified.
- Managed services are nodes too — the database you don't operate still
  needs its placement, version, and network boundary shown.
- Secrets and connection strings: reference by name only, never by value.
- If dev and prod diverge wildly, say so explicitly; a diagram that
  quietly shows only prod is how "works on my machine" survives.
