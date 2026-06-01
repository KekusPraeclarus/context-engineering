---
description: Managing context token budgets — sizing guidelines, splitting strategies, and creating knowledge files via research.
scope: knowledge
status: active
last_verified: 2026-06-01
read_when:
  - You are deciding how big a file or domain should be, or trimming tool output to stay in budget.
  - You need to choose what to keep versus drop to stay within the token budget.
do_not_read_when:
  - You are navigating a large multi-file knowledge domain and need graph or MOC structure (see progressive-disclosure.md).
---

# Token Efficiency

Context competes for the same token budget as your conversation. Manage it carefully:

- Keep individual context files small — see the [sizing guidelines](knowledge-files.md#sizing-guidelines) for the canonical thresholds
- Split large knowledge documents by topic (e.g. `auth-policies.md`, `query-language.md`, `thing-models.md`)
- Use references and file paths as handles, then load detailed content just in time
- Use wikilinks references to trigger loading context conditionally rather than stuffing everything into large files
- Remove obsolete information promptly
- Prefer concise, structured formats over prose
- If preserving raw logs, long tool output, and large research notes, do so outside the default context path

## When Context Gets Too Large

When a knowledge file crosses the split threshold in the [sizing guidelines](knowledge-files.md#sizing-guidelines), split it by subtopic and front it with an index. The canonical splitting strategy lives in [knowledge-files.md](knowledge-files.md#splitting-strategy).

## Structuring Large Knowledge Domains

When a domain spans many interconnected concepts, splitting by subtopic alone is not enough — the agent still loads files it does not need. Use [progressive disclosure and skill graphs](progressive-disclosure.md) to let the agent navigate to only the relevant pieces.

## Compressing Work in Progress

For managing the live context window during a task — compaction, note-taking, sub-agents, and the Research → Plan → Implement workflow — see [in-session context](in-session-context.md).

For long tasks, keep a short [handoff document](handoff-docs.md) instead of relying on chat history. Do not preserve raw tool output unless it is directly needed — summarise the conclusion and keep a path, command, URL, or artifact reference so future agents can re-open the source.

## Creating Knowledge Files via Research

For niche technologies the AI may hallucinate about, research and verify before storing. The full Research → Validate → Review → Store → Evolve workflow is in [knowledge-files.md](knowledge-files.md#creation-and-maintenance-workflow).
