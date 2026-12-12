# Runbook format

Operational documentation from the code: how to configure, run, and operate the
service. No API contracts — that is the capability specification (`spec.md`).

**Output files:** `docs/runbook/index.md` plus one file per section.

## Structure

`docs/runbook/index.md` — the table of contents linking every section file. One
file per section, un-numbered:

- Overview — `overview.md`
- Configuration — `configuration.md`
- Run Locally — `run-locally.md`
- Deploy and Rollback — `deploy-and-rollback.md`
- Health and Observability — `health-and-observability.md`
- Common Failures — `common-failures.md`
- Routine Operations — `routine-operations.md`

A section is written only when the service has content for it — an omitted
section is a decision, not a gap.

## Workflow

1. Read the code first: config schema and env handling, startup scripts,
   Dockerfile, health endpoints, pipelines, alert rules. Derive every value,
   citing the source file for non-obvious ones; mark unknowns, do not invent.
2. Verify what you can run: start commands, health paths, config precedence. A
   step nobody executed is marked unverified.
3. Assess every section separately; write only the sections the service needs.
4. Follow each written section's guide in `runbook/`.

## Rules

- Every command copy-pasteable; every threshold a number.
- A section with no evidence-backed content gets an "unknown" line and a pointer
  to who can answer, not a guess.
- A section is done when every Requirement in its guide is met.
