# OE-SKILLS POLICY

## Authority

This policy defines normative requirements for the OE skill
collection (LPL + instruments) and its topology. If it conflicts
with `skills-development/SKILL_DEVELOPMENT.md`, the conflict must
be surfaced. If it conflicts with an individual `SKILL.md`, this
policy has authority.

---

## 1. The Concurrent Operations Principle

The three operations — entrainment, traversal, reconstruction —
are concurrent at every scale. No skill may encode them as a
sequential pipeline.

**Test:** Read the skill's procedure. If the steps can be
reordered without changing the output, they are concurrent. If
they cannot, they are sequential. Sequential encoding is a
violation.

**Permitted exception:** A skill may *specialize* one operation.
The specialization is a focus, not a sequence.

---

## 2. The Artifact Classification

Every output must be classified: Code, Diagram, Comment, Skill,
or Difference. No unclassified artifacts.

**Permitted mapping of legacy types:**

| Legacy type | OE classification |
|---|---|
| PRD / spec | Diagram (convergence evidence on a node) |
| GLOSSARY.md | Diagram (role annotations) |
| Ticket list | Diagram (the available region) |
| Retro document | Diagram (the re-enter update) |
| Handoff document | Diagram + Difference |
| Changelog | Diagram (git history of diagrams/) |
| ADR | Diagram (convergence evidence on the decision node) |
| User story | Difference (the distinction with status) |

---

## 3. The Perturbation Requirement

Every skill is a perturbation instrument, not a procedure. Output
must change if input position changes.

**Exception:** `anchor` and `calibrate` are calibration
instruments. Their output is invariant by design.

---

## 4. The Reconstructability Requirement (MFHIS)

Every persisted output must be re-derivable by a new agent with
no conversation context.

**Negative constraint:** MFHIS must not become ontology. The
requirement is "this is visible from position P under conditions
C," not "X is the case."

---

## 5. The Convergence Evidence Requirement

No `convergence` mark without evidence: perturbation applied,
what held, when, by whom.

---

## 6. The Cascade Detection Requirement

Drift cycle (traverse → reconstruct → shift → traverse, 3+ times
without progress) must be detected and escalated.

---

## 7. The Self-Modification Governance

`extend-skills` is the only skill that may modify
`SKILLS-TOPOLOGY.md`.

---

## 7a. The Conditionality Principle

A skill exists while its recurrent movement stabilizes above
threshold. `extend-skills` must monitor for dissolution: if a
skill is not invoked across N consecutive sessions (N calibrated
by `calibrate`), it is a candidate for retirement. The retirement
is not a deletion. It is a *fossilization*: the skill is marked
`dissolved` in the topology, its compression is preserved in the
git history, and the locus it described is annotated as "unstable"
in `traversal.mmd`. The skill can be re-stabilized if the
recurrent movement re-emerges.

---

## 8. The Diagram Primacy Rule (The Tree)

The diagram is the primary documentation artifact. No separate
documentation layer.

**Negative constraint:** The Tree must not become prescribed
sequence. The topology is a map, not a pipeline. A diagram that
encodes a fixed traversal order (rather than a partial order with
cycles) is a violation.

---

## 9. The Scale Boundary Rule

Session-scale skills (`gait`, `snapshot`, `widen`) must not
produce task-level artifacts. Task-level skills must not produce
session-level decisions.

---

## 10. The WFC Heuristic Compliance

No convergence before the projection is invariant under
perturbation of the observer position.

**Exception:** `anchor` is a convergence by definition.

---

## 11. Prohibited

- Sequential encoding of concurrent operations
- Unclassified artifacts
- Procedures disguised as perturbations
- Non-reconstructable persisted outputs
- Convergence without evidence
- Undetected drift cycles
- Topology modification by non-`extend-skills` skills
- Documentation files that duplicate diagram content
- Scale boundary violations
- Convergence without perturbation
- Phantom nodes, phantom gates, flat diagrams, single-observer diagrams

---

## 12. The Productive Tension Rule

The diagram maintains the productive tension between
reconstructability (MFHIS) and traversability (The Tree). A
diagram that maximizes one at the expense of the other is a
violation. The tension is not a problem to be solved. It is the
engine. `tension` manages the local resolution at each node.

**Test:** For any diagram node: can a new agent *traverse* it
(navigate to the next position) AND *reconstruct* it (re-derive
the structure from the node's annotation)? If one is impossible
without the other, the tension is not maintained. Violation.

---

## 13. The Calendar Constraint

The topology encodes structural reachability (The Tree) and
observational visibility (MFHIS). The Calendar dimension (temporal
availability) is a *pending extension*. Until it is encoded, the
topology is structurally complete but temporally unannotated.

**Negative constraint:** The Calendar must not become a
scheduler. Temporal availability is "this re-entry becomes
admissible under condition T," not "do this at time Y."

**Permitted interim:** The `re-enter` skill's session boundary
serves as the minimal Calendar annotation. A re-entry is
available "at the next session boundary." This is a recurrence,
not a schedule.

---

## 14. The EOP/LPL/Terrain Layering Rule

The LPL (grammar) is terrain-agnostic. The instruments
(vocabulary) are terrain-specific. A skill that encodes
terrain-specific assumptions in its *grammar* (its structural
rules, its convergence criteria, its artifact classification)
rather than in its *vocabulary* (its terrain-specific forms) is a
violation.

**Test:** Take a skill. Remove all terrain-specific references
("code," "test," "module," "migration"). Does the skill's
*structure* (its procedure, its convergence check, its output
classification) still hold? If yes, the skill is terrain-agnostic
in grammar. If no, the terrain-specific assumption is in the
grammar, not the vocabulary. Violation.

**Permitted exception:** `adequate` and `diagram` are
terrain-specific in grammar. They are *specializations* of the
terrain-agnostic core. Their terrain-agnostic forms are
`reconstruct` (the convergence check) and `tension` (the
traversability/reconstructability arbitration). The
terrain-specific forms are invoked by `bind-terrain`.

---

## 15. Relationship to Other Policy Layers

| Layer | Scope | Authority |
|---|---|---|
| `skills-development/SKILL_DEVELOPMENT.md` | How any individual skill is developed | General |
| `skills-development/diagram-policy/POLICY.md` | How project diagrams are maintained | General |
| `skills-development/skills-topology-policy/POLICY.md` | How any skill collection topology is maintained | General |
| **This policy** | How the OE collection (LPL + instruments) operates | **OE-specific** |

This policy may exceed the minimum standard. It may not relax it.
