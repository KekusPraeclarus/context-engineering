---
description: Core principles of context engineering - why we do it, the four pillars, and how to measure success.
scope: knowledge
status: active
last_verified: 2026-06-01
read_when:
  - You are starting with the skill or deciding why to invest in context engineering.
  - You need the failure-mode, four-pillar, or management-loop vocabulary.
do_not_read_when:
  - You already know the why and need a concrete workflow or template (see the routing section in SKILL.md).
---

# Context Engineering Principles

Context engineering is the deliberate practice of curating, structuring, and managing the knowledge available to AI assistants so they produce accurate, project-specific output.

## Core Principle

AI assistants excel at general problems but fail at project-specific tasks because they lack your context.
Context engineering closes that gap by systematically providing the "who, what, where, and why" of your codebase.

## Why Context Is Finite

The goal is not "load more context" — it is the smallest set of high-signal tokens that makes the desired outcome likely. Three forces make this a hard constraint, not a style preference:

- **Attention budget** — A model attends to every token against every other token. Adding low-value tokens dilutes attention on the ones that matter, so each addition has a real cost.
- **Context rot** — As the window fills, recall and long-range reasoning degrade. This is a gradient, not a cliff, but it appears in every model. A bloated window produces worse output than a lean one, even when everything technically "fits".
- **Diminishing returns** — Beyond the high-signal core, extra context trades attention for marginal coverage.

This is why a well-engineered context graph is measured by what the agent correctly *skips*, not by how much it loads.

## Failure Modes to Design Against

Naming the failure modes makes it clear *why* the four management actions matter:

- **Poisoning** — A hallucination or wrong assumption enters context and is later treated as fact. (Counter: [trust boundaries](trust-boundaries.md), verification.)
- **Distraction** — Volume of context crowds out the signal the task needs. (Counter: select, compress.)
- **Confusion** — Irrelevant-but-plausible context steers the response off course. (Counter: isolate, just-in-time loading.)
- **Clash** — Two parts of context contradict each other. (Counter: maintenance, single source of truth.)

## Working Principles

- **Smallest high-signal set** — Minimal does not mean short. Include everything needed to succeed and nothing that competes for attention.
- **Just-in-time over preloading** — Prefer references (paths, indexes, descriptions) the agent can expand on demand over dumping content up front.
- **Treat durable docs as living** — Context files are inputs to every future session. Keep them accurate, auditable, and free of secrets or unverified external claims.

## The Four Pillars (Knowledge Types)

1. **Project Architecture Knowledge** — class hierarchies, design patterns, naming conventions.
2. **Product Requirements Documentation** — user stories, acceptance criteria, business logic.
3. **Deep Technical Knowledge** — niche libraries, recent API changes, complex algorithms.
4. **Architecture Decision Records** — key choices, trade-offs, alternatives rejected.

## The Context Management Loop

These four actions repeat every turn — the curation phase happens each time you decide what to pass to the model, not once at the start.

1. **Write** - Capture important information to persistent files.
2. **Select** - Load only the context relevant to the current task.
3. **Compress** - Summarise and filter to stay within token budgets.
4. **Isolate** - Separate context domains to prevent cross-contamination.

For managing the live context window during a single task (phased workflow, compaction, note-taking, sub-agents), see [in-session context](in-session-context.md).