---
name: context-engineering
description: Use when you create, place, audit, or maintain project context files (docs/, ops/, AGENTS.md, .cursor/rules, INVARIANTS.md, ADRs, knowledge files, handoffs), or when a session surprise needs capture.
---

# Context Engineering

Load the smallest set of high-value context that the task needs. Measure a context graph by what an agent correctly skips. Follow only the branch below that fits the task. A workflow runs the task from end to end. Read a ref only when the workflow does not cover the case.

## Conventions

[conventions](refs/conventions.md) holds the `docs/` and `ops/` layout, the context map, the frontmatter schema, the writing rules, knowledge files, ADRs, handoffs, and trust boundaries. Read it before you create or move any durable file.

## Routing

- **New project**: [new-project-bootstrap](prompts/new-project-bootstrap.md).
- **Unfamiliar area**: [directory-investigation](prompts/directory-investigation.md).
- **New feature**: [feature-context-setup](prompts/feature-context-setup.md).
- **Technology the model can get wrong**: [knowledge-file-bootstrap](prompts/knowledge-file-bootstrap.md).
- **Significant decision**: [adr-creation](prompts/adr-creation.md).
- **What must always be true** (funds, access control, safety): [invariants-bootstrap](prompts/invariants-bootstrap.md), with [invariant-specs](refs/invariant-specs.md). Before you edit value-critical code, read the project's own `docs/INVARIANTS.md`.
- **Rule or doc placement, always-on size**: [rules-layer](refs/rules-layer.md).
- **A session surprise** (a correction, a misleading name, hidden destructive behavior, a wasted search, an assumption that failed late): [capture-on-surprise](refs/capture-on-surprise.md). Write the entry at once.
- **End of session**: [session-learning](prompts/session-learning.md).
- **Periodic audit**: [context-maintenance](prompts/context-maintenance.md), which runs [adr-maintenance](prompts/adr-maintenance.md) and [context-probes](refs/context-probes.md).

Each workflow also runs as a slash command, such as `/session-learning`.

`scripts/lint.sh <project>` checks links, freshness stamps, the gotchas inbox, and the always-on size. Run it before any manual review. `ops/context-lint-exceptions` lists path prefixes that skip the punctuation check.
