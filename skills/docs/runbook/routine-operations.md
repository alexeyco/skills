# 7. Routine Operations

**Output file:** `docs/runbook/routine-operations.md`

Purpose: the scheduled human work that keeps the service healthy — not
incidents, the calendar.

## Requirements

- One entry per recurring task: certificate/secret rotation, dependency and
  runtime upgrades, database maintenance (vacuum, archival, compaction),
  capacity scaling, backup verification.
- Each entry: cadence ("quarterly", "when the alert fires"), the exact steps or
  the automation that performs them, and how to verify the task succeeded.
- If a task is automated, document the automation's location and the human
  fallback for when it fails — a runbook has no "the robot does it" dead ends.
- Backups: schedule, retention, and — mandatory — the restore procedure with its
  last verified date.

## Tips

- Derive the list from calendars, cron jobs, and rotation policies you can
  actually see in the repo or platform; don't invent chores.
- Backup entries are worthless without a restore drill; if nobody has restored
  in the retention window, that is the entry's first line.
- State the blast radius of skipping the task ("cert expires 2027-01-13, auth
  breaks") so priority is obvious at 3 a.m.
- One owner role per task; shared ownership means unowned.
