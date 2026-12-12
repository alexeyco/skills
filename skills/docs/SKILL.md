---
name: docs
description:
  Use when the user wants to create or update an architecture document (arc42,
  C4), a service runbook, a capability specification, or a glossary. Trigger on
  requests for architecture docs, a runbook, an ops doc, an on-call guide, a
  spec, a behavior contract, requirements with scenarios, project terms, or
  which documentation a project needs.
---

# Project documentation

Four document types and one shared style, each in a reference file:

- Architecture document — `architecture.md`
- Service runbook — `runbook.md`
- Capability specification — `spec.md`
- Glossary — `glossary.md`
- Presentation of all of them — `style.md`: entries, tables, diagrams, width

`README.md`, `CONTRIBUTING.md`, `AGENTS.md`, `CHANGELOG.md`, and the `Makefile`
belong to the `artifacts` skill.

## Choose the documents

Write a type only when its condition holds:

- Runbook — a deployed service someone operates.
- Specification — a capability whose behavior needs a contract, at any layout:
  standalone, or a component inside a monorepository or umbrella.
- Glossary — documents that use domain or overloaded terms worth pinning;
  ubiquitous vocabulary needs none.
- Architecture document — a monorepository or an umbrella repository; a single
  service or library does not need one.
- None fits — say so, and point to `artifacts` for the entry documents.

No document yet: ask the user which types, offering only those that fit, with
the house layout — `docs/spec/`, `docs/glossary.md`, `docs/architecture/`,
`docs/runbook/` — as the recommended answer. A type the project does not need is
a recommendation not to write it: state the reason instead of offering the type.

## Write a new document

1. Read the reference file for the type and `style.md`.
2. Follow the reference file's workflow: read the code, mark unknowns, never
   invent.
3. Present the full document for approval before writing files.

## Refresh an existing document

1. Read the reference file for the type and `style.md`.
2. Refresh every section that changed in the code; mark unknowns.
3. List every deviation from the reference format — layout, section order, a
   table where `style.md` calls for entries — most visible first, and offer to
   align them all with one confirmation.
4. Challenge the set: propose removing a document nothing supports — a runbook
   for an undeployed library, a specification that restates the README. Removal
   needs the user's approval.
5. Check the other documents of this skill for drift against the code and offer
   to update them.
6. Present the delta for approval before writing files.
