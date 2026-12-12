# 11. Risks & Technical Debt

**Output file:** `docs/architecture/risks-and-technical-debt.md`

**When to add:** When known risks or debt exist — and unknowns found while
writing the document land here regardless.

Purpose: known problems ranked by impact, with owners and mitigations — the
honest section.

## Requirements

- A ranked list of entries (`style.md`), most consequential first: the risk in
  bold, then impact if unaddressed, likelihood, mitigation or accepted-cost
  statement, and owner.
- Include the three usual classes: single points of failure (person, service,
  vendor), dependency aging (EOL runtimes, unmaintained libs), and accumulated
  debt named in other sections (§5 boxes nobody dares to touch, §8
  contradictions).
- Unknowns discovered while writing this document are themselves entries:
  "deployment mapping not verifiable from repo" is a risk, record it.
- Every entry has a decision: mitigated (link), accepted (say who accepts and
  until when), or scheduled.

## Tips

- Rank by consequence, not by how much the item annoys you; a cosmetic-but-loud
  issue below a data-loss path.
- "We'll refactor eventually" is not a mitigation — either a trigger condition
  ("when load doubles") or an explicit acceptance.
- Keep it short and current: a stale risk list erodes trust in the whole
  document; prune what's resolved in every doc update.
- Link risks back to the ADRs that created them ("chosen in 0007, cost: ...") —
  decisions and risks read together explain the shape of the system.
