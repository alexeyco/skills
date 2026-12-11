---
name: artifacts
description:
  Use when the user wants to create or update README.md, CONTRIBUTING.md,
  CHANGELOG.md, or the Makefile. Trigger on requests for a readme, a
  contributing guide, a changelog, release notes, a makefile or make targets, or
  the entry documents for a new repository.
---

# Repository artifacts

The repository's entry documents and its Makefile. Each format lives in a
reference file:

- `README.md` — format in `readme.md`
- `CONTRIBUTING.md` — format in `contributing.md`
- `CHANGELOG.md` — format in `changelog.md`
- `Makefile` — format in `makefile.md`

Each reference file opens with a purpose and a **When to add**, followed by
structure, an optional workflow, and rules. When documents are missing, propose
only those whose When to add fits the project.

Architecture documents, runbooks, and specifications belong to the `docs` skill.

## Workflow

1. Missing document: interview the user in rounds through the structured
   question tool, recommended answer first, for what the repository cannot
   answer on its own —
   - Document language.
   - README: the one-line description and the audience.
   - CONTRIBUTING: branch naming, commit and PR conventions, required checks.
   - CHANGELOG: the current version and its state — unreleased entries or the
     last release. The Makefile needs no interview: its targets come from the
     repository's toolchain. Existing document: skip the interview; re-run the
     commands the document claims (install, usage, checks) and fix every claim
     that no longer holds.
2. Read the reference file for the document's format.
3. Keep each fact in exactly one artifact: commands live in the Makefile with
   the README pointing at its targets, contributor conventions live in
   CONTRIBUTING, release history lives in the CHANGELOG. Reference, never
   restate.
4. Present the document for approval before writing it; for CHANGELOG entries
   the approval covers the version, the change set, and the entry text.

## Trim the set

While updating, challenge each artifact the repository carries: a contributor
guide for a project with no contribution flow, a changelog duplicating the git
log, a readme section describing planned behavior. Propose removing or shrinking
what nothing supports; removal needs the user's approval.
