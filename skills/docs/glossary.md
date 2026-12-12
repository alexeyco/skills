# Glossary format

**Output file:** `docs/glossary.md`

Purpose: the controlled vocabulary the repository's other documents use. When a
change uses a synonym, the glossary wins.

## Structure

Entries in the format of `style.md`, sorted alphabetically (case-insensitive,
digits before letters):

```markdown
- **Border** — The top or bottom horizontal line of the whole table, or the left
  and right vertical edge glyphs.
- **Cell** — One unit of table content with an alignment, a span, and text.
```

Subheadings grow with the count, one level each time a threshold is crossed;
terms stay alphabetical inside every group.

- Up to 30 terms: no subheadings.
- Above 30: `##` groups by first letter, three letters each — `## A–C`,
  `## D–F`, `## G–I` … — an empty range omitted.
- Above 150: `###` groups by the first two letters inside each range.

## Workflow

New glossary: collect every term the repository's documents and code use in a
fixed meaning — domain words, status values, container names, event names — and
write the entries. Existing glossary: check that every entry is still used and
that every candidate term in the changed documents is defined; add, reword, or
remove entries, then re-sort and re-group.

## Rules

- Only terms the documents use; a term for a word that appears nowhere is noise.
  Generic programming terms stay out.
- One declarative sentence per entry: what the term is.
- A definition introduces no undefined term: add that entry too, or rephrase.
- Mark overloaded words: "**Account** — the billing entity; the login is called
  `user`."
- Synonyms to avoid are the entry's last sentence: "Say border, not frame."
- The architecture document's Glossary section (§12) links here and repeats
  nothing.

Before presenting, read the result against three checks and report them:
alphabetical order inside every group, one sentence per entry, no undefined term
in a definition.
