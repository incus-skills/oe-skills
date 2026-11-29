# OE-SKILLS POLICY

## Authority

This policy defines normative requirements for the OE skill collection and its topology. If it conflicts with `skills-development/SKILL_DEVELOPMENT.md`, the conflict must be surfaced. If it conflicts with an individual `SKILL.md`, this policy has authority.

## 1. The Concurrent Operations Principle

The three operations — entrainment, traversal, reconstruction — are concurrent at every scale. No skill may encode them as a sequential pipeline.

## 2. The Artifact Classification

Every output must be classified: Code, Diagram, Comment, Skill, or Difference. No unclassified artifacts.

## 3. The Perturbation Requirement

Every skill is a perturbation instrument, not a procedure. Output must change if input position changes. Exception: `anchor` and `calibrate`.

## 4. The Reconstructability Requirement

Every persisted output must be re-derivable by a new agent with no conversation context.

## 5. Convergence evidence

A convergence mark requires: perturbation applied, what held, when, by whom.

Evidence components are owned by the instrument or agent that generates them.

Components must be joined into one complete, attributable record before a convergence mark is assigned.

The instrument assigning the convergence mark must verify completeness of the joined record. It must not infer, interpolate, or silently fill missing evidence. An incomplete join leaves convergence unmarked.

## 6. The Cascade Detection Requirement

Drift cycle (traverse → reconstruct → shift → traverse, 3+ times without progress) must be detected and escalated.

A drift cycle is detected by the instrument performing the traversal, using the threshold: 3+ returns in the same drift cycle without new gate satisfaction or gradient shift.
On detection, the traversal submits the cascade state to `constrain` for re-evaluation. If the constraint landscape has materially changed, traversal resumes. If it has not, traversal halts and escalates to the agent.
The cascade state is persisted in the diagram.

## 7. The Self-Modification Governance

`extend-skills` is the only skill that may modify `SKILLS-TOPOLOGY.md`.

## 8. The Diagram Primacy Rule

The diagram is the primary documentation artifact. No separate documentation layer.

## 9. The Scale Boundary Rule

Session-scale skills (`gait`, `snapshot`, `widen`) must not produce task-level artifacts. Task-level skills must not produce session-level decisions.

## 10. The Projection Invariance Requirement

No convergence before the projection is invariant under perturbation of the observer position.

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

## 12. Relationship to Other Policy Layers

This policy may exceed the minimum standard set by general policies. It may not relax it.

## 13. Internal Development of the Language

The developing pattern language is maintained through this collection's own observation, use, and revision. External terminology, taxonomies, methods, or frameworks may be examined, but they do not become governing structure or authoritative vocabulary by default.

When an external term or structure is adopted, its provenance, the reason for adoption, and the effect on existing distinctions must remain explicit. Similarity of wording is not evidence of equivalence. Do not silently map this collection's developing concepts onto an external framework, or reshape its concepts merely to fit imported terminology.

This rule does not prohibit comparison, influence, or deliberate borrowing. It preserves the ability to distinguish internal development from external influence and to leave a concept unnamed while its form is still emerging.
