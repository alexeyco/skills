# Capability specification format

A spec is a behavior contract, not an implementation plan: if the implementation
can change without changing externally visible behavior, it does not belong
here. No internal class/function names, no library choices, no step-by-step
implementation.

**Output files:** `docs/spec/index.md` and `docs/spec/<capability>.md`.

## Structure

`docs/spec/index.md` is the index: one line on what the set specifies, a link to
the glossary, a list of the capabilities in reading order with a one-line
description each, and an `## Out of Scope` list of what the set deliberately
does not cover.

A capability file is the kebab-case capability name, `<capability>.md`. Nothing
in the set is numbered: the index gives the order, so a new capability renumbers
nothing and a renamed file keeps its neighbors' links.

    # <Capability>

    ## Purpose
    <1–2 sentences: what this capability is for, who relies on it.>

    ## Global Constraints
    <Exact values binding every requirement: version floors, limits, timeouts,
    naming/copy rules, platform requirements. One line each, verbatim.>

    ## Requirements

    ### <name — one observable behavior>
    The system SHALL <normative statement with exact values>.

    #### <happy path>
    - **WHEN** <trigger>
    - **THEN** <observable outcome>
    - **AND** <additional outcome>

    #### <edge or error case>
    - **WHEN** <boundary or failure>
    - **THEN** <expected error behavior>

    ## Out of Scope
    <optional — omit the section when nothing is excluded>
    - <adjacent thing explicitly NOT covered by this capability>

## Workflow

New capability: write the full spec. Existing capability: write a delta — ADDED
/ MODIFIED (full updated requirement block) / REMOVED (with Reason and
Migration) / RENAMED (FROM/TO). Before presenting, prove the spec
implementation-free: run the repository's spec check when it has one, and
re-read every requirement asking whether a different implementation could
satisfy it unchanged; move any algorithm, function name, or library out of the
spec and into the change that implements it.

## Rules

- SHALL/MUST for normative requirements, not should/may.
- Requirement and scenario headings are plain names — no `Requirement:` or
  `Scenario:` prefixes.
- One behavior per requirement; every requirement has at least one scenario.
- Scenarios use exactly four hashtags (####); each has a WHEN (or GIVEN) and a
  THEN. Each scenario is a potential test case.
- Exact values live in Global Constraints and requirement text, not "reasonable
  defaults".
- Terms come from `docs/glossary.md` (`glossary.md`).
- A state machine or a flow across three or more parts gets a Mermaid diagram
  (`style.md`); the scenarios beside it keep the outcomes.
