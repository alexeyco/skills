# Capability specification format

A spec is a behavior contract, not an implementation plan: if the implementation
can change without changing externally visible behavior, it does not belong
here. No internal class/function names, no library choices, no step-by-step
implementation.

## When to add

A capability whose externally visible behavior needs pinning as a contract. The
repository layout does not decide: a standalone service or library exposes
capabilities directly; inside a monorepository or umbrella, each service or
library does. The container itself is not a capability and gets no spec.

## Structure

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
    - <adjacent thing explicitly NOT covered>

## Workflow

New capability: write the full spec. Existing capability: write a delta — ADDED
/ MODIFIED (full updated requirement block) / REMOVED (with Reason and
Migration) / RENAMED (FROM/TO). Before presenting, prove the spec
implementation-free: run the repository's spec check when it has one, and
re-read every requirement asking whether a different implementation could
satisfy it unchanged; move any algorithm, function name, or library out of the
spec and into the change that implements it. Present the spec or delta for
approval before writing.

## Rules

- SHALL/MUST for normative requirements, not should/may.
- Requirement and scenario headings are plain names — no `Requirement:` or
  `Scenario:` prefixes.
- One behavior per requirement; every requirement has at least one scenario.
- Scenarios use exactly four hashtags (####); each has a WHEN (or GIVEN) and a
  THEN. Each scenario is a potential test case.
- Exact values live in Global Constraints and requirement text, not "reasonable
  defaults".
