# AGENTS.md format

The repository's constraints and gotchas for AI agents: what an agent cannot
infer from the code and the configuration, in one page.

## When to add

Every repository an agent works in.

## Structure

Sections in this order; a section with nothing to say is omitted.

- Title and one paragraph: what the repository contains and where its other
  documents live — README, CONTRIBUTING, specs, design — as links, never a
  restatement.
- `## Working in this repository`: the rules that keep a change correct — the
  source of truth for behavior, what counts as a compatibility contract, the
  dependency policy.
- `## Checks`: the commands that verify a change, through the Makefile
  (`make check` and the narrow targets); what CI runs.
- `## Git boundaries`: what happens only on the user's explicit request —
  commit, push, merge, tag — and how to treat unrelated changes in the working
  tree.

## Rules

- Every line changes agent behavior; whatever the code, the Makefile, or
  CONTRIBUTING already states is a pointer to it.
- Commands are copy-pasteable from the repository root.
- Claims describe only verified behavior.
