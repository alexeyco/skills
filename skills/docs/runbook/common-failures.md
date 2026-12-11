# 6. Common Failures

**Output file:** `docs/runbook/common-failures.md`

Purpose: symptom → diagnosis → action, usable mid-incident.

## Requirements

- One entry per known failure mode: symptom (what the alert/dashboard/user
  reports), diagnosis (the exact query/command that confirms it), action (steps,
  in order, with the command), and escalation (who, when actions don't work).
- Entries ordered by likelihood, not by severity; the first one should be the
  thing that actually breaks most often.
- Every command copy-pasteable; every threshold a number ("error rate
  > 2% for 5 min"), never "if it looks bad".
- Sources: incidents, alert history, support tickets — cite them so the list
  stays honest.

## Tips

- Write entries from real incident timelines; an imagined failure mode is noise
  that dilutes the list.
- If diagnosis needs more than one command, that's a finding: add a script or
  query and link it.
- Mark temporary fixes explicitly ("mitigate, not resolve — root cause tracked
  in <issue>"); on-call must know what state they leave behind.
- After every incident, one line added or one line corrected — this file is the
  service's immune memory; a stale entry that misled someone gets deleted, not
  annotated.
