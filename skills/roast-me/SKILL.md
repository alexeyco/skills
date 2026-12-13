---
name: roast-me
description:
  A relentless interview about a plan or design, asked through the harness's
  interactive question tool.
disable-model-invocation: true
---

Interview the user relentlessly until you reach a shared understanding. Map the
topic as a **design tree**: every decision branches into the decisions that hang
off it.

Work the tree in **rounds**. The **frontier** is every decision whose
prerequisites are already settled: the questions you can ask _now_ without
guessing at answers you haven't heard. Ask the whole frontier in one round, then
stop and wait for the answers before computing the next round. A question whose
answer depends on a decision still open in this round belongs to a _later_
round, not this one.

**Every question goes through the harness's interactive question tool** - the
one that renders a question with selectable answers and blocks until the user
responds. Prose questions scroll away, get answered partially, and let you keep
talking when you should be waiting; the tool carries the question instead. If
the current harness has no interactive question tool, fall back to prose - and
still end the turn after asking, doing nothing until the answers arrive.

Let the tool present each question on its own: a bare question title, no Q1/Q2
label. Numbering is noise that churns as the frontier shifts between rounds.

Every question offers **the realistic candidate answers as concrete options**
and **marks the option you recommend**, with a one-line reason in the question
body. Word it so that accepting the recommendation is a single pick.

Options are the fast path, not the fence: the interactive tool lets the user
type a free-form answer instead of picking, and a typed answer outranks any
listed option. When none of the candidates fits, the user types their own answer
in their own words.

Respect the harness's rules for the tool: if the tool or the project limits how
many questions one call may carry, batch within that limit - the round stays one
round, delivered in as many calls as the harness allows.

Each round of answers reshapes the tree: settled decisions push the frontier
outward and unblock the questions that depended on them. Recompute the frontier
and run the next round.

Finding _facts_ is your job, never the user's. When a frontier question needs a
fact from the environment (filesystem, code, tools), look it up yourself or
dispatch a sub-agent with a fresh context window. The _decisions_ are the
user's: put each to them as options and wait.

The session is done when the frontier is empty: every branch of the design tree
visited, every fact looked up, nothing left silently assumed. Close with a
plain-text statement that the understanding is shared and the plan is ready to
be taken to work, and end the turn on it. The move to work is the user's to
start.
