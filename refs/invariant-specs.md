# Invariant Specifications

`docs/INVARIANTS.md` answers one question: what must always be true. Each row names a property, states whether the code enforces it today, and points to the check. It is the spec that "works as intended" is measured against, and the referee when code and docs disagree.

An ADR records a choice at one point in time. An invariant defines when the system is broken, across each later state and input.

## When to create one

Create one when silent incorrectness is expensive: contracts and protocols, payments and accounting, auth and access control, concurrency, and state machines. Skip it for CRUD apps, prototypes, and UI work.

## Structure

Start from [the template](../templates/invariants.md). Group rows by category. Give each row a stable ID that a test, a fuzz hook, a proof, a finding, and a commit can cite.

```markdown
## C: Conservation of value

| ID | Invariant | Status | Verification |
|----|-----------|--------|--------------|
| INV-C1 | Each claim path: `fee + net == gross` and `fee <= gross`. Enforced in `shared::calculate_claim_fee`. | ENFORCED | property test + proof |
| INV-C2 | Vault balance never drops below the reserve floor from automated debits. | PARTIAL (F4) | fuzz flow |
| INV-C3 | Renounce is terminal: locked config can never change. | GAP (F7) | model check after fix |
```

In the verification column, name the strongest layer that checks the property: unit test, property test, fuzz, gas or CU snapshot, static analysis, formal proof, model check, economic simulation, or runtime monitor.

Close the file with two sections:

- **Documented exceptions**: each deliberate deviation, with the ADR or owner decision that authorized it.
- **Trust assumptions**: what the spec takes on faith, such as dependencies, key custody, toolchain, finality, and runtime.

When the assurance toolbox is in use, this file is the property inventory and the toolbox is the verification playbook. Mined properties enter as CANDIDATE only. The [invariants-bootstrap](../prompts/invariants-bootstrap.md) workflow writes canonical rows.

## Writing rows

- State a property over all states, not a step. "`a + b == total` always" is checkable. "The handler adds b to a" narrates code.
- Make it falsifiable. If you cannot describe an input that breaks it, sharpen it.
- One claim per ID, so that a half failure cites cleanly.
- Report status honestly. A GAP with an ENFORCED label is worse than no spec, because it hides risk.
- Tie each row to the function or account that owns it. Do not transcribe code.

## Maintenance

- A change that touches an enforcement site re-checks the affected rows in the same pull request. A change that alters an invariant on purpose edits this file in the same diff.
- Name each test after its invariant, such as `prop_inv_c1_*`, so that coverage is greppable. The ID lives in the test name, not in a comment.
- A status upgrade lands with the fix and cites the finding that opened the gap.
