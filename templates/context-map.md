# <Project> Context

<!-- One paragraph: what this project is, and the deployment reality. A new
     agent reads this first, so keep it to the facts that change decisions. -->

## Start Here

<!-- The two or three files that nearly every task needs. Give the reason to
     read each one, not only its name. -->

- [Architecture](ARCHITECTURE.md): the system overview and the boundaries.
- [Technical Spec](TECHNICAL-SPEC.md): the goals, the constraints, and the open questions.

## Read When Needed

<!-- The conditional layer. State the condition, so that an agent can skip each
     entry with confidence. -->

- [Architecture Notes](architecture/): read before you change a module. Covers the module patterns.
- [Knowledge Files](knowledge/): read when you use one of the technologies listed there.
- [Requirements](requirements/): read when you build or change a feature.
- [Decisions](decisions/): read when you question why the system has its current shape.
- [Invariants](INVARIANTS.md): read before you edit value-moving or safety-critical code.

## Do Not Read By Default

<!-- The transient layer, outside the default context path. Name it, so that an
     agent knows it exists and still leaves it alone. -->

- `ops/handoffs/`: the state of paused work.
- `ops/gotchas.md`: the inbox of unrouted surprises.
- `ops/context-probes.md`: the test questions for this map.

## Keeping This Current

Run `/context-maintenance` each month, and after each large refactor. This map
is the entry point for each probe, so a stale map breaks the whole graph.
