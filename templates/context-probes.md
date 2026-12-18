# Context Probes

Golden questions that a new agent answers from the context graph alone.
Run them during context maintenance. Treat each failure as a selection fault, not
as a gap in the knowledge.
See `~/.cursor/skills/context-engineering/refs/context-probes.md`.

| ID | Type | Question | Expected pointer or fact | Last result | Date |
|----|------|----------|--------------------------|-------------|------|
| P1 | recall | | | | |
| P2 | artifact | | | | |
| P3 | continuation | | | | |

## Failure log

Record each failed run, and the graph repair that fixed it. A pattern of repeat
breakage then becomes visible.

- YYYY-MM-DD, P_n failed: <why the path broke>. Fix: <map entry / frontmatter / split>
