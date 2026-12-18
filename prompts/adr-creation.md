---
name: adr-creation
description: Run after you make a significant technical or architectural decision.
---

# ADR Creation

We decided [DECISION SUMMARY].

Record this decision in docs/decisions/.

1. Read the existing files in docs/decisions/ and get the next ADR number.
2. Create the file [NUMBER]-[slug].md from the [template](~/.cursor/skills/context-engineering/templates/adr.md).
3. Complete these sections:
   - Context: the problem or the situation that caused the decision.
   - Decision: what we chose, and how it operates.
   - Consequences: what becomes easier, and what becomes more difficult.
   - Alternatives: each option we rejected, and the reason.
4. Set the status to accepted.
5. If this decision replaces an ADR, set the status of the old ADR to superseded by [NEW NUMBER].
6. Update each file in ./docs/ that must show this decision.
7. If this decision creates, relaxes, or permits an exception to a property in docs/INVARIANTS.md, update that invariant or its documented exceptions section. Cite this ADR.

Record the decision, not the debate. If you cannot state the consequences, ask me before you write the file.
