# 7. Deployment View

**Output file:** `docs/architecture/deployment-view.md`

**When to add:** When the system deploys with non-trivial topology or differing
environments; one container everywhere can be one line in Building Blocks.

Purpose: where the containers actually run — nodes, instances, ports, networks —
per environment.

## Requirements

- One diagram per environment that differs materially (dev, staging, prod, and
  any regional/on-prem variant); near-identical environments share a diagram
  with a delta table.
- Redundancy and failover live here, never in the container diagram: replicas,
  availability zones, leader election, external LB.
- Prose covers the mapping rules: how a container in §5 becomes a deployment
  unit here (image, chart, manifest) and where those definitions live in the
  repo (`helm/`, `k8s/`, `Dockerfile`).

## Diagram: Deployment (C4 level 4) — one per materially different environment

Where containers physically/logically run: nodes, instances, networks.

- Node nesting mirrors reality: region → cluster/namespace → pod/VM → container
  process; managed services drawn as their own node type with version.
- Each container instance annotated with count ("2× api"); edges carry port and
  protocol ("443/HTTPS", "5432/TCP"); network boundaries (VPC, ingress, DMZ)
  visible as node groups.
- Instance counts and ports derived from manifests (`helm/`, `k8s/`, IaC), cited
  by path.

Tips:

- Derive from the actual manifests, not from the design doc that predates them;
  cite the manifest paths so the section can be re-verified.
- Managed services are nodes too — the database you don't operate still needs
  its placement, version, and network boundary shown.
- Dev/prod asymmetries stated in prose under the diagram, not silently omitted;
  a quiet prod-only picture is an incident waiting to happen.
- Secrets and connection strings: reference by name only, never by value.
- Re-render or re-check counts on every infra PR; a deployment diagram is a
  snapshot with an expiry date.
