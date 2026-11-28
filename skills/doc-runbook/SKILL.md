---
name: doc-runbook
description: Use when the user wants to create or update a service runbook (configuration, launch, operations) from its code. Trigger on requests for a runbook, ops doc, or on-call guide.
---

# Write a service runbook

Operational documentation from the code: how to configure, run, and
operate the service. No API contracts (that is `doc-spec`). Each section
has its own guide file with requirements, tips, and the exact output
path — read the guide before writing that piece.

## Workflow

1. Read the code first: config schema and env handling, startup scripts,
   Dockerfile, health endpoints, pipelines, alert rules. Derive every
   value; cite the source file for non-obvious ones; mark unknowns, do
   not invent.
2. Verify what you can run: start commands, health paths, config
   precedence. A step nobody executed is a hypothesis — say so or test it.
3. Walk sections 1→7 in order, following each guide.
4. Present the full runbook for approval before writing any file.

## Section map

| § | Section | Guide | Output file |
|---|---------|-------|-------------|
| 1 | Overview | `sections/01-overview.md` | `docs/01-overview.md` |
| 2 | Configuration | `sections/02-configuration.md` | `docs/02-configuration.md` |
| 3 | Run Locally | `sections/03-run-locally.md` | `docs/03-run-locally.md` |
| 4 | Deploy & Rollback | `sections/04-deploy-and-rollback.md` | `docs/04-deploy-and-rollback.md` |
| 5 | Health & Observability | `sections/05-health-and-observability.md` | `docs/05-health-and-observability.md` |
| 6 | Common Failures | `sections/06-common-failures.md` | `docs/06-common-failures.md` |
| 7 | Routine Operations | `sections/07-routine-operations.md` | `docs/07-routine-operations.md` |

## Output structure

    docs/
      01-overview.md
      02-configuration.md
      03-run-locally.md
      04-deploy-and-rollback.md
      05-health-and-observability.md
      06-common-failures.md
      07-routine-operations.md

## Rules

- Secrets by name and location only, never by value.
- Every command copy-pasteable; every threshold a number.
- A section with no evidence-backed content gets an "unknown" line and a
  pointer to who can answer, not a guess.
