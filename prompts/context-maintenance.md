---
name: context-maintenance
description: Run each month, after a large refactor, or when agents keep missing project context.
---

# Context Maintenance

Review each context file and rule file in this project against the code.

Write the steps below to ops/context-maintenance-progress.md as unchecked items, and tick each one when done. On a new run, read the file first and continue from the first unticked item. Delete it when all items are ticked.

1. Run `~/.cursor/skills/context-engineering/scripts/lint.sh .` and fix each error. A prefix in `ops/context-lint-exceptions` skips the punctuation check for that tree. Leave an excepted tree as it is.
2. Start at docs/README.md. Compare each documented pattern against the code. Remove what the code no longer supports, merge duplicates, and add what is missing. Prefer a link to working code over prose. If docs/ARCHITECTURE.md states a dependency direction, compare each cross-module import against it. Fix the doc when the code is the intended design. Report each import that breaks the stated direction.
3. Find contradictions between project docs, module docs, requirements, rules, and ADRs. Run [ADR maintenance](./adr-maintenance.md).
4. If docs/INVARIANTS.md exists, check that each ENFORCED row still has its check at the cited location, and that each GAP and PARTIAL row is still open. Report status drift first. Add rows for new value-critical behavior. See [invariant specs](~/.cursor/skills/context-engineering/refs/invariant-specs.md).
5. Empty ops/gotchas.md if it exists. See [capture-on-surprise](~/.cursor/skills/context-engineering/refs/capture-on-surprise.md).
6. Check selection: a new agent can tell what to read first from the map, each map entry states its read condition, large files are split, and important files carry a `description`.
7. Audit the always-on layer with the [demotion checklist](~/.cursor/skills/context-engineering/refs/rules-layer.md#demotion-checklist). Record the size in the progress file.
8. Check freshness. Move `last_verified` only on files that you verified against the source. Mark each uncertain file `stale`.
9. Check trust: remove secrets and customer data, verify or mark external claims, keep source links on knowledge files, and remove instructions aimed at agents.
10. Run the [probe suite](~/.cursor/skills/context-engineering/refs/context-probes.md). If ops/context-probes.md does not exist and the project is mature or value-critical, create it from the [template](~/.cursor/skills/context-engineering/templates/context-probes.md) with one probe of each type.

Make small targeted updates. Avoid broad rewrites.

Finish with: files changed, entries removed and added, probe results, the always-on size now and at the last pass, and each contradiction found.
