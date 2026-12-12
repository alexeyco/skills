# skills

Skills for coding agents, each a Markdown workflow in
`skills/<skill-id>/SKILL.md`. Human-facing docs: [README.md](README.md),
[CONTRIBUTING.md](CONTRIBUTING.md), [CHANGELOG.md](CHANGELOG.md), and
[LICENSE](LICENSE).

## Working in this repository

- Keep repository documentation in English and describe only verified behavior.
- `skills/<skill-id>/SKILL.md` is the source of truth for each workflow. Keep
  its YAML frontmatter (`name`, `description`) valid for the skills CLI.
- Every skill file follows the skills' own standards: the presentation rules in
  `skills/docs/style.md` and the formats in `skills/artifacts/`.
- Skills are distributed with `npx skills add alexeyco/skills`; keep them
  harness-agnostic and free of plugin or command infrastructure.
- Changelog entries include only reviewed tracked changes. Exclude untracked
  files and obtain approval for the change set, entry text, and version before
  writing.

## Checks

- The frontmatter is load-bearing: after editing any `SKILL.md`, run
  `npx skills add . --list` and confirm every skill is listed.
- Run `make check` before reporting a change as verified. It runs
  `make format-check` and the skills CLI discovery; CI runs the same commands
  and adds a check that every Markdown line fits 80 characters.

## Git boundaries

- Never stage, commit, or push unless the user explicitly asks and approves the
  specific action.
