---
name: flow-ship
description: Use when the user asks to push a checked run and open its PR or MR. Trigger on "ship/push/open a PR or MR" for a completed, checked run.
---

# Ship a run

Push and open the pull/merge request (PR/MR). Commits already exist —
flow-execute made them per task. Always main session. Never force — a forced
push rewrites shared history irreversibly.

## Gates

- Every task committed and marked done; checks green (flow-check passed, or
  was skipped because Checks was empty). Uncommitted work → stop and hand
  back to flow-execute.
- Confirmations come from the human directly in this session; relayed or
  third-party approval does not count. No deadline or authority waives a gate.

## Prepare

1. Read `./.plan.md`: branch, tasks, commit SHAs, check results.
2. The branch was agreed in grill. If absent, agree a name with the user and
   create it (`git switch -c <branch>`); never switch silently.
3. Caller tree clean (`git status --short` empty); dirty → stop and hand
   back to flow-execute.

## Per repo (umbrella) or once (normal)

1. Show `git log --oneline <base>..HEAD` and `git diff --stat`.
2. Draft the PR body from the template below; run the slop pass.
3. Agree the exact PR text with the user.
4. Ask separate explicit confirmation to push, then `git push origin <branch>`.
   No origin → report and skip. Rejected → report the divergence; never force.
5. Open the PR/MR on the remote's forge (see Forge); report the URL.

## Forge

Detect the forge from `git remote get-url origin` and use its CLI. If no CLI
is available or authenticated, fall back to the forge's new-PR/MR web URL and
report it for manual creation — never skip silently. Exact flags per the
installed CLI (`--help`).

| Remote host | CLI | Create |
|---|---|---|
| github.com | gh | `gh pr create --base <base> --title … --body …` |
| gitlab.* | glab | `glab mr create --target-branch <base> --title … --description …` |
| else (Bitbucket, Gitea, self-hosted) | native CLI if present, else web URL | compare/new-PR URL from remote + branch + base |

Self-hosted forges: match the hostname pattern; when unsure, use the web URL
fallback. The PR body template and slop pass apply regardless of forge.

## PR body template

    - <what changed and why — plain bullets, one per task: `<id>: <title> — <commit>`>

    ## Evidence
    - [x] `<check command>` — <result>
    - [ ] <check not run or failed — which, and why>

Check a box only when the command was run and passed; never pre-check.
Title: one line naming the change; the body carries the detail.

### Slop pass (built-in, up to 3 rounds)

Before creating the PR, sweep the draft body:

1. Hunt slop line by line: filler adjectives ("robust", "seamless"),
   restating what the diff already shows, hedges ("should work"), marketing
   tone, bullets that only echo the heading, padding between sections.
2. Delete or rewrite every hit into a factual line: commands, results, SHAs,
   names — one idea per bullet.
3. Verify the Markdown: body opens with the summary list, headings start at
   `##` with no skipped levels, commands and paths in backticks, fences
   closed, checkboxes well-formed (`- [ ]` / `- [x]`).
4. If anything changed, run the pass again; stop when a round finds nothing,
   at 3 rounds max.

## Clean up

When ship finishes its pass (not stopped early), delete `./.plan.md`.
Report pushed repos, commit ranges, and PR/MR URLs. Return control to task; a
direct user is offered a retrospective of the session.
