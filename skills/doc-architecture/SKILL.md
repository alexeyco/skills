---
name: doc-architecture
description: Use when the user wants to create or update an arc42 architecture document with C4 diagrams. Trigger on requests for architecture docs, arc42, or C4 diagrams.
---

# Write an architecture document (arc42 + C4)

Use the arc42 skeleton: 12 numbered sections, never renumbered; C4 diagrams
where they add value. Each section and each diagram type has its own guide
file with requirements, tips, and the exact output path — read the guide
before writing that piece.

## Workflow

1. Read the codebase first: config, manifests, entrypoints, clients. Fill
   sections from evidence; mark unknowns rather than invent, and record
   each unknown as a §11 risk entry.
2. Walk sections 1→12 in order. For each, open its guide in
   `arc42/`, follow its Requirements, apply its Tips, write to its
   output file. Diagrams: open the matching guide in `c4/` before drawing.
3. Present the full document for approval before writing any file.

## Section map

| § | Section | Guide | Output file |
|---|---------|-------|-------------|
| 1 | Introduction & Goals | `arc42/01-introduction-and-goals.md` | `docs/architecture/01-introduction-and-goals.md` |
| 2 | Constraints | `arc42/02-constraints.md` | `docs/architecture/02-constraints.md` |
| 3 | Context & Scope | `arc42/03-context-and-scope.md` | `docs/architecture/03-context-and-scope.md` |
| 4 | Solution Strategy | `arc42/04-solution-strategy.md` | `docs/architecture/04-solution-strategy.md` |
| 5 | Building Block View | `arc42/05-building-block-view.md` | `docs/architecture/05-building-block-view.md` |
| 6 | Runtime View | `arc42/06-runtime-view.md` | `docs/architecture/06-runtime-view.md` |
| 7 | Deployment View | `arc42/07-deployment-view.md` | `docs/architecture/07-deployment-view.md` |
| 8 | Crosscutting Concepts | `arc42/08-crosscutting-concepts.md` | `docs/architecture/08-crosscutting-concepts.md` |
| 9 | Architectural Decisions | `arc42/09-architectural-decisions.md` | `docs/architecture/09-architectural-decisions.md` |
| 10 | Quality Requirements | `arc42/10-quality-requirements.md` | `docs/architecture/10-quality-requirements.md` |
| 11 | Risks & Technical Debt | `arc42/11-risks-and-technical-debt.md` | `docs/architecture/11-risks-and-technical-debt.md` |
| 12 | Glossary | `arc42/12-glossary.md` | `docs/architecture/12-glossary.md` |

## Diagram map

| Diagram | Guide | Output file | Mandatory |
|---------|-------|-------------|-----------|
| System Context (L1) | `c4/context.md` | `docs/architecture/diagrams/context.md` | yes (§3) |
| System Landscape | `c4/landscape.md` | `docs/architecture/diagrams/landscape.md` | if several systems interact (§3) |
| Container (L2) | `c4/container.md` | `docs/architecture/diagrams/container.md` | yes (§5) |
| Component (L3) | `c4/component.md` | `docs/architecture/diagrams/component-<container>.md` | optional (§5) |
| Dynamic (sequence) | `c4/dynamic.md` | `docs/architecture/diagrams/dynamic-<scenario>.md` | 2–4 scenarios (§6) |
| Deployment (L4) | `c4/deployment.md` | `docs/architecture/diagrams/deployment-<env>.md` | one per environment (§7) |

## Output structure

    docs/architecture/
      README.md            — index: links to all 12 sections and diagrams
      01-introduction-and-goals.md
      ...                  — one file per section, numbered as above
      12-glossary.md
      diagrams/            — one Mermaid file per C4 diagram, named as above

## Tailoring

Small system: a section may shrink to a few lines, but never disappears
and never renumbers; write "not applicable — <reason>" instead of dropping
the file. Diagrams: Context and Container always; Component/Code only
when they add value (for long-lived docs prefer auto-generation).
