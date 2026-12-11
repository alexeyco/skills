# 12. Glossary

**Output file:** `docs/architecture/glossary.md`

**When to add:** When the document uses domain or overloaded terms worth
pinning; ubiquitous vocabulary does not need it.

Purpose: the controlled vocabulary the whole document (and team) uses.

## Requirements

- Table: term, one-sentence definition, synonyms/abbreviations to avoid.
- Only terms actually used in §1–§11; a glossary entry for a word that appears
  nowhere is noise.
- Domain terms and system-specific names (container names, event names, status
  values) both qualify; generic programming terms do not.
- Definitions must not introduce new undefined terms; if they must, add those
  entries too or rephrase.

## Tips

- This section is the naming authority for code: when a PR uses a synonym
  against the glossary, the glossary wins — write entries so they can be cited
  in review.
- Mark overloaded words explicitly ("account — the billing entity; the login is
  called `user`").
- Keep definitions declarative ("Order is ..."), not procedural ("Order is what
  the checkout creates") — the second belongs in §6.
- Sort alphabetically; readers look up, they don't browse.
