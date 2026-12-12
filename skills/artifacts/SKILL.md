---
name: artifacts
description:
  Use when the user wants to create or update README.md, CONTRIBUTING.md,
  AGENTS.md, CHANGELOG.md, the Makefile, .prettierrc, or the pull request
  template. Trigger on requests for a readme, a contributing guide, an agent
  guide, a changelog, release notes, a makefile or make targets, markdown or
  prettier formatting, a PR template, or the entry documents for a new
  repository.
---

# Repository artifacts

The repository's entry documents and toolchain files. Each format lives in a
reference file:

- `README.md` — `readme.md`
- `CONTRIBUTING.md` — `contributing.md`
- `AGENTS.md` — `agents.md`
- `CHANGELOG.md` — `changelog.md`
- `Makefile` — `makefile.md`
- `.prettierrc` — `prettierrc.md`
- `.github/PULL_REQUEST_TEMPLATE.md` — `pr-template.md`

Every document follows the presentation rules in the `docs` skill's `style.md`:
entries instead of tables, Mermaid diagrams, 80-column Markdown. Architecture
documents, runbooks, specifications, and the glossary belong to the `docs`
skill.

## Workflow

1. Missing documents: propose only those whose **When to add** fits the project.
2. Read the reference file for each proposed document.
3. Gather what the repository answers itself: commands from the toolchain and
   the Makefile, conventions from CONTRIBUTING and the git log, checks from CI.
4. Interview the user in rounds through the structured question tool,
   recommended answer first, only for what the repository cannot answer. The
   house defaults are the recommended answers; the user confirms or replaces
   each.
   - Document language — English.
   - README: the one-line description and the audience.
   - CONTRIBUTING: branch naming — the six types `feat`, `fix`, `docs`,
     `refactor`, `test`, `chore` — commit and PR conventions, required checks.
   - CHANGELOG: the current version and its state — unreleased entries or the
     last release.
   - Markdown formatting: adopt `.prettierrc` with the `format`, `format-check`,
     and `check` targets — yes. The rest of the Makefile needs no interview: its
     targets come from the repository's toolchain. `AGENTS.md` and the PR
     template need none: their content is the repository's own.
5. Keep each fact in exactly one artifact: commands live in the Makefile with
   the README pointing at its targets, contributor conventions live in
   CONTRIBUTING, agent constraints and repository gotchas live in AGENTS.md,
   release history lives in the CHANGELOG. Reference, never restate.
6. Present each document for approval before writing it; for CHANGELOG entries
   the approval covers the version, the change set, and the entry text.

## Existing document

- Re-run the commands the document claims (install, usage, checks) and fix every
  claim that no longer holds.
- Read the reference file and list every deviation from it — section order, a
  table where `style.md` calls for entries, a missing Makefile target — most
  visible first; offer to align them all with one confirmation.
- Challenge each artifact the repository carries: a contributor guide for a
  project with no contribution flow, a changelog duplicating the git log, a
  readme section describing planned behavior. Propose removing or shrinking what
  nothing supports; removal needs the user's approval.
