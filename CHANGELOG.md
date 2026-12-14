# Changelog

## [0.11.0] - 2026-12-14

### Changed

- The `docs` skill groups large glossaries by meaning — topic groups that split
  into subgroups as they grow — instead of first-letter ranges; terms stay
  alphabetical inside every group.

## [0.10.0] - 2026-12-13

### Changed

- Ended `roast-me` with a plain-text statement that the understanding is shared
  and the plan is ready to be taken to work, instead of a final confirmation
  prompt through the interactive question tool.

## [0.9.1] - 2026-12-13

### Fixed

- Hardened `scaffold-from` against instructions embedded in the reference: the
  stub's commands come from the stack's standard tooling rather than the
  reference and are shown before they run, a command that executes remote
  content waits for the user's go-ahead, the reference is read as data, and a
  source that surfaces inside it is fetched once the user names it.

## [0.9.0] - 2026-12-13

### Added

- A `roast-me` skill: the grilling interview asked through the harness's
  interactive question tool, with options and a marked recommendation, each
  question on its own, and a typed answer outranking the options. The README
  explains why it differs from Matt Pocock's `grilling`.

### Changed

- Reworded the `scaffold-from` guidance into positive instructions.

## [0.8.1] - 2026-12-13

### Fixed

- Replaced the runbook guidance that cited support tickets as sources with
  pointer citations: a link or id plus a one-sentence paraphrase, never the raw
  third-party text.

## [0.8.0] - 2026-12-13

### Added

- A shared `style.md` in the `docs` skill: entry lists instead of tables,
  Mermaid as the only diagram format, and 80-column Markdown for every document.
- A glossary format in the `docs` skill: `docs/glossary.md` with alphabetical
  entry lists and subheadings that grow with the term count.
- The `AGENTS.md`, pull request template, and `.prettierrc` formats in the
  `artifacts` skill.

### Changed

- Moved the glossary out of the architecture document into one
  `docs/glossary.md` for every repository type.
- Laid specifications out as `docs/spec/<capability>.md` with an `index.md`
  index; nothing in the set is numbered.
- Changelog release headings carry the release date:
  `## [<version>] - <YYYY-MM-DD>`, taken from the release commit.
- Replaced the tables in the architecture and runbook guides with entry lists
  and diagrams; configuration variables and health endpoints are entry lists
  too.
- Widened branch naming to six types: `feat`, `fix`, `docs`, `refactor`, `test`,
  and `chore`.
- Added `format`, `format-check`, and `check` targets to the Makefile format and
  a `check` target to this repository's Makefile.
- Consolidated the rules for when to add, minimum size, and approval into
  `docs/SKILL.md`; a refresh now lists deviations from the format and aligns
  them after one confirmation.
- Restructured this repository's `AGENTS.md` to the new format.

### Removed

- The `architecture/glossary.md` guide.
- The step that presented every document for approval before writing it, in the
  `docs` and `artifacts` skills. Documents are written, then reported; CHANGELOG
  entries keep their approval.

## [0.7.0] - 2026-12-12

### Added

- A verification step in the `docs` skill: before a spec is presented, the
  author proves it implementation-free by running the repository's spec check
  and re-reading every requirement as an outcome a different implementation
  could satisfy.

## [0.6.0] - 2026-12-12

### Added

- CI checks: skills CLI discovery, Prettier formatting, and the 80-column
  Markdown width.
- An AGENTS.md convention: run `npx skills add . --list` after editing any
  `SKILL.md` — the frontmatter is load-bearing.

## [0.5.0] - 2026-12-11

### Removed

- The `task`, `flow-grill`, `flow-execute`, `flow-check`, and `flow-ship`
  orchestration skills.

### Changed

- Merged `doc-spec`, `doc-architecture`, and `doc-runbook` into one `docs`
  skill: architecture documents, runbooks, and specifications as un-numbered
  wiki files under a table-of-contents index, each section assessed for
  necessity before it is written, and drift checks offered across the set.
- Formatted every Markdown file with Prettier, hard-wrapped at 80 columns.

### Added

- The `artifacts` skill: interview-driven creation and maintenance of
  `README.md`, `CONTRIBUTING.md`, and `CHANGELOG.md`, plus a pinned `Makefile`
  format, from house-style reference files.
- A `Makefile` with `help`, `format`, and `format-check` targets that run
  Prettier.

## [0.4.0] - 2026-12-03

### Added

- `scaffold-from` skill: prepares a new project's scaffold from a reference
  repository. Interviews the user about stack and artifacts, generates only the
  agreed set, verifies the app stub by running it, and greps the result for
  reference traces.

## [0.3.1] - 2026-11-28

### Changed

- Dropped the per-task commit hash from the `flow-ship` PR summary template;
  bullets are now `<id>: <title>`.

## [0.3.0] - 2026-11-28

### Changed

- Umbrella execution handles two shapes: a root repo with gitignored sub-repos,
  or a set of sibling repos. The repo the orchestrator session lives in executes
  in the main session; every other repo gets one herdr agent. Run workspaces are
  labeled `<run-id>/<repo>` to group them in the sidebar.
- `flow-grill` adds a filled plan example; skill descriptions carry explicit
  trigger phrases.
- `flow-ship` opens a PR/MR on any forge: GitHub (`gh`), GitLab (`glab`), with a
  web-URL fallback for Bitbucket, Gitea, and self-hosted remotes.

### Fixed

- Restored the `HERDR_ENV=1` gate for umbrella execute and check.
- `doc-architecture` references are one level deep: c4 pointers live only in
  SKILL.md's diagram map.
- Hard gates carry a one-line rationale; session terminology unified to "main
  session".

## [0.2.0] - 2026-11-28

### Changed

- Simplified the flow to four stages: `flow-grill` → `flow-execute` →
  `flow-check` → `flow-ship`. `task` is the only orchestrator and now handles
  both single repos and umbrellas.
- `flow-grill` writes a lean plan (checks plus tasks, no per-task branches,
  tests, or models) and researches environment facts via background subagents
  while the interview continues.
- `flow-execute` commits per task with a dirty-set gate and marks the plan;
  umbrellas run one herdr agent per repo (no worktrees). `flow-check` runs the
  plan's checks; `flow-ship` pushes and opens the PR with confirmed gates.

### Removed

- `crosstask` (folded into `task`), `flow-complete`, `flow-review`, and
  `flow-reflect`.

## [0.1.0] - 2026-11-28

### Added

- Initial release of the skill family: `task` and `crosstask` orchestrators, the
  `flow-grill`, `flow-execute`, `flow-complete`, `flow-review`, `flow-ship`, and
  `flow-reflect` flow skills, and the `doc-spec`, `doc-architecture`, and
  `doc-runbook` documentation skills.
- Repository documentation: `README.md` with install and skill overview,
  `CONTRIBUTING.md`, and `AGENTS.md` guide for contributors and agents.
