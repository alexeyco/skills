---
name: crosstask
description: Use when the user works across several repositories in an umbrella (docs plus services) and wants coordinated execution.
---

# Orchestrate an umbrella of repositories

Coordinate tasks across the sub-repositories of an umbrella directory.
Delegate per-repo work to a dedicated herdr agent that runs the task skill
in its own session; add only cross-repo ordering and doc sync. Never
reproduce task or flow mechanics in this session.

## Gates

- Run `test "${HERDR_ENV:-}" = 1`. If it fails, say you are outside herdr and stop.
- `herdr --skill` is the authority for exact workspace/agent flags; the
  installed binary wins over memory. Read identifiers only from JSON
  responses, never from sidebar order.
- The task skill must be installed in every repo agent's environment;
  otherwise stop and report.

## Discover

Find the git repositories under the umbrella root (e.g. /docs/arc, /docs/spec,
/service1, /service2). Confirm the set with the user. Documentation repos are
peers, not a special layer.

## Plan across repos

Build one task graph tagged by repo. Edges may cross repos: a spec gates the
service that implements it; a provider service's contract gates its consumer.
Validate acyclicity. The user approves the graph and the repo set.

## Execute in dependency order

Work the frontier: a repo is ready when its cross-repo deps are shipped.
One agent per ready repo; several repos may run at once.

For each ready repo:

1. Create a herdr workspace for the repo (agent cwd = repo root; exact
   command per `herdr --skill`). The repo agent runs task there, and task's
   flow steps create their own worktrees inside the repo — this session
   creates no worktrees.
2. Start an opencode agent in it: `herdr agent start <name> --kind opencode
   --pane <pane-id> --timeout 60000 -- --auto`, name `<run-id>-<repo>`
   (max 32 chars of `[a-z0-9_-]`; truncate run-id to fit).
3. Prompt recipe, in order:
   - one line: you are the repo orchestrator for `<repo>` in umbrella run
     `<run-id>`; this repository is your entire world;
   - the repo's task blocks from the approved graph, verbatim;
   - cross-repo context: deps already shipped — exact commit refs and the
     interfaces produced for this repo;
   - boundaries: run the task skill end-to-end on this subset (flow-grill →
     flow-execute → flow-complete → flow-ship, with flow-review inside
     flow-complete); touch no other repository; every merge stays
     inside this repo's own ship gates;
   - report contract: final message under 15 lines —
     `Status: DONE | BLOCKED | NEEDS_CONTEXT`, per-task shipped commits,
     anything left waiting and why.
4. Wait in bounded stretches (`herdr agent wait`, then `herdr agent read`);
   reconcile all live agents (`herdr agent list`) between stretches. An agent
   blocked on a dialog: report it to the user, never answer it yourself.
5. A repo counts shipped only when its agent reports merged commits. Release
   dependents then: a consumer repo starts only after its provider shipped,
   and the provider's exact commit refs / interfaces go into the consumer's
   prompt (step 3).

Documentation repos update alongside the code they describe, in the same
dependency order: their agents run task with the doc-spec / doc-architecture /
doc-runbook skills like any other repo.

## Close

Report the cross-repo order, what shipped in which repo, and any repo left
waiting. Per shipped repo: ask the user, then close its agent pane and
workspace (exact commands per `herdr --skill`); leave repos still running.
Never merge across repos in one step; every merge stays inside its repo
agent's confirmed flow-ship gate. Each repo agent runs its own flow-reflect;
offer flow-reflect for this umbrella session separately.
