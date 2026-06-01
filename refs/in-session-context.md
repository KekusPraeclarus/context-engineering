---
description: Managing the live context window during a single task — phased workflow, context budget, compaction, note-taking, and sub-agents.
scope: knowledge
status: active
last_verified: 2026-06-01
read_when:
  - You are mid-task and the live window is filling, or planning a non-trivial change.
  - You are deciding when to compact, take notes, or delegate to a sub-agent.
do_not_read_when:
  - You are authoring durable docs or knowledge files rather than managing a live session (see writing-context-files.md).
---

# Managing In-Session Context

Most of this skill is about *durable* project context (docs, knowledge files, ADRs). This guide is about the *live* context window during one task. The two are complementary: good durable docs make selection cheap, but a long task still needs active management to avoid context rot.

This is guidance, not an automated pipeline. Apply the parts that fit the task and skip the rest.

## Phased Workflow: Research → Plan → Implement

For any non-trivial change, separating phases keeps each context window focused and catches misunderstandings before they become wrong code. A single misread during research can produce thousands of bad lines.

1. **Research** — Understand the system before changing it. Identify the relevant files, data flow, and constraints. Capture findings as a compact note (file paths, line references, a short system overview) rather than pasting large blocks of code or verbose tool output.
2. **Plan** — Produce a concrete plan: what changes, where, and how it will be verified. Review the *plan* for correctness — this is far cheaper than reviewing a large diff after the fact.
3. **Implement** — Execute the plan, keeping the working context lean. Mark tasks done and drop their detail as you move on.

The payoff is asymmetric: effort spent on research and planning returns far more than effort spent on the implementation itself.

## Keep the Working Context Lean

Treat context utilization as a budget. Aim to leave clear headroom rather than running near the limit, where recall and reasoning degrade. Practical levers:

- Keep only what the *next* step needs in active context.
- Filter and trim tool output at the moment you read it — keep the conclusion, not the raw dump.
- Prefer reading a file's index, signature, or relevant section over the whole file.

## Compaction

When a long session approaches the context limit, summarise the work so far and continue from that summary plus the few most relevant files. Compaction is the first lever for long-horizon coherence.

- **Maximise recall first, then precision** — capture every decision, unresolved problem, and constraint, then trim the redundant parts.
- **Preserve** architectural decisions, open bugs, and key implementation details.
- **Discard** resolved tool calls and stale output — once a result is acted on, the raw output rarely needs to stay.

For work that spans sessions or hands off to another agent, write a [handoff document](handoff-docs.md) instead of relying on chat history.

## Structured Note-Taking

For tasks with clear milestones, persist progress to a file (a scratchpad or `NOTES.md`) outside the context window and pull it back when needed. This survives compaction and context resets, letting the agent track objectives and dependencies across many turns without holding everything in memory.

## Sub-Agents for Isolation

When a sub-task needs deep, token-heavy exploration (broad search, analysing an unfamiliar module), delegate it to a sub-agent with its own clean context window. The sub-agent explores extensively but returns only a distilled summary, so the detailed search context never pollutes the main thread.

Keep delegation shallow and purposeful — deeply nested agent chains multiply token cost and coordination overhead. Use a sub-agent when isolation clearly pays for itself, not by default.

## Just-in-Time Retrieval

Default to lightweight references (file paths, queries, links) and load the underlying content only when a step needs it. Folder structure, naming, and timestamps are themselves signal — let the agent navigate to relevant context rather than preloading everything. Retrieve up front only the small, stable core that nearly every step needs.
