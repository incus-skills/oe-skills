# INITIAL-CONDITIONS.md

## Baseline

- OE repository baseline: `558062ce6efa3e0cbbd5f67b6d37b2ed00565cd6` (master).
- skills-development submodule baseline: `0fd055ed472fab763f8e137256d00e664997bb3d`, pinning OE commit `558062c`.
- Instrument inventory: 26 core `SKILL.md` files.
- Historical `ffda085` message count of 28 is not the baseline; `bind-terrain` and `tension` are later additions.
- WFC allocation: 2 + 3 + 4 + 3 + 5 + 4 + 5 = 26.

## Policy source status — baseline discrepancy

The policy file at the baseline is `POLICY.md` (blob `d455ad47065bc0d535bdc490aec701a977a7831b`). Its visible numbered sections are 1–13; it contains Rule 7 but no separately labelled Rule 7a. The manual's previous description of 14 rules including 7a is therefore not established by the current source file.

The audit must use the policy text actually present at the pinned baseline. Do not invent a Rule 7a or silently renumber provisions. The orchestrator must resolve the rule-count/7a discrepancy before claiming that an audit has applied "14 rules". All provisions actually present, including Rules 11 and 13, must be considered; the earlier checklist omitted them.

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
- Adjacency count: incoming plus outgoing edges in baseline `SKILLS-TOPOLOGY.md`, available from the baseline.

As subsequent reports arrive, compare each newly audited skill with pass 1 skills. Both dimensions higher falsifies the ordering; only one higher challenges it. Record comparisons when evidence becomes available. Infer no counts for unaudited skills. On falsification, record the result, reorder remaining passes, and commit a snapshot.

## Auditor constraint

The first audit of `skills/traverse/SKILL.md` is observation-only. The auditor returns evidence, per-provision results, classification, and policy notes. It does not edit `SKILL.md`, `POLICY.md`, or `SKILLS-TOPOLOGY.md`. Revision is a separate operation after the observation is committed.

## Policy-inadequacy constraint

The auditor may flag a policy provision as ambiguous, inadequate, or unsuitable for a particular instrument. This produces a policy note; it does not change the skill's classification. The orchestrator collects notes and reviews policy adequacy at pass end. The auditor does not amend policy.

## What this experiment tests

Not merely: "Are the skills compliant with the policy?"

It asks: "What does applying the collection to itself reveal about the relationship between the instruments, their governing constraints, and the terrain they collectively describe?"

The experiment preserves discoveries about policy inadequacy, productive tension, inconsistent terrain descriptions, and vocabulary that may be performing rather than participating.
