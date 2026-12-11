# Contributing

Contributions should reflect the files and behavior that currently exist. Keep
documentation claims grounded in the repository's current contents.

## Proposing a change

- Explain the purpose and scope of the proposed change.
- Keep documentation claims grounded in the repository's current contents.
- Do not describe planned skills or behavior as available features.

## Branch naming

Use `feat/<kebab-desc>`, `fix/<kebab-desc>`, or `chore/<kebab-desc>` for branch
names.

## Commit messages

Write commit messages in the past tense, describing what was done: "Added the
flow-reflect skill", not "Add flow-reflect skill". Keep the subject on one line
under 72 characters; do not write a description body — the subject is the whole
message.

## Validation

The repository contains only Markdown skills and documentation. Verify that the
skills CLI discovers every skill from the repository root:

```sh
npx skills add . --list
```

Each `skills/<skill-id>/SKILL.md` must keep valid YAML frontmatter with `name`
and `description` fields.

## License

The project is licensed under the MIT License. See [LICENSE](LICENSE).
