# 8. Crosscutting Concepts

**Output file:** `docs/architecture/crosscutting-concepts.md`

**When to add:** When concepts span at least two containers — persistence, auth,
observability, messaging conventions.

Purpose: the concepts that apply across many building blocks, so each block
doesn't reinvent or contradict them.

## Requirements

- Cover only concepts that genuinely span ≥2 containers: persistence and
  migrations, authentication/authorization, error handling and retries,
  observability (logs/metrics/traces, correlation ids), configuration and
  feature flags, async messaging conventions, UI/frontend layering if any.
- Each concept: the rule, where it is enforced (middleware, base class, lint
  rule, platform), and a pointer to the code or config that proves it.
- Show at least one small diagram or table per concept when the mechanism spans
  containers (e.g. how a trace id crosses three services).

## Tips

- The enforcement pointer is the point: "all errors are wrapped with context" is
  decoration until you name the helper or lint rule that makes it true.
- Prefer 5–8 concepts over 20 — a concept that touches one container belongs in
  that container's §5 description.
- Newcomers use this section as a checklist before their first PR; write it so a
  reviewer can cite a line of it when rejecting a change.
- If two concepts contradict (e.g. "sync-first" vs the async event bus), that is
  a §9 decision — record it, don't hand-wave.
