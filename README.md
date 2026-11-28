# Skills

![Skills — workflow skills for coding agents](docs/gallery/banner.svg)

Workflow skills for coding agents. Each skill is a plain Markdown instruction
file, portable across coding agents and installed with the
[skills](https://github.com/vercel-labs/skills) CLI. Running the flow skills
requires the [herdr-cli](https://github.com/herdrdev/herdr).

## Skills

### Orchestrators

- [task](skills/task/SKILL.md) — single-repo task: pick the minimal sufficient flow and delegate to the flow skills.
- [crosstask](skills/crosstask/SKILL.md) — umbrella of repos: cross-repo dependency order, delegate per repo to task.

### Flow (pipeline order)

- [flow-grill](skills/flow-grill/SKILL.md) — warm up a draft plan: interview, fill gaps, check test commands, approve.
- [flow-execute](skills/flow-execute/SKILL.md) — launch the ready wave: one herdr worktree and opencode agent per task.
- [flow-complete](skills/flow-complete/SKILL.md) — drive tasks to readiness: verify tests, commit, advance dependent waves, tear down.
- [flow-review](skills/flow-review/SKILL.md) — fresh read-only reviewer agent per task, fix loop until clean.
- [flow-ship](skills/flow-ship/SKILL.md) — per-task confirmed merges with post-merge tests, then a confirmed push.
- [flow-reflect](skills/flow-reflect/SKILL.md) — retrospective of the current orchestration session.

### Documentation

- [doc-spec](skills/doc-spec/SKILL.md) — capability specification as a behavior contract (OpenSpec-style fields).
- [doc-architecture](skills/doc-architecture/SKILL.md) — arc42 architecture document with C4 diagrams.
- [doc-runbook](skills/doc-runbook/SKILL.md) — service runbook from code: configuration, launch, operations.

## How they fit together

Skills form three layers. Orchestrators decide what to run; flow skills do the
work in a fixed pipeline order; documentation skills are standalone writers.

```mermaid
flowchart TD
    crosstask[crosstask<br/>multi-repo umbrella] --> task[task<br/>single repo]
    task --> grill[flow-grill<br/>approve the plan]
    grill --> execute[flow-execute<br/>launch the wave]
    execute --> complete[flow-complete<br/>verify and commit]
    complete --> review[flow-review<br/>fresh reviewer agent]
    review --> complete
    complete --> ship[flow-ship<br/>merge and push]
    ship --> reflect[flow-reflect<br/>retrospective]
```

A typical run: you have a task or a draft plan, `task` picks the minimal
sufficient flow and walks it in order — grill the plan, execute it in parallel
worktree agents, complete and review each task, ship with confirmations, then
reflect. `crosstask` sits above `task` and only adds cross-repo ordering and
doc sync across an umbrella of repositories. The `doc-*` skills can be used on
their own or delegated to by an orchestrator.

## Install

Requires Node.js 22.20 or later. Run this from your project:

```sh
npx skills add alexeyco/skills
```

Choose the skills and coding agents to install to. Skills are installed to the
current project by default; add `-g` to make them available across projects.

```sh
# List available skills without installing
npx skills add alexeyco/skills --list
```

## Requirements

The flow execute, complete, and review skills control herdr and require a
session running inside it (`HERDR_ENV=1`).

See [AGENTS.md](AGENTS.md) for the repository map and guidance for contributors
and agents.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for the full license text.
