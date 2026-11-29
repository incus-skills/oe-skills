# INITIAL-CONDITIONS.md

## Baseline

- OE repository baseline: `558062ce6efa3e0cbbd5f67b6d37b2ed00565cd6` (master).
- skills-development submodule baseline: `0fd055ed472fab763f8e137256d00e664997bb3d`, pinning OE commit `558062c`.
- Instrument inventory: 26 core `SKILL.md` files.
- Historical `ffda085` message count of 28 is not the baseline; `bind-terrain` and `tension` are later additions.
- WFC allocation: 2 + 3 + 4 + 3 + 5 + 4 + 5 = 26.

## Policy source status — baseline discrepancy

The policy file at the pinned OE revision `bff2a1df2a9a5ba10520819bf9d291c6c49611c5` is `POLICY.md` (blob `d455ad47065bc0d535bdc490aec701a977a7831b`). It contains 13 numbered provisions (as of `bff2a1d`). The protocol references “all numbered provisions in POLICY.md,” not a fixed count. The count is derived from the policy file at audit time; if the file changes, the derived count changes with it.

There is no separate Rule 7a. The conditionality principle is absent from the policy. It is a separate policy-level finding, not an operative sub-clause of Rule 7. Rules 11 and 13 are numbered provisions and must be examined; their omission from the original checklist is resolved by the protocol's instruction to examine every numbered provision. No separate count reconciliation gate remains.

## Topology baseline observation

The topology file is the version at OE baseline `558062c`. Its current graph does not show an explicit `map-entropy` node, although `map-entropy` is in the 26-skill inventory. Preserve this as an observed topology discrepancy. Do not modify the topology as part of the observation-only first audit or silently infer the missing node's relationships.

## Classification states

- **Converged:** every applicable provision passes with specific evidence.
- **Fluid:** demonstrated policy violation (rule, exact text, reasoning) or unresolved structural instability (specific edge/cycle/gate/adjacency, observed break/contradiction, and why a single revision cannot resolve it without new instability).
- **Uncertain:** insufficient evidence; state the provision and exact evidence gap. No revision.
- **Design exception:** intentional departure with rationale in the skill, or an identified tension between provisions resolved by prioritising one. No automatic revision; flag policy implications.

A structural instability that also demonstrably violates a policy provision is classified under the policy-violation basis. "Unusual" is not evidence. Uncertain is not Fluid.

## Ordering status

Provisional traversal hypothesis, not verified dependency ordering. Compare two dimensions separately:
- Applicable policy-rule count: non-trivial provisions actually tested, available only after audit.
- Adjacency count: incoming plus outgoing edges in the baseline `SKILLS-TOPOLOGY.md`, available from the baseline.

As subsequent reports arrive, compare each newly audited skill with pass 1 skills. Both dimensions higher falsifies the ordering; only one higher challenges it. Record comparisons when evidence becomes available. Infer no counts for unaudited skills. On falsification, record the result, reorder remaining passes, and commit a snapshot.

The Rule 5 topology revision adds two directed edge instances: `traverse → diagram` (convergence decision + complete evidence record) and `diagram → traverse` (persisted evidence available). The existing `traverse → diagram` code-change edge and `diagram → traverse` gradient-shift edge remain distinct transitions. Consequently, current adjacency counts change from 19 to 21 for `traverse`, and from 2 to 4 for `diagram`. The historical audit and ordering comparisons retain their baseline adjacency counts; these current counts describe the revised topology and must not be substituted into baseline audit reports.

| Audited skill | Applicable provisions | Baseline adjacency | Revised topology adjacency |
|---|---:|---:|---:|
| `traverse` | 13 | 19 | 21 |
| `reconstruct` | 13 | 3 | 3 |
| `diagram` | 13 | 2 | 4 |
| `constrain` | 12 | 6 | 7 |

The applicable-provision and baseline-adjacency columns preserve the committed audit measurements. The revised-topology column is a current structural measurement, not a retroactive change to those reports.

## Auditor constraint

The first audit of `skills/traverse/SKILL.md` is observation-only. The auditor returns evidence, per-provision results, classification, and policy notes. It does not edit `SKILL.md`, `POLICY.md`, or `SKILLS-TOPOLOGY.md`. Revision is a separate operation after the observation is committed.

## Policy-inadequacy constraint

The auditor may flag a policy provision as ambiguous, inadequate, or unsuitable for a particular instrument. This produces a policy note; it does not change the skill's classification. The orchestrator collects notes and reviews policy adequacy at pass end. The auditor does not amend policy.

## What this experiment tests

Not merely: "Are the skills compliant with the policy?"

It asks: "What does applying the collection to itself reveal about the relationship between the instruments, their governing constraints, and the terrain they collectively describe?"

The experiment preserves discoveries about policy inadequacy, productive tension, inconsistent terrain descriptions, and vocabulary that may be performing rather than participating.


## Policy-level finding — conditionality principle absent

The conditionality principle (skill-dissolution monitoring) was intended to be within the scope of Rule 7, but it is absent from the pinned `POLICY.md` text (blob `d455ad47065bc0d535bdc490aec701a977a7831b`). This is a property of the policy baseline, not a finding against `traverse` or any individual skill. The Rule 7 uncertainty recorded in the first audit is therefore an expected consequence of the policy source being thinner than the intended design; it is not an auditor error. Subsequent auditors must not report the absence as a new skill-level defect or invent a compliance test for text that is not present in the policy. Preserve the distinction between the intended principle and the actual pinned policy until a separate policy-level revision is authorised.

This finding does not add a numbered provision and does not change the 13-provision audit basis. It is recorded as a baseline policy gap for review after pass 2.


## Rule 4 adequacy review — no amendment

Rule 4 was reviewed for policy adequacy after the first two audit passes. Its outcome-statement form is retained:

> Every persisted output must be re-derivable by a new agent with no conversation context.

The finding is that Rule 4 is adequate as written. The operational gap is in the audit method, not the normative property. The bounded, output-relative reconstruction trial and its anti-interpretation qualifications are defined in `agents/policy-auditor.md` under "Bounded reconstruction trial (Rule 4)".

No policy amendment or skill revision is triggered by this adequacy review. The existing **Uncertain** findings for `reconstruct` and `constrain` remain unchanged until the trial is applied to their persisted outputs. Defining the method does not itself resolve those findings.
