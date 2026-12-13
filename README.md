# Skills

![Skills — workflow skills for coding agents](docs/gallery/banner.svg)

Skills for coding agents. Each skill is a plain Markdown instruction file,
portable across coding agents and installed with the
[skills](https://github.com/vercel-labs/skills) CLI.

## Skills

- [roast-me](skills/roast-me/SKILL.md) — the grilling interview run through the
  harness's interactive question tool: options with a marked recommendation, no
  numbering, free-form answers always open.
- [docs](skills/docs/SKILL.md) — project documentation: architecture document
  (arc42 + C4), service runbook, capability specification, glossary. Asks which
  documentation a project needs and suggests what it does not.
- [artifacts](skills/artifacts/SKILL.md) — entry documents: README.md,
  CONTRIBUTING.md, AGENTS.md, CHANGELOG.md in house-style formats, plus the
  Makefile, .prettierrc, and pull request template.
- [scaffold-from](skills/scaffold-from/SKILL.md) — new project scaffold from a
  reference repo: agreed artifacts, optional app stub, no reference traces.

## Why `roast-me`

The design tree, the frontier, and the rounds come from Matt Pocock's
[`grilling`][grilling]. There, a round is a numbered plain-text list, answered
by number, and that is deliberate: the skills stay harness-neutral, and
structured pickers are read as pushing the model toward multiple-choice
questions ([#840][840], [#850][850]).

`roast-me` takes the other side of that trade. Every question goes through the
harness's interactive question tool with the realistic answers as options and
the recommended one marked, each question arrives on its own, and a typed answer
always outranks a listed option. The skill is self-contained: it names no tool
and runs without `mattpocock/skills` installed.

[grilling]:
  https://github.com/mattpocock/skills/tree/main/skills/productivity/grilling
[840]: https://github.com/mattpocock/skills/issues/840
[850]: https://github.com/mattpocock/skills/issues/850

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
