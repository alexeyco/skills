# 3. Run Locally

**Output file:** `docs/runbook/run-locally.md`

Purpose: a stranger boots the service on their machine in one sitting.

## Requirements

- Prerequisites with exact versions: runtime, toolchain, docker/services, and
  how to start the dependencies (compose file, ports).
- Step list: install → configure (point to `configuration.md`, give the minimal
  env set) → migrate if needed → start; every step a copyable command.
- The first-run proof: which endpoint or log line means "it works", and the
  smoke-test command that checks it.
- Known local gotchas: ports that clash, hostnames that must resolve,
  clocks/timezones, seed data required for flows to work.

## Tips

- Verify the steps yourself before publishing — a runbook section is a test you
  ran, not instructions you believe.
- Prefer one canonical start command (make/just task) over three variants;
  document the raw command underneath as the escape hatch.
- State the reset procedure: how to wipe local state (volumes, db, caches) and
  get back to clean.
- If startup takes >30 s, say what it waits for — silent startup makes people
  Ctrl-C and file false bugs.
