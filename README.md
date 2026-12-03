# Skills

![Skills — workflow skills for coding agents](docs/gallery/banner.svg)

Workflow skills for coding agents. Each skill is a plain Markdown instruction
file, portable across coding agents and installed with the
[skills](https://github.com/vercel-labs/skills) CLI. Running the flow skills
requires the [herdr-cli](https://github.com/herdrdev/herdr).

## Skills

### Orchestrator

- [task](skills/task/SKILL.md) — single repo or umbrella: pick the minimal sufficient flow and delegate to the flow skills.

### Flow (pipeline order)

- [flow-grill](skills/flow-grill/SKILL.md) — interview the user, research facts in the background, write and approve the plan.
- [flow-execute](skills/flow-execute/SKILL.md) — do the tasks and commit each; in an umbrella, one herdr agent per repo.
- [flow-check](skills/flow-check/SKILL.md) — run the plan's checks as the final gate; skipped when there are none.
- [flow-ship](skills/flow-ship/SKILL.md) — push and open the PR with confirmed gates.

### Documentation

- [doc-spec](skills/doc-spec/SKILL.md) — capability specification as a behavior contract (OpenSpec-style fields).
- [doc-architecture](skills/doc-architecture/SKILL.md) — arc42 architecture document with C4 diagrams.
- [doc-runbook](skills/doc-runbook/SKILL.md) — service runbook from code: configuration, launch, operations.

### Project setup

- [scaffold-from](skills/scaffold-from/SKILL.md) — new project scaffold from a reference repo: agreed artifacts, optional app stub, no reference traces.

## How they fit together

`task` decides the rigor and delegates; the flow skills do the work in a fixed
order; the documentation skills are standalone writers.

```mermaid
flowchart TD
    task[task<br/>orchestrator] --> grill[flow-grill<br/>approve the plan]
    grill --> execute[flow-execute<br/>do tasks, commit each]
    execute --> check[flow-check<br/>run the checks]
    check --> ship[flow-ship<br/>push and open PR]
```

A normal repo runs the whole pipeline in the main session. An umbrella — a
root repo with gitignored sub-repos, or a set of sibling repos — runs grill,
check, and ship in the main session; the repo the session lives in executes
locally, and every other repo gets one herdr agent for execute (tasks, checks,
commits). The orchestrator verifies the raw output and ships centrally.
Multi-agent work is used only where it pays: umbrella execution and background
research in grill.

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

Umbrella execution controls herdr and requires a session running inside it
(`HERDR_ENV=1`). A normal repo runs entirely in the main session.

See [AGENTS.md](AGENTS.md) for the repository map and guidance for contributors
and agents.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for the full license text.
