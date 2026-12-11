# 4. Deploy & Rollback

**Output file:** `docs/runbook/deploy-and-rollback.md`

Purpose: how a change reaches production, and how it comes back.

## Requirements

- Deploy path: pipeline name/file, trigger, artifact versioning scheme, target
  environments in order (staging → prod), and the exact command or UI action
  when manual steps exist.
- Migration ordering: which runs first (schema vs code), whether the deploy is
  expand→contract, and what blocks rollback.
- Rollback: the one command/procedure, its data implications, and the time
  budget it should take; state what cannot be rolled back (migrations with
  destructive steps, published events).
- Post-deploy verification: the health endpoint, dashboard, or smoke test to
  check, with expected values.

## Tips

- Write the rollback section first; if it is hard to write, the deploy is hard
  to reverse — that finding belongs in §11 risks of the architecture doc, not
  here.
- Cite the pipeline definition path (`ci/...`, `.github/workflows/...`), not its
  current display name — names drift.
- Record the "deploy is in progress" observable state (which dashboard tells
  you) so two people never start two deploys.
- A rollback that needs a special privilege: name the role, not a person.
