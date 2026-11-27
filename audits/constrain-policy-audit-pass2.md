# Policy Audit: `skills/constrain/SKILL.md`

## Audit identity

- Target blob: `ca5d75e1ca399b6452aceb6dc00eed57b13da950`
- Policy blob: `d455ad47065bc0d535bdc490aec701a977a7831b` (13 numbered provisions)
- Topology blob: `4bc2e39acd1b801f18773acd56763ae867525286`
- Mode: observation-only; target, policy, and topology unchanged
- Pass: 2, skill 3

## Provision results

| Provision | Result | Evidence and reasoning |
|---|---|---|
| 1. Concurrent Operations Principle | **Uncertain** | The skill is used before traversal begins and mid-traversal, and states “This skill points. `traverse` moves.” This may describe a distinct constraint-identification operation rather than a sequential encoding of entrainment, traversal, and reconstruction. The text does not explain how reconstruction participates concurrently, so the relationship remains unresolved. |
| 2. Artifact Classification | **Pass** | The skill explicitly produces a constraint graph and updates `constraint.mmd`, a Diagram artifact. The directional signal is part of that graph output. |
| 3. Perturbation Requirement | **Uncertain** | The skill re-estimates entropy at each node and responds to newly appearing constraints and changed gate states. It does not explicitly test whether output changes when input/observer position changes. |
| 4. Reconstructability Requirement | **Uncertain** | The skill specifies fields for each gate (name, state, type, entropy estimate), dependency edges, and entropy ordering, and identifies `constraint.mmd` as the persisted output. It does not specify the contextual information a new agent without conversation context needs to re-derive the graph. |
| 5. Convergence Evidence Requirement | **Not applicable** | The skill does not assign a `convergence` mark or declare a distinction converged. It ranks constraints by entropy and identifies gates; the policy's evidence requirement for a convergence mark is not triggered by the target's stated outputs. |
| 6. Cascade Detection Requirement | **Uncertain** | The skill identifies unsatisfiable gates and passes them to `shift`, but does not state whether it detects the repeated traverse → reconstruct → shift → traverse cycle. Its relationship to cascade detection is not specified. |
| 7. Self-Modification Governance | **Pass** | The skill updates `constraint.mmd`, not the collection-level `SKILLS-TOPOLOGY.md`. No unauthorized modification of the governed topology is specified. The conditionality principle's absence is recorded as a policy-level baseline gap, not assessed as an additional Rule 7 requirement. |
| 8. Diagram Primacy Rule | **Pass** | The skill's central persisted output is the constraint graph in `constraint.mmd`; it does not introduce a separate documentation layer. |
| 9. Scale Boundary Rule | **Pass** | The skill operates on task-region constraints, gates, and traversal direction. It does not make session-scale decisions or produce session-scale artifacts. |
| 10. WFC Heuristic Compliance | **Uncertain** | The skill uses a WFC heuristic and identifies the tightest constraint, but does not state that convergence is withheld until projection is invariant under perturbation of observer position. “Closest to convergence” is not equivalent to satisfying the policy's explicit invariance condition. |
| 11. Prohibited | **Uncertain** | The target contains a six-step section explicitly titled “Procedure,” and Rule 3 distinguishes perturbation instruments from procedures. However, Rule 11 prohibits procedures disguised as perturbations; the target does not explicitly claim that its ordered method is itself a perturbation. The text raises a substantial tension but does not establish the “disguised as” element. |
| 12. Relationship to Other Policy Layers | **Pass** | No text relaxes or claims to supersede another policy layer. |
| 13. Internal Development of the Language | **Pass** | The skill uses the collection's vocabulary (constraint, entropy, gate, gradient, traversal) and does not import an external framework as governing structure. The WFC reference is explicitly a heuristic analogy, not a replacement vocabulary. |

## Classification

**Uncertain.**

The audit identifies a tension between the skill's explicitly ordered six-step procedure and the policy's requirement that every skill be a perturbation instrument. However, the available text does not establish that the procedure is being disguised as a perturbation, as Rule 11 specifically prohibits. Nor does the absence of an explicit position-perturbation test establish that the skill's output cannot change with input position. The evidence is insufficient to classify this as a demonstrated violation.

## Counts

- Numbered provisions examined: 13
- Applicable-rule count: 12 (Rule 5 not applicable)
- Adjacency count: 6 (4 incoming, 2 outgoing in the supplied topology)

## Policy notes

- Rule 1: Clarify the expected relationship between a distinct constraint-identification instrument and the concurrent operation of entrainment, traversal, and reconstruction.
- Rules 3 and 11: Clarify what qualifies as a perturbation instrument, especially where an instrument has an ordered internal method. The distinction between an operational sequence and a procedure that substitutes for perturbation is not sufficiently explicit.
- Rule 4: Clarify the minimum persisted context required for a new agent to reconstruct a task constraint graph without conversation context.
- Rule 6: Clarify which instruments own detection of the specified drift cycle.
- Rule 10: Clarify how the observer-position invariance test applies to constraint ranking and gate selection.

## Observation-only boundary

No target, policy, or topology files were changed. This report is the sole audit artifact. No revision is proposed or performed.
