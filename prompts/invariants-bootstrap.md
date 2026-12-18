---
name: invariants-bootstrap
description: Run on value-moving or safety-critical code to create or update docs/INVARIANTS.md.
---

# Invariants Bootstrap

Create or update docs/INVARIANTS.md. This file is the single source of truth for what must always be true in this codebase.

Read the [invariant specs reference](../refs/invariant-specs.md) first. Start from the [template](../templates/invariants.md).

When this repo uses the assurance toolbox, also skim [invariant discovery](~/.cursor/skills/assurance-toolbox/research/invariant-discovery.md). Discovery can feed candidates. This command still owns what becomes canonical.

1. Find the properties that must hold for all states and all inputs. Group them by category. Start from conservation of value, authorization, sequencing and replay, state machine, and arithmetic. Add categories this code needs, such as gas or compute budgets, upgrade and migration, economic safety, and finality or crediting rules.

2. For each property, trace the code and find where the code enforces it, or where the code must enforce it. Give each property:
   - A stable ID in the form INV-<CATEGORY><N>.
   - A precise statement that a test can falsify.
   - A status: ENFORCED, STRUCTURAL, PARTIAL, GAP, or CANDIDATE.
   - A verification method that suits this stack. Prefer the strongest honest method in play: unit test, property test, fuzz campaign, gas or CU snapshot, static analysis, formal proof, model check, economic simulation, or runtime assertion or monitor.
   - The file and the symbol that holds the check, when one exists.
   - Optional links to story, Gherkin, or QA IDs when a traceability matrix exists.

3. Report each status honestly. A gap with an ENFORCED label is poisoned context, because it hides risk. Cite the finding or the follow-up task that tracks each PARTIAL row and each GAP row. Use CANDIDATE only for mined or AI-proposed properties that are not human-approved yet. Never promote a CANDIDATE to ENFORCED without a falsification attempt and my approval.

4. If discovery output or fuzz ghosts suggest new properties, list them under a Candidates section or with CANDIDATE status. Try to falsify each one before you ask me to approve it.

5. Close the file with a Documented exceptions section and a Trust assumptions section. Follow the reference and the template. Include toolchain, finality, key custody, and dependency assumptions that the invariants need.

6. Name each test after the invariant that it checks, so that a search finds the coverage. Use names such as prop_inv_c1_*. Put the ID in the test name, not in a comment. Prefer the same ID in proof harness names when those gates exist.

Write a statement that a test can falsify. If you cannot state the condition that breaks the property, the statement is too vague to keep.

If the intended behavior of a property is unclear, ask me. Do not guess. An incorrect invariant is worse than a missing one, because later work trusts it.
