# C4 Deployment (level 4)

**Diagram file:** `docs/architecture/diagrams/deployment-<env>.md`
**Used by:** §7 (one file per environment).

Where containers physically/logically run: nodes, instances, networks.

## Requirements

- One diagram per materially different environment (dev, staging, prod,
  regional/on-prem variants).
- Node nesting mirrors reality: region → cluster/namespace → pod/VM →
  container process; managed services drawn as their own node type with
  version.
- Each container instance annotated with count ("2× api"); edges carry
  port and protocol ("443/HTTPS", "5432/TCP"); network boundaries
  (VPC, ingress, DMZ) visible as node groups.
- Instance counts and ports derived from manifests (`helm/`, `k8s/`,
  IaC), cited by path.

## Tips

- This is the level where redundancy and failover belong — if the
  container diagram (level 2) started showing "3× replicas", move it here.
- Dev/prod asymmetries stated in prose under the diagram, not silently
  omitted; a quiet prod-only picture is an incident waiting to happen.
- Secrets: node labels reference names only, never values.
- Re-render or re-check counts on every infra PR; a deployment diagram is
  a snapshot with an expiry date.
