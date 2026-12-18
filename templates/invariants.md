# Invariants

What must always be true in this system, for each input, each order, and each
caller. Each row is a falsifiable property with a stable ID that a test, a fuzz
hook, a proof, a finding, and a commit can cite. When the code and this file
disagree, one of them is wrong. Fix that one in the same change.

## Status legend

| Status | Meaning |
|--------|---------|
| ENFORCED | A check exists at the cited location |
| STRUCTURAL | Impossible by construction (types, derivation, runtime rules) |
| PARTIAL | Enforced with a known gap (cite the finding) |
| GAP | Not enforced yet (cite the finding) |
| CANDIDATE | Mined or proposed only. Not human-approved. Not safe to trust |

## <Letter>: <Category, for example Conservation of value>

| ID | Invariant | Status | Verification |
|----|-----------|--------|--------------|
| INV-<L>1 | <Precise property over all states, tied to the function or module that owns it> | | <unit / property / fuzz / gas or CU / static / proof / model check / economic sim / runtime> |

<!-- Repeat per category: conservation, authorization, sequencing and replay,
     state machine, arithmetic, gas or CU, upgrade or migration, economic,
     finality or crediting, plus other domain categories -->

## Candidates

Optional holding area for discovery output before approval.
Move approved rows into a category table. Delete falsified rows or log them as rejected.

| ID | Candidate statement | Source | Falsification attempt |
|----|---------------------|--------|------------------------|
| INV-X? | <Likely property> | <fuzz ghost / InvCon / LLM / Daikon> | <pending / failed / passed> |

## Documented exceptions

Each deliberate deviation, with the ADR or the owner decision that authorized it.
A reader then does not read a deviation as a bug.

- <Exception>, authorized by <ADR or decision>

## Trust assumptions

What the invariants take on faith. An invariant holds only while these hold.

- <External dependency, key custody, toolchain, finality model, runtime assumption>

## Maintenance

- A change that touches an enforcement site re-checks the affected rows in the same pull request.
- Name each test after the invariant that it checks, such as `prop_inv_c1_*`, so that coverage is greppable.
- A status upgrade lands with the fix, and cites the finding that opened the gap.
- Never promote CANDIDATE to ENFORCED without a falsification attempt and an owner approval.
