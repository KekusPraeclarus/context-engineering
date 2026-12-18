# Context Probes

A probe suite is a regression test for the context graph: 5 to 15 golden questions that a new agent must answer from the docs alone. It lives at `ops/context-probes.md`, so the answers never leak into a normal session. Start from [the template](../templates/context-probes.md).

## Types

- **recall**: find a documented fact. "What package manager does this repo mandate?"
- **artifact**: name the files that a described change touches. "Which files change to add a claim path?"
- **continuation**: state the next step of open work. "What is the next assurance phase, and where is it tracked?"

The expected column gives a pointer (a file, a section, or an ID) or a short fact. It gives enough to grade, not a model answer.

## Running

1. Answer each probe from the context map with a fresh subagent, because it truly lacks your session context.
2. Grade the answer against the expected pointer. Record the result and the date.
3. Treat a failure as a broken path, not missing knowledge. Fix the map entry, the `description`, the file split, or the index. Then run the probe again.

## Writing

- Derive each probe from a real failure, so the suite grows where the graph breaks.
- One fact per probe.
- Probe what is expensive to miss: invariants, deployment reality, destructive commands, and facts that agents guess wrong in silence.
- Update the expected pointer when the architecture moves.
