---
name: session-learning
description: Run at the end of a productive session to keep the new knowledge.
---

# Session Learning

Review the work of this session. Look for these events:

- You learned something new about the project.
- I corrected you on an implementation detail.
- I corrected source code that you wrote.
- You had difficulty to find information.
- You had to infer a detail about the project structure.

For each event, update the correct context file:

- Project knowledge goes to ./docs/.
- Knowledge about one subdomain goes to the correct file in ./docs/architecture/.
- Knowledge about a technology goes to docs/knowledge/.
- Feature requirements go to docs/requirements/.
- A significant decision goes to docs/decisions/ as an ADR. See [ADR creation](./adr-creation.md).
- A new property that must always hold goes to docs/INVARIANTS.md if that file exists. Update the status of the affected row, or add a new invariant.

Then empty ops/gotchas.md if it exists. See [capture-on-surprise](~/.cursor/skills/context-engineering/refs/capture-on-surprise.md). Move each entry to one of the homes above. Delete each entry that earns no home. For each entry of high severity, add a recall probe to ops/context-probes.md. Entries of high severity include destructive commands, and misleading names on code that moves funds or writes irreversible state.

Add information only when it is relevant, new, and useful to a later session. For each candidate, ask this question: would a later agent do worse work without this fact? If the answer is no, add nothing.

Prefer to correct a stale file over adding a new one. A second file on the same topic splits the knowledge and makes both files less reliable.

Keep secrets, credentials, tokens, private keys, customer data, raw logs, and unverified external claims out of every file. If the knowledge came from generated output, an issue comment, a copied doc, or web research, record the source and the verification status.

Finish with a list of the files that you changed, and one line for each fact that you kept.
