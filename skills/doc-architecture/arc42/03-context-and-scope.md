# 3. Context & Scope

**Output file:** `docs/architecture/03-context-and-scope.md`
**Diagram:** `docs/architecture/diagrams/context.md` → see `c4/context.md`;
for multi-system portfolios also `diagrams/landscape.md` → `c4/landscape.md`.

Purpose: the system as a black box with every boundary — who talks to it,
over what protocol, with what data.

## Requirements

- The System Context diagram (C4 level 1) is mandatory here.
- A context table listing every interface: partner (person or system),
  input/output data, protocol/format, direction. One row per edge in the
  diagram; no diagram edge without a row and vice versa.
- Distinguish business context (domain partners) from technical context
  (infrastructure: auth, registry, mail, observability backends) — separate
  diagrams or clearly separated lanes.

## Tips

- Draw from the code, not the org chart: config, client constructors, and
  webhooks reveal the real edges; the "official" integration may be dead.
- Name data by contract, not by payload dump: "order (JSON, v2 schema)",
  not the field list.
- Every external system gets a one-line purpose; otherwise readers cannot
  judge whether an edge is core or incidental.
- If the diagram needs more than ~12 elements, split business/technical or
  per channel (inbound/outbound) — a context diagram fits one screen.
