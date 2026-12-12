# 1. Introduction & Goals

**Output file:** `docs/architecture/introduction-and-goals.md`

**When to add:** Always: the anchor every other section links back to.

Purpose: what the system is, for whom, and which qualities matter most.

## Requirements

- 3–10 sentences describing the system's purpose and main use cases; assume the
  reader knows the domain, not this system.
- A short list of the top quality goals (3–5, no more), each measurable or
  checkable: availability target, latency budget, compliance regime, etc.
- A list of primary actors as entries (`style.md`): user roles and the systems
  this system serves, one line each.

## Tips

- Do not paste marketing copy; describe what the software does.
- A quality goal without a number or a check is a wish — either attach the
  measure or move it to §10 where you will define the scenario.
- If you cannot rank the goals, ask the owner; the ranking drives every later
  trade-off decision.
- Keep it under one page; readers skim this to decide which section they need.
