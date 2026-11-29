# Self-Referential Application: Manual, Agent, and Kanban

Standalone repository: [oe-skills](https://github.com/incus-skills/oe-skills)  
Submodule of: [skills-development](https://github.com/incus-skills/skills-development)

## 1. The manual

### Terrain

The terrain is the oe-skills collection.

| OE concept | Terrain instance |
|---|---|
| Code | 26 core `SKILL.md` instruments |
| Diagram | `SKILLS-TOPOLOGY.md`, `diagrams/traversal.mmd`, `diagrams/constraint.mmd` |
| Test | `POLICY.md` |
| Anchor | "The OE collection is a set of perturbation instruments that produce differences, not artifacts" |
| Gradient | Adjacency, inline operations, and applicable policy surface |
| Gate | A skill's applicable policy constraints |
| Convergence | Content sufficiently stable under perturbation, supported by evidence |

The baseline inventory is 26 instruments. `bind-terrain` and `tension` are not part of this baseline; they may enter after external application when a second terrain requires re-binding. The historical count of 28 in commit `ffda085` is retained as history, not used as the baseline.

### Initial self-referential pass

**Goal:** observe how the collection's instruments, policy, and terrain relate. This is not merely a compliance exercise.

| Pass | Skills | Count |
|---|---|---:|
| 1 | `traverse`, `gait` | 2 |
| 2 | `reconstruct`, `diagram`, `constrain` | 3 |
| 3 | `shift`, `perturb`, `follow-gradient`, `expose-gradient` | 4 |
| 4 | `adequate`, `project`, `sort-constraints` | 3 |
| 5 | `anchor`, `entrain`, `entrain-existing`, `observe-topology`, `index` | 5 |
| 6 | `re-enter`, `re-attribute`, `route-position`, `calibrate` | 4 |
| 7 | `expand-position-space`, `extend-skills`, `snapshot`, `widen`, `map-entropy` | 5 |
| **Total** | | **26** |

`bind-terrain` and `tension` are excluded because they are not in the 26-instrument baseline. `map-entropy` is included.

**Ordering status: provisional traversal hypothesis.** The initial audit ordering is not a verified dependency ordering. It may be falsified or challenged by audit evidence. Do not treat the order as a finding.

For each skill:

1. **Observe:** read its `SKILL.md`, corresponding topology information, and applicable policy provisions.
2. **Test:** evaluate every applicable policy provision. Record provisions that are inapplicable or vacuously satisfied separately; do not count vacuous satisfaction as an applicable-rule check.
3. **Classify:** use one of the four states below.
4. **Record:** preserve exact evidence, reasoning, policy notes, and unresolved questions. The auditor does not edit the skill or topology.
5. **Revise separately:** if a later decision authorizes revision, dispatch the Skill Reviser as a separate perturbation. Re-audit the revised artifact in a separate operation.

The auditor examines every numbered provision actually present in `POLICY.md` at the pinned commit. Apply all numbered provisions in `POLICY.md`; do not maintain a separate enumeration in this protocol. The auditor derives the provision identifiers and count from the policy file it reads. The conditionality principle (skill dissolution monitoring) is absent from the policy; it is a separate policy-level finding, not an operative sub-clause of Rule 7. If that principle is later promoted to an independently testable provision, it receives its own number in `POLICY.md`.

### Four-state classification

| State | Definition | Evidence and action |
|---|---|---|
| **Converged** | Sufficient evidence of compliance with all applicable provisions | Each applicable provision has a pass result and specific evidence. Record convergence evidence. All numbered provisions have been examined; inapplicable or vacuously satisfied provisions are identified separately. |
| **Fluid** | A demonstrated policy violation **or** unresolved structural instability | State which basis applies and provide the corresponding evidence below. Revision is a separate dispatch. |
| **Uncertain** | Insufficient evidence to determine compliance | Name the provision and the specific reason it cannot be assessed. No revision; preserve the evidence gap. |
| **Design exception** | Intentional departure with explicit rationale, or a tension between provisions resolved by prioritising one | Cite the rationale in the skill or identify the conflicting provisions and explain the prioritisation. No automatic revision; flag policy implications to the orchestrator. |

**Fluid evidence bases are distinct:**

- **Policy violation:** rule number, exact text from the `SKILL.md`, and reasoning establishing why that text violates the rule.
- **Structural instability:** exact structural feature (edge, cycle, gate, adjacency), observed instability (what breaks or contradicts), and why it remains unresolved (not fixable by a single revision, or a proposed fix introduces a new instability).

A structural instability that also demonstrably violates a policy provision is classified under the more specific policy-violation basis. An instability with no corresponding policy provision uses the structural-instability basis. "This seems unusual" is not evidence.

**Uncertain is not Fluid.** An evidence gap is not a demonstrated defect. Do not revise a skill merely because the auditor cannot establish compliance.

### Auditor policy notes

For each provision, the report records:

| Field | Content |
|---|---|
| Result | Pass / Fail / Uncertain / Design exception / Not applicable |
| Evidence | Exact source text or structural reference, with reasoning |
| Policy note | Optional: why the provision is ambiguous, inadequate, or unsuitable as applied |

A policy note does not change the skill's classification. The orchestrator collects policy notes across the pass and reviews whether `POLICY.md` itself needs amendment. The policy is also a provisional compression and is subject to reconstructive scrutiny. The auditor flags policy inadequacy; it does not amend policy.

### Ordering falsification and challenge

The two dimensions remain separate:

| Dimension | Measurement | Source |
|---|---|---|
| Applicable policy-rule count | Number of provisions producing a non-trivial check for the skill. Vacuously satisfied provisions do not count. | Actual audit report: provisions tested, not skipped |
| Adjacency count | Number of incoming plus outgoing edges | Baseline `SKILLS-TOPOLOGY.md` |

Adjacency is available for all skills from the baseline topology. Applicable-rule count becomes available only after a skill is audited.

As each subsequent pass produces compliance reports, compare each newly audited skill against the pass 1 skills. If a later skill has both a higher applicable-rule count **and** a higher adjacency count than a pass 1 skill, the ordering hypothesis is **falsified**. If it has a higher count in only one dimension, the ordering is **challenged**, not falsified. Record comparisons when evidence becomes available; infer no counts for unaudited skills. On falsification, record the finding, reorder the remaining passes, and commit a snapshot. Do not collapse the two dimensions into a score.

### First audit: observation-only

The first dispatch against `skills/traverse/SKILL.md` is observation-only.

| Phase | Operation | Output |
|---|---|---|
| Audit | Apply the authoritative policy provisions; classify; cite evidence; record policy notes | Compliance report and four-state classification |
| Revision | Separate, subsequent dispatch if warranted | Revised skill, one-sentence change description, impact assessment |

The auditor does not edit `SKILL.md`, `SKILLS-TOPOLOGY.md`, or `POLICY.md`. Commit the observation before considering a revision. The audit is an observation of the terrain; revision is a perturbation. Keep their snapshots distinct.

### Subsequent stages

These stages follow the initial seven-pass audit sequence. Their numbering is stage numbering, not a renumbering of the seven audit passes.

| Stage | Goal | Trigger |
|---|---|---|
| 2: Rosetta stone | Apply `index` to collection vocabulary; map conventional meaning against observed functional role | Initial audit pass sequence complete; unresolved vocabulary distinctions recorded |
| 3: ε calibration | Apply `calibrate` to the audit evidence and set thresholds | Vocabulary sufficiently stable to measure |
| 4: Session skills | Exercise `gait`, `snapshot`, and `widen` in a real design conversation about the collection | Calibration completed |
| 5: External application | Apply the collection to a real codebase, not the collection itself | Session skills exercised |
| 6: Generalization | Identify terrain-agnostic core and terrain-specific specialisations | External application has produced evidence |

The external application may reveal the need to bring `bind-terrain` or `tension` into operational use; both are deliberately deferred from the 26-instrument baseline, not later additions.

## 2. Agent profiles and delegation

### Orchestrator

**Role:** routes work and maintains session-level state. It does not edit skills, topology, or policy and does not apply policy rules itself.

**Reads:** `SKILLS-TOPOLOGY.md`, `POLICY.md`, Kanban state, current pass, and committed audit evidence.

**Decides:** next skill, auditor position, sufficiency of returned evidence, escalation, pass completion, and whether policy notes warrant policy review.

**Does not:** edit `SKILL.md`, edit `SKILLS-TOPOLOGY.md`, apply policy rules, or substitute its own classification for the auditor's evidence.

Drift detection: if the same skill is dispatched to the same auditor profile three or more times without a change in classification or evidential position, terminate that cycle and re-attribute.

### Policy Auditor

**Role:** observes one specified skill against the authoritative policy. The first audit is strictly observation-only.

**Reads:** target `SKILL.md`, complete `POLICY.md`, and relevant `SKILLS-TOPOLOGY.md` context.

**Produces:** a report covering every numbered provision in `POLICY.md` (one row per provision), with Pass / Fail / Uncertain / Design exception / Not applicable, evidence, overall four-state classification, and optional policy notes. It may identify a minimal revision as information, but must not perform it.

**Does not:** edit any repository file, make design decisions, modify policy, or update topology.

The auditor must not treat an ambiguous policy interpretation as a skill violation. It must identify the ambiguity in a policy note. It must not convert missing evidence into failure. Rule 3 and Rule 4 checks must cite the actual skill text and explain the reasoning rather than relying on an unsupported hypothetical.

### Skill Reviser

**Role:** performs a separately authorised, minimal revision against a specific audit finding.

**Reads:** current target skill, committed compliance report, relevant policy provision, and adjacent skills where needed.

**Produces:** complete revised `SKILL.md`, one-sentence change description, and impact assessment.

**Does not:** edit topology or policy, change structural role, or add skills. Structural changes are returned to the orchestrator for a separate decision.

### Topology Maintainer

**Role:** updates topology only after an authorised change or status decision, using the committed evidence and impact assessment.

**Reads:** current topology, relevant skill, audit/revision evidence, and impact assessment.

**Produces:** topology update with changed edges, gates, cycles, or status explicitly justified.

**Does not:** edit skills or policy, make routing decisions, or add/remove skills independently of the authorised collection-extension process.

### Delegation pattern

1. Orchestrator dispatches Policy Auditor for one skill.
2. Auditor returns observation report.
3. Orchestrator records/commits the report and classification.
4. If Converged, topology status maintenance may be dispatched separately.
5. If Fluid, a separate revision decision may dispatch Skill Reviser; the revised skill is then re-audited.
6. If Uncertain, preserve the evidence gap; do not revise by default.
7. If Design exception, preserve rationale and escalate any policy tension.
8. At pass end, review policy notes and ordering evidence. Do not silently amend policy during a skill audit.

## 3. Kanban

One board per audit pass. Create the board with only the skills assigned to that pass: pass 1 has **two cards**, not 26 or 28.

### Columns

| Column | Meaning |
|---|---|
| Backlog | Not yet audited in this pass |
| Auditing | Observation dispatch active |
| Converged | Audit supports Converged |
| Revising | Separate authorised revision active |
| Re-auditing | Revised artifact awaiting a new audit |
| Uncertain | Evidence insufficient; no revision implied |
| Design exception | Intentional exception recorded for orchestrator review |
| Deferred | Explicitly deferred by an orchestrator decision |
| Drift | Repeated cycles without evidential progress |

### Card fields

Skill; Audit pass and order; status; audit count; per-provision results; Fluid basis and evidence; uncertainty; design exceptions; policy notes; adjacent skills; applicable-rule count (only after audit); adjacency count (from baseline topology); report reference and commit.

### Movement rules

- Backlog → Auditing: orchestrator dispatch.
- Auditing → Converged: evidence supports Converged.
- Auditing → Revising: only after a separate revision decision for a Fluid finding.
- Auditing → Uncertain / Design exception: corresponding classification.
- Revising → Re-auditing: revised artifact committed.
- Re-auditing → Converged / Revising / Uncertain / Design exception: determined by new audit evidence and separate revision decisions.
- Any active state → Drift: repeated cycles meet the drift criterion.
- Drift → fresh audit or Deferred: orchestrator records the re-attribution decision and rationale.
- Converged cards close at pass end; unresolved cards carry forward with their evidence and state, not silently reset.

### Pass progression

The initial audit sequence is the seven-pass table above. Do not create a board with all skills in every pass. Later stages (Rosetta stone, calibration, session exercise, external application, generalization) are governed by their own triggers and are not substitute audit passes.

## 4. Session rhythm

1. Read the current board, topology, policy revision, and prior evidence.
2. Select the next skill using the provisional pass order.
3. Dispatch the Policy Auditor.
4. Record the report and classification without editing the target.
5. Decide separately whether revision, re-attribution, deferral, or policy review is warranted.
6. At pass boundary, snapshot the board, reports, and any authorised topology changes in a commit.
7. Re-enter from the committed state; do not rely on an unrecorded conversational handoff.

A snapshot contains the board state, compliance reports, authorised skill revisions, and topology updates. The report is preserved even when the classification is Uncertain or Design exception. The next session reconstructs its position from committed artifacts and provenance.
