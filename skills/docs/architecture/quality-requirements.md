# 10. Quality Requirements

**Output file:** `docs/architecture/quality-requirements.md`

**When to add:** When Introduction and Goals lists quality goals that have
measurable scenarios with a verification method.

Purpose: measurable quality scenarios that §1 goals become testable.

## Requirements

- A quality tree — a nested list, quality attribute then scenario entries
  (`style.md`) — covering the §1 goals plus any operational qualities discovered
  while writing §5–§8.
- Each requirement as a scenario: stimulus → artifact → response, with numbers.
  "When a p95 request exceeds 300 ms (stimulus) at the api container (artifact),
  the caller degrades to cache within 1 s (response)".
- For every scenario name the verification method: test, load experiment,
  dashboard, chaos drill, review. No method → it is a wish, drop or fix it.

## Tips

- Usability, security, and compliance belong here too, not just performance —
  one template for all: stimulus/response/measure.
- Keep §1 and §10 in sync explicitly: §1 is the shortlist, §10 the full
  register; a goal in §1 with no scenario here is a gap.
- 15–30 scenarios is a working size; beyond that group by quality attribute and
  prune what nobody has measured or will measure.
- Prefer requirements phrased for on-call: "restart under 30 s" beats "high
  resilience" — future readers diagnose with this section.
