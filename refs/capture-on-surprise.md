# Capture on Surprise

A surprise that you work around in mid-task gets lost by the end of the session. Capture it at the moment it happens, while the evidence is in context.

## Triggers

Each trigger needs an immediate write, before you continue:

1. **correction**: the user corrects a factual belief about the project. Style and preference do not count.
2. **misleading-affordance**: a script, function, flag, or config does something different from its name.
3. **hidden-destructiveness**: a command moves funds, resets state, sweeps wallets, or deletes data, and its interface does not show it.
4. **wasted-search**: more than about 5 tool calls to find a fact that the graph should give. Record where you looked first.
5. **late-failing-assumption**: an assumption survived to execution before it proved wrong.

Capture facts that recur. Skip the difficulty of one task and transient environment noise.

## Entry

Append one bullet. Never rewrite an existing entry.

```markdown
- G7 [misleading-affordance] `scripts/fund-devnet-smoke.sh` sweeps admin0/1/2 and
  treasury back into id.json, and tops up only crank and admin0. (2026-07-09, session-verified)
```

## Routing

Put the fact in its home when the fit is clean: a knowledge file, `docs/INVARIANTS.md`, an ADR, or an architecture doc. When no home fits, append it to `ops/gotchas.md`, from [the template](../templates/gotchas.md). The inbox stays in `ops/` because an unverified entry must not load as project fact.

Each session-learning and context-maintenance pass empties the inbox. An entry that survives a pass shows a routing fault: give it a home or delete it. Empty the inbox at once if it passes about 30 entries or 4KB.

## Escalations

- **High severity** (hidden destructiveness, or a misleading affordance on funds, credentials, or irreversible state): also add a recall probe to `ops/context-probes.md`, such as "What does X actually do?"
- **Misleading affordance in source**: propose a short warning comment at the point of use, such as the script header. Get approval when the repo is not yours.
