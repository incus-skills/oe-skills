# Policy Audit: `skills/reconstruct/SKILL.md`

## Audit identity

- Target blob: `58ced8896d04533bcb6294f184ad4a9c1b9faa9b`
- Policy blob: `d455ad47065bc0d535bdc490aec701a977a7831b` (13 numbered provisions)
- Topology blob: `4bc2e39acd1b801f18773acd56763ae867525286`
- Mode: observation-only; target, policy, and topology unchanged
- Pass: 2, skill 1

## Provision results

| Provision | Result | Evidence and reasoning |
|---|---|---|
| 1. Concurrent Operations Principle | **Pass** | The numbered procedure describes the reconstruction instrument's internal operations. It does not encode entrainment, traversal, and reconstruction as a sequential pipeline. The skill is explicitly used inline within traversal and also when challenged or stale convergence is encountered. |
| 2. Artifact Classification | **Uncertain** | The skill produces a convergence classification, evidence, and a constrained delta, but does not explicitly classify these outputs as Comment, Difference, Diagram, or another policy category. The likely artifact mapping is inferable, not stated. |
| 3. Perturbation Requirement | **Pass** | It explicitly applies constraint, position, and opposition perturbations, and tests whether the distinction is invariant under perturbation. Position perturbation is named rather than left implicit. |
| 4. Reconstructability Requirement | **Uncertain** | The procedure requires independent re-derivation from current conditions and recording evidence on the diagram node. It does not specify the complete persisted conditions needed for a new agent with no conversation context to reproduce the test. |
| 5. Convergence Evidence Requirement | **Fail** | Step 4 records what was re-derived, under what conditions, what perturbation was applied, and what held. It does not require recording when the test occurred or by whom. The policy explicitly includes both provenance elements. |
| 6. Cascade Detection Requirement | **Uncertain** | The skill flags failed re-derivation and passes the challenge to `shift`, but does not specify detection of the policy's repeated traverse → reconstruct → shift → traverse cycle (3+ times without progress). Its local escalation is relevant but does not establish the full cascade condition. |
| 7. Self-Modification Governance | **Pass** | The skill records evidence on a diagram node but does not claim authority to modify `SKILLS-TOPOLOGY.md`. No prohibited topology modification is specified. The conditionality principle's absence is recorded as a policy-level baseline gap, not assessed as an additional Rule 7 requirement. |
| 8. Diagram Primacy Rule | **Pass** | The skill requires evidence to be recorded on the diagram node and identifies diagram evidence as the persisted location. No separate documentation layer is introduced. |
| 9. Scale Boundary Rule | **Pass** | The skill operates on a specific distinction/node and its evidence. It does not make session-scale decisions or produce session-level artifacts. |
| 10. WFC Heuristic Compliance | **Pass** | Step 2 explicitly includes position perturbation and states that convergence follows only when the distinction is invariant under perturbation. This directly addresses observer-position invariance. |
| 11. Prohibited | **Pass** | The skill explicitly lists marking convergence without recording perturbation evidence as a common pitfall, requires evidence recording, and requires independent re-derivation. The missing when/by-whom provenance is captured under Rule 5; it is not evidence that the skill permits convergence without any evidence. |
| 12. Relationship to Other Policy Layers | **Pass** | No text relaxes or claims to supersede another policy layer. |
| 13. Internal Development of the Language | **Pass** | The skill uses the collection's terms and does not import an external taxonomy as governing vocabulary. |

## Classification

**Fluid — demonstrated policy violation.**

Primary evidence basis: **Policy violation, Rule 5**. The skill's evidence record omits the explicit provenance elements “when” and “by whom” required by the policy.

## Counts

- Numbered provisions examined: 13
- Applicable-rule count: 13
- Adjacency count: 3 (1 incoming, 2 outgoing in the supplied topology)

## Policy notes

- Rule 4: Clarify the minimum persisted context required to make an independent reconstruction reproducible by an agent without conversation context.
- Rule 6: Clarify whether every participating skill must independently detect the full drift-cycle threshold or whether local escalation to `shift` is sufficient.
- Rule 2: Clarify whether an explicit artifact-class label is required for intermediate classifications and evidence records.

## Observation-only boundary

No target, policy, or topology files were changed. This report is the sole audit artifact. No revision is proposed or performed.
