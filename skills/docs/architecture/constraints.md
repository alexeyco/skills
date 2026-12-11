# 2. Constraints

**Output file:** `docs/architecture/constraints.md`

**When to add:** When real limits narrow the solution — platform, regulatory,
contractual. Habits and preferences are not constraints.

Purpose: rules and limits that narrow the solution space, so later sections
don't re-litigate them.

## Requirements

- Group constraints: technical (language, runtime, infra, browsers),
  organizational (team, process, release cadence), contractual and regulatory
  (licences, data residency, SLAs), and standards the system must follow.
- Every constraint states its source: policy document, contract clause,
  dependency version, team decision. No unsourced "we always use X".
- Mark hard vs soft: hard = violation blocks shipping; soft = deviation needs a
  decision recorded in §9.

## Tips

- Capture constraints as facts with evidence (`file:line`, link, version), not
  preferences — preferences belong in §4 or §9.
- A constraint nobody can name a source for is usually a rumor; verify or drop
  it.
- Include negative constraints ("no server-side sessions", "must run on-prem") —
  they rule out more than positive ones.
- If the list is huge, the system probably inherits org-wide constraints: link
  to the central document and list only the deltas.
