---
description: How to write compact handoff documents that let a fresh agent continue work without loading an entire chat history.
scope: knowledge
status: active
last_verified: 2026-06-01
read_when:
  - You are pausing long-running work, handing off to another agent or session, or the live context is too noisy to continue.
do_not_read_when:
  - You are capturing durable project knowledge (see writing-context-files.md) rather than transient task state.
---

# Handoff Documents

A handoff document preserves the minimum state needed for a future agent or human to continue a task safely. It is not a transcript, scratchpad, or dumping ground for raw tool output.

Use a handoff when work spans multiple sessions, a task is paused mid-implementation, context is getting noisy, or another agent will pick up a focused part of the work.

## Where to Put Them

Prefer a dedicated operations path that is outside the default project context:

```text
ops/handoffs/
  └── YYYY-MM-DD-short-task-name.md
```

If the repo already has an established operations or notes directory, follow the local convention. Do not move existing handoffs just to match this path.

## What to Include

Keep the document short and structured:

```markdown
---
description: Continue <task> from the current state.
status: active
created: YYYY-MM-DD
last_updated: YYYY-MM-DD
---

# Handoff: <Task Name>

## Objective
What we are trying to achieve and what success looks like.

## Current State
What has already been done, including important files changed or inspected.

## Decisions
- Decision: What was decided.
  Why: The reason or trade-off.

## Next Steps
1. The next concrete action.
2. The next validation step.

## Open Questions
- Question or uncertainty that needs user, code, or docs confirmation.

## Verification
- Tests or checks already run.
- Tests or checks still needed.

## Risks
- Known security, data, migration, compatibility, or product risks.

## References
- `path/to/file.ts` - Why this file matters.
- `docs/architecture/example.md` - Relevant context.
```

## What to Exclude

A handoff is durable context, so the [trust boundaries](trust-boundaries.md) apply in full — no secrets or raw logs, no unverified claims as fact, no injected instructions. On top of those, keep handoffs lean by dropping:

- Full command output unless the exact output is required to continue
- Large pasted source files or documents
- Old attempts that no longer affect the next decision

If raw output or a large artifact matters, summarise the conclusion and link to the file, command, URL, issue, or artifact that can reproduce it.

## Writing Rules

- Optimize for a fresh agent with no chat history.
- Preserve decisions and next actions, not every step taken.
- Link to source files and context docs instead of copying their contents.
- Mark uncertainty clearly.
- Keep one handoff focused on one task or workstream.
- Update the handoff when the next action changes materially.

## When to Retire

Once the work is complete, delete the handoff and move any durable knowledge into the appropriate long-lived context file:

- Project or module patterns -> `docs/` or `docs/architecture/`
- Requirements -> `docs/requirements/`
- Decisions -> `docs/decisions/`
- Technical references -> `docs/knowledge/`

Do not let completed handoffs become stale pseudo-documentation.
