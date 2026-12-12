# Markdown formatting

Every Markdown file is formatted by the Prettier CLI: prose hard-wrapped at 80
columns, so the source reads without horizontal scrolling and a change stays a
one-line diff.

## When to add

Every repository: its Markdown — README, CONTRIBUTING, docs — is read as source
and as a page.

## Structure

**Output file:** `.prettierrc`

```json
{
  "printWidth": 80,
  "proseWrap": "always"
}
```

- The `format`, `format-check`, and `check` targets in the `Makefile`
  (`makefile.md`), run with the Prettier CLI (3.x) from `PATH`.
- CI runs `make check`.

## Rules

- Prettier does not format fenced code blocks: diagram and code lines wrap by
  hand.
- Every line fits 80 columns, including the tables, long links, and code spans
  Prettier cannot break.
