# CHANGELOG.md format

Keep a Changelog with semver. An `## [Unreleased]` section at the top holds new
entries; each release is one `## [<version>] - <YYYY-MM-DD>` heading, newest
release first.

## When to add

The project has versions anyone depends on — consumers who upgrade and need to
know what changed. An unreleased prototype does not need one.

## Structure

```markdown
## [Unreleased]

### Added

- Added the retry policy to the upload client.

## [1.0.0] - 2026-12-12

### Changed

- Renamed the CLI flag --verbose to --quiet.
```

## Workflow

1. Assess whether a release is needed at all; if it is, propose the next version
   with your reasoning and wait for the user's agreement.
2. When a release is agreed, rename `## [Unreleased]` to
   `## [<version>] - <YYYY-MM-DD>`, above the previous release if one exists.
3. Tag `v<version>` only when the user explicitly asks for the tag.

## Rules

- Only reviewed, tracked changes; untracked files are excluded.
- Version, change set, and entry text are approved before an entry is written.
- While no version has been released, record everything under Added; Changed,
  Removed, and Fixed appear only after the first release.
- A release heading carries its release date. When one is reconstructed, the
  date comes from the repository's history — the day of the commit the
  `v<version>` tag points to — never from memory; a version without a tag has no
  date and stays under `[Unreleased]`.
- An empty section is omitted, not left as a heading.
