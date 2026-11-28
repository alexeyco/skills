---
name: flow-check
description: Use when an executed plan needs its checks run before shipping. Trigger on "run the checks" after execution.
---

# Check a plan

Run the plan's Checks as the final gate. Skip this stage when the Checks
section is empty. Main session.

## Normal repo

Run every command in `## Checks` yourself; read full output. Mark each
check green or red in `./.plan.md`. Any red → stop and report; do not ship.

## Umbrella

Requires herdr (`test "${HERDR_ENV:-}" = 1`); if unset, stop. Each repo's
agent already ran its checks during execute. Read the raw output
(`herdr agent read`) and mark each check in the plan. Re-run only the
failures yourself (`git -C <repo>`). Any red after re-run → stop and report.

## Return

Report check results. Hand to flow-ship. Return control to task; a direct
user is told the next step is flow-ship.
