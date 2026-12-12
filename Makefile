.DEFAULT_GOAL := help

# Requires the prettier CLI (3.x) on PATH.
PRETTIER_FLAGS := --print-width 80 --prose-wrap always

.PHONY: help
help: ## Show available targets
	@awk 'BEGIN { FS = "## " } /^[a-zA-Z0-9_-]+: ##/ \
	{ sub(/: *$$/, "", $$1); printf "  %-16s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

.PHONY: format
format: ## Rewrite every Markdown file with Prettier
	prettier $(PRETTIER_FLAGS) --write "**/*.md"

.PHONY: format-check
format-check: ## Verify Markdown formatting without changing files
	prettier $(PRETTIER_FLAGS) --check "**/*.md"

.PHONY: check
check: format-check ## Run every local gate: skill discovery, Markdown formatting
	npx --yes skills@latest add . --list
