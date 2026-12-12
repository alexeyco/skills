# CONTRIBUTING.md format

What a contributor needs to land a change.

## When to add

The project accepts outside contributions, or several people land changes. A
solo repository whose conventions already live in `AGENTS.md` does not need it.

## Structure

- Proposing a change: what to explain — purpose and scope.
- Branch naming: `type/<kebab-desc>` with a type of `feat`, `fix`, `docs`,
  `refactor`, `test`, or `chore`.
- Commit messages: past tense, subject under 72 characters, no description body
  — the subject is the whole message.
- Validation: the exact commands a change must pass — `make check` when the
  Makefile has it — or an explicit statement that none is configured.

## Rules

- Branch naming and commit-message values are house defaults: propose them in
  the interview and let the user replace them, but the final file always keeps
  both sections.
- Claims are grounded in the repository's current contents.
- Planned behavior is never described as available.
