---
description: The canonical selection-metadata (frontmatter) schema for context files, with field definitions agents use to decide what to read.
scope: knowledge
status: active
last_verified: 2026-06-01
read_when:
  - You are adding or editing frontmatter on a context file.
  - You need the meaning of the scope or status fields.
do_not_read_when:
  - You are writing transient in-session notes or a handoff (see handoff-docs.md).
---

# Selection Metadata Schema

When a file is likely to be selected independently, add frontmatter so an agent can decide whether to read it *before* loading the body. This is the single source of truth for that schema — other guides link here rather than restating it.

```yaml
---
description: One-sentence summary an agent can use before reading the file.
scope: project | module | feature | decision | knowledge
status: active | draft | stale | superseded
last_verified: YYYY-MM-DD
read_when:
  - Conditions where this file is relevant.
do_not_read_when:
  - Conditions where this file would be noise.
---
```

## Fields

- **description** — One sentence on what the file covers. The agent scans this to skip irrelevant files without reading them.
- **scope** — Where the file sits in the hierarchy: `project`, `module`, `feature`, `decision`, or `knowledge`.
- **status** — Lifecycle state:
  - `active` — current and trusted.
  - `draft` — incomplete; verify before relying on it.
  - `stale` — may still be useful but needs verification.
  - `superseded` — replaced; link to the replacement clearly.
- **last_verified** — `YYYY-MM-DD` the content was last checked against source.
- **read_when** / **do_not_read_when** — Concrete conditions that make selection cheap. Write them so a `do_not_read_when` match lets the agent confidently skip the file.

Existing files without frontmatter are still valid. Add this metadata gradually to files that agents must select carefully.
