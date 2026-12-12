# Architecture document format (arc42 + C4)

Long-lived documentation for a system of many parts: the arc42 section set as
un-numbered files; each C4 diagram lives in the section it documents.

**Output files:** `docs/architecture/index.md` plus one file per section.

## Structure

`docs/architecture/index.md` — the table of contents linking every section file.
One file per arc42 section, un-numbered, named as below.

- Introduction and Goals — `introduction-and-goals.md` — always
- Constraints — `constraints.md`
- Context and Scope — `context-and-scope.md` — always; holds the Context
  diagram, and the Landscape diagram when several systems interact
- Solution Strategy — `solution-strategy.md`
- Building Block View — `building-block-view.md` — always; holds the Container
  diagram, and Component diagrams where internals carry meaning
- Runtime View — `runtime-view.md`; holds one Dynamic diagram per scenario
- Deployment View — `deployment-view.md`; holds one Deployment diagram per
  materially different environment
- Crosscutting Concepts — `crosscutting-concepts.md`
- Architectural Decisions — `architectural-decisions.md`
- Quality Requirements — `quality-requirements.md`
- Risks and Technical Debt — `risks-and-technical-debt.md`
- Glossary — `docs/glossary.md` in the `glossary.md` format; §12 links to it and
  repeats nothing

Numbered arc42 headings keep their canonical § numbers; file order comes from
the index.

## Workflow

1. Read the codebase first: config, manifests, entrypoints, clients. Fill
   sections from evidence; mark unknowns rather than invent, and record each
   unknown as a Risks entry.
2. Assess every section separately against its When to add in `architecture/`;
   write only the sections the system needs. An omitted section is a decision,
   not a gap — the index never links it.
3. For each written section, follow its guide in `architecture/`.

## Rules

- A diagram lives in the section it documents.
- A section is done when every Requirement in its guide is met; an unmet one is
  a Risks entry.
