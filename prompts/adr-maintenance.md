---
name: adr-maintenance
description: Run with context maintenance at regular intervals, or after a large refactor.
---

# ADR Maintenance

Review each Architecture Decision Record in docs/decisions/.

1. Read all ADRs and their current status.
2. For each accepted ADR, compare the decision against the code. Find out if the decision still holds.
3. Write each ADR that the code no longer obeys to ./ops/NOTES.md. Give the file and the symbol that shows the drift.
4. Set the status to deprecated for each ADR whose feature or pattern no longer exists.
5. Find each decision that a later decision replaced without a new ADR. Create the replacement ADR when the decision is significant.
6. Make sure each file in ./docs/ agrees with all accepted ADRs.

Drift has two causes. Either the code is wrong, or the ADR is stale. State which cause applies to each drift that you find. Change no code in this pass.
