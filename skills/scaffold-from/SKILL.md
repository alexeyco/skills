---
name: scaffold-from
description:
  Use when starting a new project based on an existing reference project — a
  repo URL or local path to bootstrap from. Trigger on "scaffold from", "start a
  project like this one", or "prepare a scaffold from a reference".
---

# Scaffold from a reference

Prepare a new project's scaffold from a reference project. Interview first;
generate only after approval. The result carries no trace of the reference.

## Take the reference

- Ask for the source: repo URL or local path.
- URL: shallow-clone into a session temp directory; delete the clone when done.
  Local path: read in place. Never modify the reference.
- Unreadable source (clone fails, path missing): stop and ask for a corrected
  source.
- Monorepo or several projects inside: ask which subpath is the reference before
  analyzing.

## Analyze

Read the reference silently: stack and toolchain, directory structure,
build/run/test commands, organizational artifacts, and anything unusual or
valuable (hooks, editorconfig, ADRs, release config, env templates). Facts are
yours; decisions are the user's.

## Interview

Ask in rounds through the structured question tool, recommended answer first;
without such a tool, numbered plain-text questions, each with a recommendation.
Wait for answers between rounds. Decisions already given in the request count as
answers.

1. Stack: same as the reference, or the reference is only an example — then
   which stack. Target directory, new project name, one-line description,
   document language.
2. Artifacts: the set below plus details (docs/ content, CI platform, Makefile
   targets). Propose every valuable finding: "the reference has X — take it?"

Artifacts:

- Always: `README.md`, `AGENTS.md`, `CONTRIBUTING.md`, `.prettierrc`,
  `.gitignore`, `.agentignore` — written for the new project's agreed stack,
  artifacts, and commands, never copied text. The formats live in the
  `artifacts` skill; every document follows the `docs` skill's `style.md`.
- By agreement: `CHANGELOG.md` (Keep a Changelog, start at Unreleased),
  application stub, `docs/` (content agreed: specs, glossary, architecture,
  runbook in the `docs` skill's formats), CI (`.github` or the platform's
  analog: pull-request checks and a tag release, as the reference has them), a
  PR template (`.github/PULL_REQUEST_TEMPLATE.md`), a Dependabot config,
  `Makefile`, `LICENSE` (ask the license and copyright holder; never assume).
- Anything else valuable found in the reference: propose dynamically; do not
  work from a fixed list.

Present the final artifact list for approval. Write nothing before the user
approves it.

## Generate

- All identifiers (package name, module path, binary, env vars) belong to the
  new project from the first write.
- Application stub: same stack — mirror the reference's structure and
  architectural decisions without business logic (directory skeleton,
  entrypoint, config, build/run/test commands). Different stack — idiomatic
  minimal skeleton of the chosen stack. The stub proves the toolchain works;
  product behavior is out of scope.
- Verify the stub by running its build/test/run commands. Install dependencies
  locally only; never install a toolchain globally — if it is missing, mark the
  check unverified and tell the user.
- No git init, no commits, no reference history.

## Scrub and verify

The scaffold contains no reference name, URL, or path; copied configs are
cleaned. Finish with a grep for the reference name and URL across every created
file and show the result to the user. Any hit: fix and re-run.
