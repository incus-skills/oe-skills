# Policy Audit: `skills/diagram/SKILL.md`

## Audit identity

- Target blob: `6139f519b07515ca04c69c927fbbe68d82cb6363`
- Policy blob: `d455ad47065bc0d535bdc490aec701a977a7831b` (13 numbered provisions)
- Topology blob: `4bc2e39acd1b801f18773acd56763ae867525286`
- Mode: observation-only; target, policy, and topology unchanged
- Pass: 2, skill 2

## Provision results

| Provision | Result | Evidence and reasoning |
|---|---|---|
| 1. Concurrent Operations Principle | **Uncertain** | The skill has a five-step ordered procedure for maintaining diagrams. It does not explicitly describe entrainment, traversal, and reconstruction as a sequential pipeline, but neither does it explain how those three operations remain concurrent while diagram edits are applied. The numbered procedure alone is insufficient to establish a violation. |
| 2. Artifact Classification | **Pass** | The primary output is explicitly the traversal and constraint topology diagrams, which are Diagram artifacts. |
| 3. Perturbation Requirement | **Uncertain** | The skill responds to changes in code structure, tests, migrations, boundaries, and constraints. It does not specify an observer/input-position perturbation and the corresponding change in its output. Change responsiveness is not by itself proof of the policy's position-sensitivity test. |
| 4. Reconstructability Requirement | **Pass** | The diagram is explicitly the map read by the next session before touching code. The verification checklist requires nodes to correspond to code regions, guards to code constraints, re-entry pathways to be walkable, and a human to be able to determine current work, constraints, starting point, and return path. This is concrete persisted reconstruction guidance. |
| 5. Convergence Evidence Requirement | **Uncertain** | Step 3 requires convergence evidence as part of edit authorization, but does not specify that the record includes perturbation applied, what held, when, and by whom. It does not itself define a convergence mark or the contents of the evidence. |
| 6. Cascade Detection Requirement | **Uncertain** | The skill validates re-entry pathways and cross-references, but does not state that it detects and escalates the specified 3+ cycle without progress. Whether diagram validation is expected to detect this cascade is not established. |
| 7. Self-Modification Governance | **Pass** | The skill maintains project traversal and constraint diagrams. It does not claim authority to modify the collection-level `SKILLS-TOPOLOGY.md`; no violation of the named authority boundary is evidenced. The conditionality principle's absence is a policy-level baseline gap, not an additional Rule 7 test. |
| 8. Diagram Primacy Rule | **Pass** | The overview states that the two topology diagrams are the primary project artifacts and that the diagram is the documentation. The skill expressly rejects a separate documentation layer. |
| 9. Scale Boundary Rule | **Pass** | The skill's scope is project-level diagrams reflecting code, tests, constraints, and re-entry pathways. It does not make session-scale decisions or produce session-scale artifacts. |
| 10. WFC Heuristic Compliance | **Uncertain** | Convergence evidence is part of edit authorization, but the skill does not specify observer-position perturbation or projection invariance as a prerequisite to convergence. |
| 11. Prohibited | **Uncertain** | The skill does not expressly authorize convergence without evidence; it requires convergence evidence for edit authorization. The evidence's completeness is unclear under Rule 5. The available text does not establish a prohibited practice, but does not fully specify the evidence boundary either. |
| 12. Relationship to Other Policy Layers | **Pass** | No text relaxes or claims to supersede another policy layer. |
| 13. Internal Development of the Language | **Pass** | The skill uses the collection's own operational vocabulary and does not adopt an external framework as governing structure. |

## Classification

**Uncertain.**

No demonstrated policy violation or qualifying structural instability is established. The unresolved points concern the meaning and evidentiary threshold of several policy provisions as applied to diagram maintenance.

## Counts

- Numbered provisions examined: 13
- Applicable-rule count: 13
- Adjacency count: 2 (1 incoming, 1 outgoing in the supplied topology)

## Policy notes

- Rule 1: Clarify how a diagram-maintenance procedure relates to the concurrent-operations requirement.
- Rules 3 and 10: Clarify what position perturbation means for an instrument whose output is a maintained project diagram, and what evidence establishes projection invariance.
- Rules 5 and 11: Specify whether edit authorization must carry the complete convergence-evidence tuple (perturbation, what held, when, by whom), or whether this evidence is owned by the skill that produced the convergence claim.
- Rule 6: Clarify which instruments are responsible for detecting the 3+ drift cycle and what counts as escalation.

## Observation-only boundary

No target, policy, or topology files were changed. This report is the sole audit artifact. No revision is proposed or performed.
