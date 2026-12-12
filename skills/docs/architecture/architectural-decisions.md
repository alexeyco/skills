# 9. Architectural Decisions

**Output file:** `docs/architecture/architectural-decisions.md`

**When to add:** When the system has made decisions it must not silently
re-litigate; seed `docs/adr/` and index them here.

Purpose: the decision record trail — what was decided, why, what it cost.

## Requirements

- A list of every ADR as an entry (`style.md`), in number order: the linked
  title in bold, then status (accepted / superseded / deprecated) and date. Full
  ADR text lives in `docs/adr/`; this section is the index.
- If `docs/adr/` does not exist, seed it: one file `NNNN-<slug>.md` per decision
  with Context / Decision / Status / Consequences, and link from here.
- Superseded decisions stay listed with a pointer to the superseder — readers
  must be able to trace why the old answer stopped being true.

## Tips

- Consequences are the honest part: list what got harder, not just enabled. An
  ADR with only benefits will be re-debated in six months.
- Link every ADR referenced from §4 and §8 so the three views agree; a decision
  cited in prose but missing from the index is a finding.
- Keep titles verb-first and specific ("Use outbox pattern for order events",
  not "Messaging").
- Do not backfill invented history: reconstructing old decisions is fine, but
  mark them "reconstructed" with the evidence used.
