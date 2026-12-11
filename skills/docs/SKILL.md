---
name: docs
description:
  Use when the user wants to create or update an architecture document (arc42,
  C4), a service runbook, or a capability specification. Trigger on requests for
  architecture docs, a runbook, an ops doc, an on-call guide, a spec, a behavior
  contract, requirements with scenarios, or which documentation a project needs.
---

# Project documentation

Three document types, one entry point. Each type's format and workflow live in a
reference file:

- Architecture document — `architecture.md`
- Service runbook — `runbook.md`
- Capability specification — `spec.md`

`README.md`, `CONTRIBUTING.md`, and `CHANGELOG.md` belong to the `artifacts`
skill.

Each reference file opens with a purpose and a **When to add**, followed by
structure, an optional workflow, and rules. Documentation is the minimum that
carries the weight: short, useful, every file earning its place.

## Choose the document

Match the type to what the project is:

- Runbook — a deployed service someone operates.
- Specification — a capability whose behavior needs a contract, at any layout:
  standalone, or a component inside a monorepository or umbrella.
- Architecture document — a monorepository or an umbrella repository; a single
  service or library does not need one.
- None fits — say so, and point to `artifacts` for README.md, CONTRIBUTING.md,
  and CHANGELOG.md.

No document yet: ask the user which type, offering only the types that fit. A
type the project does not need is a recommendation not to write it: state the
reason instead of offering the type.

Document exists: read its reference file, refresh every section that changed in
the code, and present the delta.

## Trim the set

While updating, challenge the set: check each existing document against the code
and its purpose, and propose removing one nothing supports — a runbook for an
undeployed library, a specification that restates the README. Removal needs the
user's approval.

## Write

1. Read the reference file for the chosen type — `architecture.md`,
   `runbook.md`, or `spec.md` — before writing anything.
2. Follow its workflow: read the code, mark unknowns, never invent.
3. While visiting one document, check the other documents of this skill for
   drift against the code, and offer to update them.
4. Present the full document or delta for approval before writing files.
