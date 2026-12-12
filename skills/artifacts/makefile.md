# Makefile format

One Makefile is the repository's toolchain entry point, and it documents itself:
`make` with no arguments prints the target list.

## When to add

The toolchain has commands to run — build, checks, formatting. A repository with
nothing to build or check does not need one.

## Structure

```make
.DEFAULT_GOAL := help

# Comment: what the file assumes (tools, versions), wrapped at 80.
FLAGS := <shared flags>

.PHONY: help
help: ## Show available targets
	@awk 'BEGIN { FS = "## " } /^[a-zA-Z0-9_-]+:.* ##/ \
	{ sub(/:.*/, "", $$1); printf "  %-16s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

.PHONY: target
target: ## One-line description shown by help
	command $(FLAGS) ...

# Requires the prettier CLI (3.x) on PATH; settings come from .prettierrc.
.PHONY: format
format: ## Rewrite every Markdown file with Prettier
	prettier --write "**/*.md"

.PHONY: format-check
format-check: ## Verify Markdown formatting without changing files
	prettier --check "**/*.md"

.PHONY: check
check: target format-check ## Run every gate: target, Markdown formatting
```

## Rules

- `.DEFAULT_GOAL := help` comes first: `make` alone prints the targets.
- A `.PHONY: <target>` line sits directly above every target.
- `target: ## description` — everything after `## ` is the help line.
- The help recipe is the awk line above, copied verbatim: it parses the `## `
  comments and prints target and description in two columns. Targets with
  prerequisites (`check: target format-check ## …`) are listed too: the recipe
  strips everything from the first `:`.
- Shared flags live in one variable at the top; targets reference it.
- Recipes are tab-indented, one command per line.
- Lines wrap at 80 columns, comments included.
- `format` and `format-check` are present wherever Markdown exists
  (`prettierrc.md`).
- `check` lists every gate the repository has as prerequisites and is the one
  command CONTRIBUTING, AGENTS.md, and the PR template name.
