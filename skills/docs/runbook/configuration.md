# 2. Configuration

**Output file:** `docs/runbook/configuration.md`

Purpose: every knob, its exact behaviour, and how to change it safely.

## Requirements

- One entry per setting the code actually reads (config schema, env parsing,
  flags), in the entry format of `style.md`:

  ```markdown
  - **`PORT`** — integer, default `8080`. Port the HTTP server listens on.
  ```

  Entries are sorted alphabetically; above about fifteen, grouped under `##`
  headings by domain (database, auth, feature flags), each group alphabetical.

- Precedence stated explicitly: which wins among file, env var, flag, default.
- Which config changes need a restart vs hot reload; secrets by name and
  location (vault path, secret kind) only.

## Tips

- The sample config is not the source: the parser is.
- A variable with no default that is not required is a bug report in waiting —
  flag it in the description.
- Mark deprecated knobs "DEPRECATED — remove by <date/version>" instead of
  silently dropping them.
- Add one worked example: a minimal env set that boots the service locally; it
  doubles as the config smoke test.
