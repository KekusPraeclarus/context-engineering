---
name: feature-context-setup
description: Run at the start of work on a new feature.
---

# Feature Context Setup

I am about to implement [FEATURE NAME].

1. Create docs/requirements/[feature-name].prd.md from the [template](~/.cursor/skills/context-engineering/templates/feature.md).

2. Update the files in ./docs/ if this feature adds a new pattern or a new architectural decision.

3. Record the affected modules, the trust boundaries, the security constraints, and each doc that a later agent must read before it changes this feature.

4. If docs/INVARIANTS.md exists, add or update each invariant that this feature creates or affects. Cover value, authorization, sequencing, and state machine properties. Give the status and the verification method. See [invariants bootstrap](./invariants-bootstrap.md).

5. List the parts of the requirement that the current code cannot support, and the parts that need a decision from me.

Write down each assumption that you make. Ask me to confirm the assumptions before the implementation starts, because an assumption fixed now costs less than a rewrite later.
