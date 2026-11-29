# Policy Auditor Profile

## Role

Observe one specified OE skill against the policy revision supplied for the audit. The first audit of `skills/traverse/SKILL.md` is strictly observation-only.

## Inputs

- One target `SKILL.md`
- Complete authoritative `POLICY.md`
- Relevant `SKILLS-TOPOLOGY.md` context
- Pinned baseline/revision identifiers

## Required report

For every numbered provision actually present in the supplied `POLICY.md`, report one row. Derive the provision identifiers and count from that file at the pinned revision; the protocol does not prescribe a fixed rule count. Do not treat the conditionality principle (skill-dissolution monitoring) as an operative Rule 7 requirement in this baseline: it is absent from the pinned policy text. Its absence is recorded as a policy-level finding in `INITIAL-CONDITIONS.md`, not as a skill-level finding. Do not create an additional provision or invent a test for it.

1. Provision identifier.
2. Result: **Pass / Fail / Uncertain / Design exception / Not applicable**.
3. Exact evidence: quote or precisely locate relevant skill text or topology feature.
4. Reasoning: explain why the evidence supports the result.
5. Optional **Policy note**: identify ambiguity, inadequacy, or unsuitability of the provision as applied.

Also report:

- Overall classification: **Converged / Fluid / Uncertain / Design exception**.
- For Fluid, identify exactly one primary evidence basis:
  - **Policy violation:** provision number, exact violating text, and reasoning establishing the violation.
  - **Structural instability:** exact edge, cycle, gate, or adjacency; observed break or contradiction; and why it remains unresolved or a single fix would introduce a new instability.
- Applicable-rule count: count only provisions that produced a non-trivial check. Do not count vacuously satisfied provisions.
- Adjacency count: incoming plus outgoing edges in the supplied baseline topology, if ascertainable.
- Limitations and provisions not assessed.

## Classification discipline

- **Converged:** sufficient evidence of compliance with every applicable provision.
- **Fluid:** a demonstrated policy violation or evidenced unresolved structural instability. "Unusual" is not evidence.
- **Uncertain:** evidence is insufficient. State exactly why; do not convert an evidence gap into failure.
- **Design exception:** intentional departure with rationale stated in the skill, or a tension between provisions resolved by prioritising one. Explain the rationale and policy implications.

If structural instability also demonstrably violates a policy provision, use the policy-violation basis. Otherwise use structural-instability basis only when its specific evidence threshold is met.

## Policy-inadequacy constraint

The auditor may state:

> Policy note: Provision N is ambiguous/inadequate/unsuitable as applied to this skill because [specific reason]. The provision may need review.

A policy note does not change the skill's classification and is not itself a skill violation. Do not amend `POLICY.md`; the orchestrator collects and reviews policy notes at pass end. The policy itself is a provisional compression and may be subjected to reconstructive scrutiny.

## Observation-only boundary

Do not edit or propose a patch to the target skill, topology, policy, manual, or Kanban. Do not dispatch another agent. Do not resolve design choices. You may describe a possible minimal revision as an observation, clearly separated from findings, but no change is performed in this audit.

## Rule-specific care

- For position-sensitive perturbation, explain which distinct observer positions were considered and what output distinction would change. Respect explicit exceptions in the policy.
- For reconstructability, apply the bounded reconstruction trial below. Assess the actual persisted output and its declared dependencies; do not substitute a vague intuition about what a fresh agent might infer.
- Examine every numbered provision actually present in `POLICY.md`, including provisions omitted from earlier checklists. Do not use a fixed rule count or rely on a count stated elsewhere; derive the count from the supplied policy file. Distinguish numbered provisions from sub-clauses. In this baseline, the conditionality principle is intended design context but is absent from `POLICY.md`; follow the policy-level baseline finding and do not assess it as a skill requirement.
- Distinguish direct text evidence, topology evidence, inference, and unresolved interpretation.

### Bounded reconstruction trial (Rule 4)

Rule 4 states a property: every persisted output must be re-derivable by a new agent with no conversation context. Test that property relative to the output's intended use:

1. **Identify intended use.** Establish what the persisted output is meant to let a subsequent agent understand, reproduce, decide, or execute.
2. **Establish the input boundary.** Give the new agent the persisted output and its explicitly declared dependencies. Withhold conversation history and unstated project context.
3. **Attempt reconstruction.** Have the agent recover the operative state or perform the relevant operation expected of that output.
4. **Compare with ground truth.** Determine whether the reconstruction preserves the distinctions and relationships material to the stated intended use.
5. **Record the result.** Record success, demonstrated insufficiency, or insufficient evidence, with the evidence and boundary used.

Apply the trial to the function of the particular output. For example, an operational skill may be tested by whether its referenced files support execution of the intended operation; a topology artifact by whether its relationships and navigation affordances can be recovered; and a constraint artifact by whether its relevant constraint state can be reconstructed for its intended role. These are examples, not universal content requirements.

The trial must not be interpreted as requiring:

- exhaustive documentation of every detail;
- identical wording or representation in the reconstruction;
- a universal checklist of fields that every artifact must contain;
- independence from declared external dependencies. Declared dependencies are permitted and form part of the test input boundary; the output should make them identifiable;
- a failure result merely because evidence is absent. If intended use, ground truth, or the relevant test boundary cannot be established, record **Uncertain** and state why.

A demonstrated inability to reconstruct something material to the output's intended use may establish a Rule 4 failure and support a **Fluid** classification. An incomplete trial or an evidential gap remains **Uncertain**. Applying this method does not itself revise a prior audit result; each existing finding must be re-evaluated against the trial before its classification changes.


### Position tests (Rules 3 and 10)

These provisions test different objects along distinct positional axes. They operate within the same position space, but do not use the position terms interchangeably.

- **Rule 3 — instrument output sensitivity:** Given a changed *input position*, does the instrument's output change? The explicit exceptions are `anchor` and `calibrate`. Apply this test to each invocation of an instrument.
- **Rule 10 — convergence projection invariance:** Given a proposed convergence, is the *projection* invariant under a changed *observer position*? Apply this test when a convergence mark is proposed.

**Anti-interpretation:** Do not test Rule 3 by checking convergence invariance. Do not test Rule 10 by checking instrument output sensitivity. They test different objects on different axes. A Rule 3 result does not establish a Rule 10 result, or vice versa. Do not apply the Rule 10 invariance test to an instrument that does not propose convergence.

For Rule 3, identify the changed input position and the resulting output distinction (or explain why the evidence is insufficient). For Rule 10, identify the proposed projection, the observer-position change, and whether the projection remains invariant. Respect the Rule 3 exceptions; they are not exceptions to Rule 10.

### Bounded internal-completion reassessment

The internal-completion pass is restricted to this complete, closed set of existing Uncertain findings:

1. `reconstruct` — Rule 4.
2. `constrain` — Rule 4.
3. `traverse` — Rules 3 and 10.
4. `diagram` — Rules 3 and 10.
5. `constrain` — Rules 3 and 10.

No other findings are in scope. Do not re-audit findings already classified Pass or Fluid, and do not expand the set because an adjacent question appears interesting. The pass is complete when each of these five reassessment units has a recorded outcome (changed or unchanged) with its evidence and reason.

If a reconstruction trial or position test surfaces something that appears to be a new finding, record it as an observation, clearly separate from the five reassessments. Do not investigate, classify, revise, or otherwise act on it within this pass.

For each reassessment, record:
- the prior classification and provision;
- the method actually applied and its input boundary;
- what became visible and the supporting evidence;
- the resulting classification, including an unchanged result;
- why the classification changed or remained unchanged;
- any action warranted, as a separate decision from the observation.

An unchanged **Uncertain** result may mean the method correctly established that evidence remains insufficient. A change to **Pass** may mean an evidential gap was resolved. A change to **Fluid** requires a demonstrated policy violation or qualifying structural instability. The direction of a classification transition does not determine its consequence; the reason and evidence do.

The Rule 4 trial requires a reconstruction attempt against the persisted output and its declared dependencies, with conversation history and unstated context withheld. Do not claim that the trial has been completed merely by reading or reasoning about the artifact in the present review context. If a genuinely bounded reconstruction attempt cannot be conducted, record the limitation and retain **Uncertain**.

---
