# INITIAL-CONDITIONS.md

## Baseline

- OE repository baseline: `558062ce6efa3e0cbbd5f67b6d37b2ed00565cd6` (master).
- skills-development submodule baseline: `0fd055ed472fab763f8e137256d00e664997bb3d`, pinning OE commit `558062c`.
- Instrument inventory: 26 core `SKILL.md` files.
- The historical count of 28 at initial commit `ffda085` includes `bind-terrain` and `tension`; both are deliberately deferred from the current 26-instrument operational baseline until external application creates the condition for their entry.
- Initial audit pass allocation: 2 + 3 + 4 + 3 + 5 + 4 + 5 = 26.
- WFC was used as a shorthand label in early drafts and has been removed from current operational terminology; its operational content remains self-contained in Rule 10 and the constraint-ordering procedures. Earlier audit reports retain contemporaneous wording.

## Policy source status — baseline discrepancy

The policy file at the pinned OE revision `bff2a1df2a9a5ba10520819bf9d291c6c49611c5` is `POLICY.md` (blob `d455ad47065bc0d535bdc490aec701a977a7831b`). It contains 13 numbered provisions (as of `bff2a1d`). The protocol references “all numbered provisions in POLICY.md,” not a fixed count. The count is derived from the policy file at audit time; if the file changes, the derived count changes with it.

There is no separate Rule 7a. The conditionality principle is absent from the policy. It is a separate policy-level finding, not an operative sub-clause of Rule 7. Rules 11 and 13 are numbered provisions and must be examined; their omission from the original checklist is resolved by the protocol's instruction to examine every numbered provision. No separate count reconciliation gate remains.

## Topology baseline observation

The topology file is the version at OE baseline `558062c`. Its current graph does not show an explicit `map-entropy` node, although `map-entropy` is in the 26-skill inventory. Preserve this as an observed topology discrepancy. Do not modify the topology as part of the observation-only first audit or silently infer the missing node's relationships.

This was a baseline observation, not a permanent prohibition on repair. The subsequent `extend-skills` topology update adds the existing `map-entropy` instrument as a node and records its three declared session relationships.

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

The Rule 5 topology revision adds two directed edge instances: `traverse → diagram` (convergence decision + complete evidence record) and `diagram → traverse` (persisted evidence available). The existing `traverse → diagram` code-change edge and `diagram → traverse` gradient-shift edge remain distinct transitions. A subsequent Rule 6 revision adds one directed edge instance, `traverse → constrain` (cascade state); it also extends the label on the existing `traverse → diagram` edge and does not add a second edge there.

The historical baseline adjacency for `traverse` was originally recorded as 19. Recounting the graph at baseline commit `558062c` subsequently established a corrected baseline graph count of 20. The Rule 5 and Rule 6 additions therefore bring `traverse` to 23 in the revised topology, not 21. Preserve the original recorded measurement as historical audit data; use the corrected graph count to explain the carried-forward undercount.

The `map-entropy` topology update adds three directed edge instances, grounded in its declared handoff relationships: `re-enter → map-entropy` (written at session end), `map-entropy → entrain-existing` (read at session start), and `traverse → map-entropy` (new position consumed or opened). The table distinguishes the original historical record, the corrected baseline graph count, the revised topology before this addition, and the resulting counts after the addition.

| Audited skill | Applicable provisions | Historical baseline (as recorded) | Corrected baseline graph count | Revised topology (current) | After `map-entropy` |
|---|---:|---:|---:|---:|---:|
| `traverse` | 13 | 19 (undercount) | 20 | 23 | 24 |
| `reconstruct` | 13 | 3 | 3 | 3 | 3 |
| `diagram` | 13 | 2 | 2 | 4 | 4 |
| `constrain` | 12 | 6 | 6 | 7 | 7 |
| `entrain-existing` | — | — | — | 3 | 4 |
| `re-enter` | — | — | — | 5 | 6 |
| `map-entropy` | — | — | — | 0 | 3 |

The `traverse` historical baseline value of 19 is the originally recorded measurement. It was subsequently found to undercount by one; the corrected graph count at baseline `558062c` is 20. The `entrain-existing`, `re-enter`, and `map-entropy` rows are current topology measurements, not historical baseline corrections. The applicable-provision and historical-baseline columns preserve the committed audit record; later topology measurements do not retroactively change those reports.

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


## Policy adequacy review — closed

The adequacy review examined Rules 3/10, 4, 5, 6, and 7. Its outcome is not a claim that the policy is universally adequate or finished. The finding is that **the policy is stable enough to serve as the basis for operational work without being reopened by each audit**.

| Question | Outcome | Where the gap was |
|---|---|---|
| Rule 5 — evidence ownership | Amended: distributed component ownership, explicit join, and completeness verification by `traverse`. | Policy + topology |
| Rule 6 — cascade detection | Amended: detection by `traverse`, re-evaluation by `constrain`, and agent escalation if the constraint landscape is unchanged. Cascade state is persisted in the diagram. | Policy + topology + Gates table |
| Rule 4 — reconstructability | No amendment. A bounded, output-relative reconstruction trial and anti-interpretations were added to the auditor method. | Audit method |
| Rules 3/10 — position sensitivity and invariance | No amendment. Input position and observer position are distinct roles testing different objects on different axes; separate tests and anti-interpretations were added to the auditor method. | Audit method |
| Rule 7 — conditionality | No amendment or new provision. Conditionality remains design context, not an operative requirement. Dissolution mechanics are deferred to the future `extend-skills` specification. | Instrument specification (future) |

Rules 5 and 6 required governance-level clarification: ownership and escalation authority. Rules 4 and 3/10 required operational audit methods; Rule 7's authority boundary was retained, with dissolution operation deferred to its instrument specification. These outcomes do not establish that every provision is universally adequate.

No further policy amendment, new provision, or compliance test follows from the Rule 7 conditionality finding. The existing policy-level finding above remains in force: auditors must not treat the absence of conditionality from Rule 7 as a skill-level violation.

### Bounded internal-completion pass

The next internal-completion pass is limited to the following five reassessment units. This is the complete scope; no additional findings or re-audits of prior Pass or Fluid classifications are triggered.

| Existing finding | Reassessment |
|---|---|
| `reconstruct` — Rule 4 | Apply the bounded reconstruction trial |
| `constrain` — Rule 4 | Apply the bounded reconstruction trial |
| `traverse` — Rules 3/10 | Apply the separate input-position and observer-position tests |
| `diagram` — Rules 3/10 | Apply the separate input-position and observer-position tests |
| `constrain` — Rules 3/10 | Apply the separate input-position and observer-position tests |

The pass is complete when all five units have a recorded transition (changed or unchanged), supported by evidence and a reason. A newly surfaced issue is recorded as an observation only; it is not investigated, classified, or acted upon within this pass. Classification outcome and action remain separate decisions.

### External-application entry condition

External application may begin only when both conditions are true:

> **Internal completion pass complete; Rosetta stone and ε calibration prerequisites established.**

This is a conjunction: internal completion, the Rosetta stone, and ε calibration must all be established. Neither prerequisite alone is sufficient.

**Current gate state:** Internal completion — met. Rosetta stone (index) — met. ε calibration — met for bounded structural assessment within the declared observation scope; other movements remain uncalibrated. The first calibration recorded five independent participation events against ε = 3, with no non-participation or indeterminate episodes identified within that scope.

**External application: cleared, not commenced or required.** Clearing the gate establishes permission to enter another terrain when an operational need arises; it does not create an obligation to do so.

The Calendar dimension remains a separate topology-completion question. The `extend-skills` dissolution specification remains deferred until an operational need arises. Neither is folded into this external-application entry gate.

### Internal-completion pass — recorded

The bounded reassessment is recorded in `audits/internal-completion-reassessment.md`. All five reassessment units were examined under the revised auditor method; the pass is complete as a bounded assessment, not as a claim that every evidential question was resolved.

- `reconstruct` — Rule 4: **Uncertain**, unchanged. The concrete persisted diagram output/evidence node and ground truth needed for a bounded reconstruction trial were not available.
- `constrain` — Rule 4: **Uncertain**, unchanged. The task-specific `constraint.mmd` output and ground truth needed for the trial were not available.
- `traverse` — Rules 3/10: **Uncertain**, unchanged on both tests. No controlled input-position/output comparison or observer-position/projection-invariance comparison was available.
- `diagram` — Rules 3/10: **Uncertain**, unchanged on both tests. No controlled input-position/output comparison was available; the convergence-projection role and observer-position comparison were not established.
- `constrain` — Rule 3: **Uncertain**, unchanged. No controlled input-position/output comparison was available. Rule 10: **Not applicable** to the specified operation, which ranks constraints but does not propose or assign a convergence mark; "closest to convergence" is not a convergence proposal.

The Rule 4 trials were not represented as successfully executed: the method requires the actual persisted output, declared dependencies, and a ground-truth comparison, with conversation history and unstated context withheld. The required project outputs were absent from the supplied collection artifacts. The position tests likewise require controlled observations not present in the skill specifications or prior reports.

No new findings were investigated or classified, no prior Pass or Fluid findings were re-audited, and no skill, policy, or topology revision was made. Newly noticed matters, if any, remain outside this pass.

**Stopping condition met:** each of the five in-scope reassessment units has a recorded outcome and reason. Internal completion is complete as a bounded reassessment; the remaining Uncertain classifications are preserved rather than forced to resolution.


## External application — latest committed position

**Repository head:** `6aacf757f6330158aeb46cda2f2dfcac5618278f` (`Record first criterion-level binding observation`).

The following external-application records are committed:

- `audits/external-application-stage1.md`: Stage 1 observation of the pinned 22-file `android-mainline-port/translation/en/` subtree.
- `audits/external-application-stage2.md`: Stage 2 observation of the pinned 26-file Incus API-interface/module-contract corpus.
- `audits/external-application-comparison.md`: bounded cross-target comparison.
- `audits/external-application-binding.md`: first criterion-level binding matrix for the Stage 2 target, Rules 1–13.

The binding matrix is one application to one pinned target, not validation of the method across multiple targets. `bind-terrain` remains a design basis, not a committed operational specification. No target repository was modified.

### Pending Stage 1 correction

The Stage 1 record currently classifies the position model as **Inapplicable**. A later criterion-level review identified that the staged process (0–8) is a candidate expression of position/process structure, but correspondence to an operational state/current execution position was not established because no live operational state was available. Under the binding distinction, this should be **Unresolved**, not Inapplicable.

This is a narrow status-and-rationale correction to `audits/external-application-stage1.md`, not a new assessment. It remains pending and must be made separately when that record is next updated. Do not imply that it has already been corrected.

### Skills as interpretive environments — development extension

The provisional development extension and its continuation plan are recorded in `audits/skills-as-interpretive-environments.md`.

The record develops the implications of skills as structured interpretive environments; interfaces as relational and constraint surfaces; progressive, task-directed context acquisition; context-acquisition adequacy and sufficiency constraints; the risk of corpus-derived confidence causing premature stopping before a necessary resource is discovered; and the hypothesis of constraint-mediated interpretive stabilisation toward deterministic-enough bounded operational outcomes.

The fresh-session Incus traversal is recorded as a positive but prompt-confounded, self-reported observation. A subsequent development section records the proposed structural homology between skills-tree and MFHIS recursive traversal, the distinction among recognitional confidence, collection-grounded understanding, and task-grounded adequacy, and the three-part adequacy decomposition (requirement coverage, provenance, interpretive sufficiency). It also makes first adequacy declaration, next relevant resource, evidence gained, revised judgement, and over-traversal candidate observation fields. This is a provisional analytical extension, not a mandatory traversal sequence or validated equivalence. The proposed design implications are not yet policy, instrument, topology, or skill requirements. No change has been made to `POLICY.md`, `SKILLS-TOPOLOGY.md`, or any existing skill. Replication and comparative context-use measurement remain future work.

Terminology caution: the context-acquisition adequacy constraint is distinct from the existing code-level `adequate` instrument. Do not conflate them or change that skill without a separate review.


## Current collection orientation

The collection-level design orientation is stated in [`ORIENTATION.md`](ORIENTATION.md): make the interpretive environment legible while preserving the agent's capacity to interpret and navigate it. This is an orientation for collection design and use, not a new policy provision, instrument contract, or traversal protocol. Its development and evidential qualifications are recorded in [`audits/skills-as-interpretive-environments.md`](audits/skills-as-interpretive-environments.md), Section 13, read together with the preceding development sections. The reported traversal evidence and proposed sufficiency-deficit mechanism remain bounded; do not treat the orientation as empirically validated or as authority to prescribe a fixed agent trajectory.
