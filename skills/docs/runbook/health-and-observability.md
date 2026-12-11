# 5. Health & Observability

**Output file:** `docs/runbook/health-and-observability.md`

Purpose: where to look to know the truth about the running service.

## Requirements

- Health endpoints table: readiness vs liveness, exact paths, what each actually
  checks (derived from code), and what a failing response means.
- Logs: format (structured/plain), key fields, where they are shipped, and one
  worked query that finds errors for a given request id.
- Metrics: the 5–10 golden signals this service exposes, with names and the
  dashboard URL; correlation-id propagation across upstreams.
- Alerts: rule file location, the alert list with severity and the runbook
  section each one points to.

## Tips

- Verify each endpoint with a real request before documenting its path; health
  handlers drift from docs constantly.
- "Where do I look" beats "what we measure": write the section as questions an
  on-call person asks ("is it slow or is it erroring?").
- A metric without an alert or a dashboard is decoration — list it under
  "available, not watched" so nobody pretends it is covered.
- Keep one canonical trace/debug recipe (request id → logs → spans) with
  copy-paste commands; it will be used in every incident.
