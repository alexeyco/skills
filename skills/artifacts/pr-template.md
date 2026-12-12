# Pull request template format

The body every pull request starts from: what changed, and how it was checked.

## When to add

The project accepts pull requests.

## Structure

**Output file:** `.github/PULL_REQUEST_TEMPLATE.md`

```markdown
## Summary

Describe the change and its motivation.

## Verification

- [ ] `make check`

Include relevant output and explain any checks that were not run.
```

The checklist names the commands CONTRIBUTING's Validation section requires;
without required checks it is omitted.

## Rules

- Two sections only; anything else a reviewer needs belongs in the summary or
  the verification output.
- A checkbox is ticked only for a command that passed; a failed one stays
  unticked and its result is reported.
