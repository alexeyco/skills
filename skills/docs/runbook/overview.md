# 1. Overview

**Output file:** `docs/runbook/overview.md`

Purpose: the five lines an on-call reader needs before touching anything.

## Requirements

- Service identity: name, one-sentence responsibility, repo path, owning team
  and escalation contact.
- Runtime facts: language/runtime version, process count, ports, and where it
  deploys (cluster/region or VM class).
- Criticality and SLO: tier, availability target, and which upstream consumers
  break if it dies.
- Links: architecture doc, specs, dashboards, alert rules.

## Tips

- Write for a reader at 3 a.m. who has never seen this service: no in-jokes, no
  "as you know".
- Derive every line from code or manifests (Dockerfile, deploy specs, health
  config); cite the source file for non-obvious values.
- If the owner or SLO is unknown, mark it unknown — a guessed contact is worse
  than none.
