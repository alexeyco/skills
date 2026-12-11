# Architecture document format (arc42 + C4)

Long-lived documentation for a system of many parts: the arc42 section set as
un-numbered files; each C4 diagram lives in the section it documents.

## When to add

A monorepository or an umbrella repository — several services or components
whose structure and decisions are worth recording. A single service or library
does not need one.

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
- Glossary — `glossary.md`

Every guide in `architecture/` opens with its own When to add: write a section
only when its criterion holds. An omitted section is a decision, not a gap — the
index never links it. Numbered arc42 headings keep their canonical § numbers;
file order comes from the index.

## Workflow

1. Read the codebase first: config, manifests, entrypoints, clients. Fill
   sections from evidence; mark unknowns rather than invent, and record each
   unknown as a Risks entry.
2. Assess every section separately against its When to add; write only the
   sections the system needs.
3. For each written section, open its guide in `architecture/`, follow its
   Requirements, apply its Tips; the guide includes its own diagrams.
4. Present the full document for approval before writing any file.

## Rules

- Write the minimum the system needs: every file earns its place.
- Order comes from the index table of contents, not from file names.
- A diagram lives in the section it documents; a table and its diagram stay in
  one file.
