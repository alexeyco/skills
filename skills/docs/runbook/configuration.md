# 2. Configuration

**Output file:** `docs/runbook/configuration.md`

Purpose: every knob, its exact behaviour, and how to change it safely.

## Requirements

- Table: Variable | Required | Default | Type | Description — one row per
  setting the code actually reads (config schema, env parsing, flags).
- Precedence stated explicitly: which wins among file, env var, flag, default.
- Secrets referenced by name and location (vault path, secret kind) only, never
  by value; note which config changes need a restart vs hot reload.
- Group rows by domain (database, auth, feature flags) when the list exceeds ~15
  variables.

## Tips

- Enumerate from the code, not the sample config: samples lie, the parser
  doesn't. Cite the file where each variable is read.
- A variable with no default that is not required is a bug report in waiting —
  flag it in the description.
- Mark deprecated knobs "DEPRECATED — remove by <date/version>" instead of
  silently dropping them.
- Add one worked example: a minimal env set that boots the service locally; it
  doubles as the config smoke test.
