# Structural review

## Scope and method

This review examines the collection structure after the relational observation recorded in `audits/index-observation.md`. It separates distinctions that are sufficiently stabilized for current use, terms or relationships that remain provisional or underdetermined, and structural gaps or coverage observations. These classes are not an overall score and do not authorize automatic revision.

## 1. Stabilized distinctions

| Distinction | Current finding | Boundary |
|---|---|---|
| Operational ecology / instrument | The collection distinguishes the field of activity from the instruments that compress recurrent movements observed there. | Does not establish that the instrument set is complete. |
| Position / observation | Observation is position-dependent; the observer's position and the instrument's input position are distinct roles. | Does not collapse Rule 3 and Rule 10 into one test. |
| Dependency / change frequency / failure propagation | These are independent relational axes over the same elements. | No single criticality ranking is inferred. |
| Node / relation / typed edge | Instruments are nodes; relations are separately typed edges. | A relation in one axis does not imply a relation in another. |
| Convergence / perturbation | Convergence is evidence-bearing; perturbation is an operation that can expose whether a proposed projection holds. | No convergence mark is assigned by this review. |
| Constraint / gate / gradient | Constraints and gates shape traversal; gradient supplies directional information. | Entropy/readiness is not priority or importance. |
| Traversal / reconstruction / re-entry | These are distinct but concurrent operational movements in the collection's current language. | Not a prescribed linear pipeline. |
| Diagram primacy | Diagrams are the primary structural representation under the collection's policy. | Existing working diagrams need not duplicate the full collection topology. |
| Terrain-specific instruments / developing language | The collection distinguishes terrain-specific instruments from its developing pattern language. | Transfer to a second terrain remains untested. |

## 2. Provisional or underdetermined terms and relationships

| Item | Current status | What remains unresolved |
|---|---|---|
| ε | Uncalibrated | Its intended role in pattern formation and recurrence must be distinguished from adequacy/sufficiency or convergence thresholds before calibration. |
| Entropy | Provisional semantic relationship | Its relationship to remaining freedom, readiness, constraint tightness, and any measurable quantity is not fully established across the collection. |
| Semantic gravitation | Observation / candidate | A term or external label can attract disproportionate attention and trigger elaboration without adding operational content; this observation does not itself establish a general law. |
| Peircean metadata in `index` | Provenance observation | The metadata tag is present, but the skill does not state a clear provenance/adoption rationale. This is a light metadata provenance question, not evidence of adoption of an external framework. |
| Ousterhout / “deep module” in `observe-topology` | Visible comparison | The source explicitly cautions against imposing his principles; comparison is visible, adoption is not established. |
| Gradient descent in `follow-gradient` | Explanatory analogy | Equivalence with the collection's local gradient vocabulary is not established. |
| Initial seven-pass order | Provisional traversal hypothesis | It is not a verified dependency ordering and remains open to challenge by audit evidence. |
| Terrain transfer | Untested | The language is intended to be terrain-agnostic, but no external application has yet tested that claim. |

The former WFC shorthand is removed from current operational terminology. Its removal is not a change to Rule 10's operational requirement or to the constraint-ordering behaviour. Historical audit reports retain the terminology contemporaneous with their assessments.

## 3. Structural gaps and coverage observations

| Observation | Status | Interpretation / limit |
|---|---|---|
| `map-entropy` is in the 26-instrument inventory but absent from `SKILLS-TOPOLOGY.md` | Representation gap | Its skill text describes relations to `entrain-existing`, `traverse`, and `re-enter`; no topology repair is made here. |
| Historical 28 / current 26 counts | Provenance discrepancy clarified | Historical 28 includes `bind-terrain` and `tension`; both are deliberately deferred from the current 26-instrument operational baseline. |
| `diagrams/traversal.mmd` and `diagrams/constraint.mmd` do not represent the full collection topology | Coverage observation | They are working diagrams for particular operations; full topology duplication is not assumed. |
| Individual skill change frequency | Unestablished | The two observed commits touched all 26 skills; they do not support per-skill rankings. |
| Empirical failure propagation | Unestablished | Documented failure-response paths are not empirical evidence of propagation. |
| Dependency strength | Partly underdetermined | Source-declared transitions and conditions do not all establish strict prerequisites. |
| Pairwise absence of failure relations | Unestablished | No absent relation is inferred from silence. |

## Consolidated register

| Domain | Stabilized | Provisional / underdetermined | Gap / non-finding |
|---|---|---|---|
| Vocabulary | Operational ecology, instrument, position, observation, constraint, gate, gradient | ε, entropy semantics, semantic gravitation | No universal vocabulary stability claim |
| Relations | Three independent axes; typed relations | Dependency strength and transition interpretation | No single criticality score; no inferred absent edges |
| Topology | Diagram primacy; current 26-node baseline | Seven-pass ordering | `map-entropy` representation gap; no topology edit |
| Change | Collection-wide co-change observed twice | Individual frequency | No per-skill frequency ranking |
| Failure | Response paths documented | Propagation interpretation | No empirical propagation claim or pairwise absence claim |
| External influence | Comparisons can remain visible without adoption | Provenance of `index` metadata; analogy boundaries | No external framework imported as governing structure |
| Transfer | Language/instrument distinction is explicit | Terrain-agnostic transfer | No external application evidence yet |

## Explicit non-findings

This review does not establish:

- a universally stable vocabulary;
- that every topology transition is a strict dependency or prerequisite;
- empirical failure propagation or causal influence;
- per-skill change-frequency rankings;
- a calibrated ε value;
- that the seven-pass ordering is a verified dependency order;
- that terrain-agnostic transfer has succeeded;
- that any observed gap requires an immediate skill, policy, or topology change.

## Boundary and next dependency

The structural review supplies observations for the later calibration operation. It does not perform calibration or decide ε. In particular, the current `calibrate` skill's adequacy/sufficiency and convergence-threshold language must not be silently conflated with the intended recurrence question: whether observed participation is recurrent enough for the collection to treat a movement as a pattern and compress it. That relationship requires an explicit design decision in `skills/calibrate/SKILL.md` before calibration is undertaken.

No `shift` operation, policy amendment, topology modification, or skill revision is performed by this review.
