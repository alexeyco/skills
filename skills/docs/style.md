# Document style

How every document of this skill and of `artifacts` looks: alike across
repositories, readable both as source and as a rendered page. The rules here
apply to every file; a reference file adds only what its document needs.

## Markdown

- ATX headings: one `# <title>` per file, then `##` sections and `###`
  subsections in the order the reference file gives.
- Prose is hard-wrapped at 80 columns; the `.prettierrc` and the `format` and
  `format-check` targets that keep it so live in the `artifacts` skill
  (`prettierrc.md`, `makefile.md`). A line Prettier cannot break — a link, a
  code span — is written to fit 80 columns too.
- One idea per sentence, plain words, the shortest wording that keeps the
  meaning.
- Code spans for identifiers, commands, paths, and values; bold for the name of
  an entry only.
- Secrets appear by name and location only, never by value.

## Entries

A reference list — glossary terms, configuration variables, risks, decisions,
health endpoints — is a list of entries, one bullet per item, ordered as the
reference file says (alphabetically, by rank, by number):

```markdown
- **Checkout** — the service that turns a cart into a paid order.
- **`PORT`** — integer, default `8080`. Port the HTTP server listens on.
```

The name comes first in bold, then an em dash, then the fields in their fixed
order, then the sentence. An entry reads as a line in the source and as a
definition on the page, and a change touches one line.

## Tables

A table is the exception: only a dense matrix — three or more short, comparable
fields per row, every cell a word or a number, as in a feature comparison across
libraries or a ports-and-versions matrix. A sentence in a cell means a list of
entries instead: Prettier pads a table to its widest cell, so one edit rewrites
every row in the diff, and the source stops fitting the screen.

## Diagrams

- Mermaid is the diagram format: a readable text block in the source, a picture
  on GitHub. An image file or an ASCII sketch gives only one of the two.
- A diagram is required wherever three or more elements are connected — building
  blocks and their edges, a flow across components, a state machine — and the
  text beside it keeps only what the diagram cannot carry.
- Type by shape: `flowchart` for structure, `sequenceDiagram` for interaction
  over time, `stateDiagram-v2` for states and transitions.
- One diagram per question, at most about twelve elements; a bigger one splits
  by audience, subsystem, or scenario.
- The diagram sits in the section it documents, after one line saying what it
  shows.
