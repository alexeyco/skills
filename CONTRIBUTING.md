# Contributing

Contributions should reflect the files and behavior that currently exist. Keep
documentation claims grounded in the repository's current contents.

## Proposing a change

- Explain the purpose and scope of the proposed change.
- Keep documentation claims grounded in the repository's current contents.
- Do not describe planned skills or behavior as available features.

## Branch naming

Use `type/<kebab-desc>` for branch names, with a type of `feat`, `fix`, `docs`,
`refactor`, `test`, or `chore`.

## Commit messages

Write commit messages in the past tense, describing what was done: "Added the
flow-reflect skill", not "Add flow-reflect skill". Keep the subject on one line
under 72 characters; do not write a description body — the subject is the whole
message.

## Validation

The repository contains only Markdown skills and documentation. Run `make check`
before opening a pull request: it discovers every skill through the skills CLI
and verifies the Markdown formatting.

```sh
make check
```

Each `skills/<skill-id>/SKILL.md` must keep valid YAML frontmatter with `name`
and `description` fields.

## License

The project is licensed under the MIT License. See [LICENSE](LICENSE).
