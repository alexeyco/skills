.DEFAULT_GOAL := help

# Requires the prettier CLI (3.x) on PATH; printWidth and proseWrap come
# from .prettierrc.

.PHONY: help
help: ## Show available targets
	@awk 'BEGIN { FS = "## " } /^[a-zA-Z0-9_-]+:.* ##/ \
	{ sub(/:.*/, "", $$1); printf "  %-16s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

.PHONY: format
format: ## Rewrite every Markdown file with Prettier
	prettier --write "**/*.md"

.PHONY: format-check
format-check: ## Verify Markdown formatting without changing files
	prettier --check "**/*.md"

.PHONY: check
check: format-check ## Run every local gate: skill discovery, Markdown formatting
	npx --yes skills@latest add . --list
	@echo "check: all gates passed"
