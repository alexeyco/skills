# Skills

![Skills — workflow skills for coding agents](docs/gallery/banner.svg)

Skills for coding agents. Each skill is a plain Markdown instruction file,
portable across coding agents and installed with the
[skills](https://github.com/vercel-labs/skills) CLI.

## Skills

- [docs](skills/docs/SKILL.md) — project documentation: architecture document
  (arc42 + C4), service runbook, capability specification, glossary. Asks which
  documentation a project needs and suggests what it does not.
- [artifacts](skills/artifacts/SKILL.md) — entry documents: README.md,
  CONTRIBUTING.md, AGENTS.md, CHANGELOG.md in house-style formats, plus the
  Makefile, .prettierrc, and pull request template.
- [scaffold-from](skills/scaffold-from/SKILL.md) — new project scaffold from a
  reference repo: agreed artifacts, optional app stub, no reference traces.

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

## Development

Markdown files are formatted with the [Prettier](https://prettier.io) CLI from
`PATH`. Run `make format` to rewrite the Markdown files or `make format-check`
to verify them. Prose is hard-wrapped at 80 columns. `make check` runs the local
gates: skill discovery and the formatting check.

See [AGENTS.md](AGENTS.md) for the repository map and guidance for contributors
and agents.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for the
full license text.
