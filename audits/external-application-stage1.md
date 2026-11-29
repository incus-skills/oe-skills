# External Application — Stage 1 Continuation Record

## Purpose and status

This record preserves the bounded baseline and current execution position for the first external-application target. It is a continuation artifact, not an application report.

**Current state:** Stage 1 observation for this pinned target is closed. The baseline inventory and bounded `constrain` observation are complete. `traverse` and `diagram` have both been assessed as inapplicable within this documentation-only target boundary and were not attempted. Five cross-cutting gates and two distinct relationship types—chronological dependency and directional evidence—are recorded in `audits/stage1-constraint.mmd`. The graph is the OE's Draft consolidation of constraints distributed across the target documents, not a structure declared by the target. Entropy estimates and gradient intersection remain indeterminate. No OE topology has been constructed and no binding has been performed.

The external-application gate is cleared, not obligatory. Clearing the gate is permission to enter another terrain; it is not evidence that an application has begun.

## Stage 1 design

Stage 1 tests whether established OE operations can produce meaningful observations of targets with different structures and artifact types. The question is the **applicability of operations**, not transfer of a presumed self-contained “language.” Preserve the target's own structure and vocabulary; do not translate it into OE terms by default.

Two sequencing options were considered:

| Sequence | First target(s) | Experimental question | Later target(s) | Later question |
|---|---|---|---|---|
| A | `heredoc-policy` + `diagram-policy`, jointly | Can OE operations produce meaningful observations of policy-type artifacts? | An operational collection, such as `android-mainline-port` or `incus-skills` | Do the operations extend to operational structures? |
| B | An operational collection, such as `android-mainline-port` or `incus-skills` | Can OE operations observe a different operational structure? | `heredoc-policy` + `diagram-policy`, jointly | Do the operations extend to policy-type artifacts? |

Sequence B was selected. The first target is the English operational subtree of `android-mainline-port`. The later policy-artifact pair is not part of this first baseline or application.

The names `heredoc-policy` and `diagram-policy` identify policy-type artifacts; they do not currently constitute a skills tree. A larger collection may emerge if more policy-related skills are gathered. The earlier `heredoc` name should not be used to imply that it is an operational heredoc-processing instrument.

### Interpretation constraints

- Stage 1 is a skills-tree/operational-package application, not yet a different codebase terrain.
- A successful result on one target does not establish universal applicability.
- Preserve distinctions among established OE operations, target-observed structure, possible transferable regularities, and later abstractions. Do not treat “pattern language” as a premise or object being transferred.
- Record applicability, inapplicability, indeterminacy, and omissions separately. In particular:
  - **Inapplicable:** a structural precondition is absent.
  - **Indeterminate:** the precondition is present but evidence is insufficient.
  - **Not attempted:** the operation was omitted; record why. This is an observation gap, not justified inapplicability.
- State the absent precondition when classifying an operation as inapplicable. The absence may itself reveal a minimum structural precondition.
- Keep observations, interpretations, hypotheses, and proposals distinct.

## Target selection and revision boundary

**Repository:** `incus-skills/android-mainline-port`

**Branch:** `translation/english-reconstruction`

**Branch head:** `592b3e7412e175835c67ed6d2c13bddaaa9f2313`

**Selected subtree:** `translation/en/`

**Subtree tree SHA:** `ec1ab0b8db21735d4905825872ac32dea2f5be11`

**Target boundary:** only the recursive contents of `translation/en/` at the pinned branch head. Do not silently widen the target to the whole branch or repository.

The branch's `main` is the upstream Mandarin-language skill tree and is not the selected target. The English subtree is a separately built/reviewed operational edition. The root Chinese operational edition remains the upstream source during reconstruction; reconstruction decisions in the English subtree must not be attributed to upstream without evidence.

Excluded from this target boundary:
- `reconstruction/zh/`;
- `translation/` coordination material, glossary, inventory, task history, and reviews;
- root `SKILL.md` and root `references/` (Chinese operational edition);
- `README.en.md` (English orientation/installation guide, not part of the operational subtree);
- all other repository content outside `translation/en/`.

Target link: https://github.com/incus-skills/android-mainline-port/tree/translation/english-reconstruction/translation/en

## Baseline inventory

The recursive inventory of the pinned `translation/en/` subtree was complete (`truncated: false`): **22 files**.

| Artifact group | Files | Contents |
|---|---:|---|
| Operational entrypoint | 1 | `SKILL.md` |
| Framework references | 6 | `process.md`, `discipline.md`, `decisions.md`, `build-environment.md`, `ubuntu.md`, `verification.md` |
| Experience-library infrastructure | 2 | `experience/README.md`, `experience/patterns.md` |
| Domain experience documents | 13 | Audio; bootloader/boot; build/release; display; GPU; kernel/resources; power/time; sensors/camera/media; testing/process; touch/input; Ubuntu userspace; USB/storage; wireless |
| **Total** | **22** | |

The target's declared organisation is an entrypoint delegating to a framework and an experience library:

```text
SKILL.md
├── Outer framework (6 references)
└── Experience library (15 documents)
    ├── README / index
    ├── Problem-pattern taxonomy
    └── 13 domain experience documents
```

This is a representation of the target's declared organisation, **not** an OE-reconstructed topology. Explicit navigation and references have been partially reconstructed from the documents; relationships beyond those explicitly declared have not yet been assessed.

## Six operational characteristics observed in the baseline

These are observations about the target documents, not findings about OE applicability.

1. **Multiple entry conditions.** The entrypoint supports new-project work, existing-project takeover, technical decisions, troubleshooting, and assessment-only work.
2. **Staged process with explicit parallelism.** The process is organised into nine stages (0–8); some work can proceed in parallel, while real-device peripheral tests are performed one at a time.
3. **Cross-cutting constraints.** Working discipline and verification span stages and domains rather than functioning as isolated stages.
4. **Accumulating evidence library.** Experience is retained locally, confirmed and unresolved root causes are distinguished, and an upstream contribution path is described.
5. **Layered completion claims.** Lower-layer signals (for example, a driver loading, service running, or device node existing) are not treated as proof of user-level usability.
6. **Target-specific technical context.** The material is centred on Qualcomm tablet porting and Ubuntu 26.04/GNOME, while some statements are broader; the documents also require distribution adaptation.

## Structural questions held open

1. Can OE topology represent relationships among the entrypoint, framework, and experience library without duplicating the target's own navigation?
2. Can it represent cross-cutting constraints that span stages and domains?
3. Can it preserve the distinction between a relatively stable framework and an accumulating experience library?
4. Can it represent parallel paths without forcing them into a linear sequence?
5. Can it preserve the target's own vocabulary and distinctions rather than translating them into OE terms?

These questions remain open. They are not findings and must not be answered from the baseline inventory alone.

## Application status

| Item | Status | Boundary / note |
|---|---|---|
| Target identity and revision | Established | Branch and subtree tree SHA pinned above |
| File inventory | Complete | 22 files; recursive listing not truncated |
| Target's declared organisation | Observed | Not an OE topology |
| Target navigation and references | Partially reconstructed | Only explicitly declared relations so far |
| Relationships beyond declared navigation | Not assessed | Open observation |
| `constrain` | Applied; bounded observation complete | Five cross-cutting gates; chronological and directional-evidence edge types distinguished; entropy estimates and gradient intersection indeterminate |
| Constraint graph vs target navigation | Complementary | OE's Draft consolidation makes five cross-cutting gates and their typed relationships explicit; target documents state the source constraints but do not declare this unified graph |
| `bind-terrain` | Absent and deferred | No specification exists in the current operational tree; its possible future role is to formalise a recurrent re-binding operation. Its absence does not block use of existing instruments. |
| `tension` | Not attempted | Deferred; no assumption about its specification or preconditions |
| OE topology construction | Not attempted | No topology has been constructed |
| Binding | Not attempted | No binding has been performed |
| `traverse` | Pre-assessment complete; operation inapplicable within pinned target boundary | Required code-anchored position space is absent from the 22-file documentation subtree; traversal not attempted |
| `diagram` | Pre-assessment complete; operation inapplicable within pinned target boundary | Required code-region nodes and code-constraint guards are absent from the 22-file documentation subtree; diagram operation not attempted |
| External application | Commenced | The first instrument operation, `constrain`, has been completed within the pinned target boundary |

## Completed `constrain` observation

The bounded `constrain` operation is complete for this target and revision. Its durable working graph is `audits/stage1-constraint.mmd`.

### Five cross-cutting gates observed

1. **User confirmation / authorisation.** User confirmation is required before device access; backup scope is explicitly limited by the confirmed decision.
2. **Verified backup and recovery.** Backup hashes must match and a recovery image/procedure must be available before subsequent persistent writes.
3. **Debugging channel and recovery before risky experiments.** The process requires a working host-accessible shell/debug channel and automatic recovery before peripheral-register access or risky experiments.
4. **Serial real-device peripheral testing.** Offline preparation may proceed in parallel, but real-device peripheral testing is limited to one peripheral at a time.
5. **Evidence-based completion.** Lower-layer signals and offline checks do not establish usability; real-device results and cold-boot/clean-install evidence are required at the relevant completion boundaries. Evidence from a particular peripheral test contributes to the relevant completion assessment without implying that all completion checks occur after that test.

The target's own navigation already declares its stages, ordering, and several of these rules. The constraint graph is therefore **complementary, not wholly novel**: it is the OE's Draft consolidation of cross-cutting gates distributed across the entrypoint, process, discipline, verification, and experience documents. It makes the gates and their relationships explicit without attributing the unified graph to the target or replacing its stage navigation. The graph distinguishes chronological dependencies from directional evidence relationships.

### Required outputs that remain indeterminate

- **Entropy estimates:** indeterminate for all five gates. The pinned subtree is a normative skill package, not a live project/task state. It contains no current device state, active task progress, or evidence from which remaining freedom/readiness can be estimated.
- **Entropy ordering / tightest gate:** indeterminate. No defensible ascending ranking can be produced from the available target material.
- **Gradient intersection:** indeterminate. There is no observed live traversal state or measured gradient to intersect with a tightest pending gate.
- **Unsatisfiable gates:** none identified. This means no gate is evidenced as entropy-zero; it does not mean every gate is satisfiable in a live project.
- **Current satisfaction of the five gates:** unknown. The target documents prescribe the gates but do not report the state of a particular live porting project.

No entropy scale has been invented, and no entropy or gradient terminology has been stretched to force a value from this document-only target. The graph records the documented dependency structure, not a live execution plan or an OE topology.

### Applicability result

`constrain` is **applicable** to this target as a way to extract and consolidate explicit cross-cutting constraints. Its procedure can enumerate gates, states-as-documented, types, and dependency relations. Its ranking and gradient outputs are **indeterminate** because their required live-state evidence is absent. This is not target inapplicability: the relevant structural material exists, while the evidence needed for dynamic estimates does not.

### Boundary retained

- `constraint.mmd` is the `constrain` instrument's own working output, stored in this repository as an observation artifact.
- `SKILLS-TOPOLOGY.md` was not modified; Rule 7 reserves that change for `extend-skills`.
- No `diagram` output or OE topological representation of the target was produced.
- `traverse` was not run; the gradient signal it would consume is indeterminate.
- The target repository was not modified.

The next instrument operation is not implied by this completion. Any later `traverse` or `diagram` operation requires its own bounded assessment.

## `bind-terrain` status

`bind-terrain` has no current operational specification and has not been exercised as an instrument. Treat it as a possible future meta-instrument for formalising re-binding only if a recurrent operation is observed across targets. This single observation does not establish recurrence and does not justify constructing it.

## What this record does not establish

- No `traverse` or `diagram` operation has been performed.
- No OE topology has been constructed for the target.
- `SKILLS-TOPOLOGY.md` has not been modified.
- `bind-terrain` is absent and deferred; no binding operation has been performed.
- No `tension` operation has been attempted.
- No terrain-agnostic applicability or general transfer has been demonstrated.
- The constraint graph does not establish the live satisfaction state of any gate in a particular porting project.

## Continuation entry

The baseline and bounded `constrain` observation are complete. The committed graph is the OE's Draft consolidation of five cross-cutting gates from the pinned target, with chronological dependency and directional evidence represented as distinct edge types. Preserve the target pin and the explicit indeterminacy of entropy estimates and gradient intersection. The graph is not an OE topology and does not substitute for the target's own navigation. The next bounded operation is `traverse`; it has not started. Read its instrument specification independently, assess its preconditions against the pinned 22-file subtree, and record applicability or inapplicability/indeterminacy before attempting traversal. `bind-terrain` remains absent and deferred.


## Diagram-policy correction — Stage 1 constraint graph

**Policy applied:** `diagram-policy/POLICY.md` revision 2.2 (blob `29d23a136cc238362bd0951d33917c4b3f7a11fd`); compatible skill `diagram-policy/SKILL.md` (blob `5c1bb4516c5c02997dc13545bf6b36aadc9fcde1`, declares policy revision 2.2). The policy's syntax and semantic checks are treated separately.

### Independent intended-structure reference

- **Reference ID:** `STAGE1-CONSTRAIN-GRAPH-REF-01`
- **Concern:** the five cross-cutting gates identified by the bounded `constrain` observation, including their documented dependencies and evidence relationship.
- **Authoritative source boundary:** `incus-skills/android-mainline-port`, subtree `translation/en/`, pinned commit `592b3e7412e175835c67ed6d2c13bddaaa9f2313`.
- **Status:** Draft. The source documents establish the individual constraints and several ordering/evidence relations, but do not themselves declare a unified five-node graph. The reference therefore records the smallest synthesis supported by those sources; it is not an approved target specification.
- **Capture date:** 2026-11-29.
- **Provenance:** reconstructed from the pinned target documents below, independently of the Mermaid graph under review.

| ID | Required node and role | Authoritative support |
|---|---|---|
| G1 | User confirmation / authorisation: user decisions are confirmed before device access; the backup scope follows the confirmed decision. | `translation/en/SKILL.md`, Stage 0; `references/process.md`, Stage 0 |
| G2 | Verified backup and recovery: backup hashes match and a recovery image is available before subsequent persistent writes. | `references/process.md`, Stage 2 |
| G3 | Debugging channel and recovery before risky experiments: establish the host-accessible channel and automatic recovery before peripheral-register access or risky experiments. | `translation/en/SKILL.md`, costly sequencing mistake 2; `references/process.md`, Stage 3 |
| G4 | Serial real-device peripheral testing: offline preparation may run in parallel, but real-device peripheral tests are limited to one peripheral at a time. | `translation/en/SKILL.md`, working discipline rule 7; `references/process.md`, parallelism principles and Stage 6 |
| G5 | Evidence-based completion: lower-layer/offline signals do not establish usability; use real-device results and cold-boot/clean-install evidence at the relevant completion boundaries. | `references/verification.md`, status levels and test methods; `references/process.md`, Stages 5–7; `experience/testing-and-process.md` |

Required relationships:

| From → to | Relationship type | Required meaning | Source support |
|---|---|---|---|
| G1 → G2 | Flow/dependency | Confirmed user scope bounds the backup operation. | Stage 0 confirmation precedes device access; Stage 2 backup is explicitly limited to confirmed scope. |
| G2 → G3 | Flow/dependency | Stage 2 evidence and recovery preparation precede and support first-boot work. | Stage 2 obtains ground truth and recovery capability; Stage 3 values must come from Stage 2 evidence. |
| G3 → G4 | Flow/dependency | The debugging channel must be established before peripheral-register experiments; real-device peripheral tests remain serial. | Stage 3 prohibits peripheral-register access before channel establishment; Stage 6 specifies one-peripheral-at-a-time real-device testing. |
| G4 -.→ G5 | Directional evidence relation | Results from an isolated peripheral test contribute evidence to the relevant completion assessment; this is not a claim that all cold-boot acceptance occurs after Stage 6. | Stage 6 requires real-device results and cold-boot regression; verification defines evidence levels and cold-boot acceptance. |

**Other constraints:** no decision node, cycle, terminal state, or named subgraph boundary is required by these sources for this concern. Gate satisfaction in a live project remains unknown. Entropy estimates and gradient intersection remain indeterminate.

**Interpretive limit:** G5 aggregates evidence-based completion criteria that occur at more than one process stage. In particular, Stage 5 includes cold-boot acceptance before Stage 6 peripheral adaptation. The G4-to-G5 connection is therefore directional evidence, not a chronological transition. The reference remains Draft because the five-gate consolidation and its grouping are analytical synthesis rather than an explicit graph in the target.

### Correction and validation record

- **Discrepancy — syntax:** the previous source placed provenance comments before the Mermaid diagram declaration. The declaration is moved to the first line.
- **Discrepancy — styling:** the previous `classDef gate` applied identical aesthetic styling to all nodes. It is removed under policy rule 8; no semantic state was encoded by that styling.
- **Discrepancy — G1 wording:** the node is aligned with the target's explicit Stage 0 boundary: confirmation precedes device access, not merely device-affecting decisions.
- **Discrepancy — G4/G5 edge:** the edge is changed from a flow arrow to a directional observational edge, because peripheral results provide evidence for relevant completion claims rather than defining the chronology of every cold-boot acceptance event.
- **Preserved:** all five gate IDs, the G1→G2, G2→G3, and G3→G4 dependency relationships, all five gate categories, and the explicit indeterminacy of live satisfaction, entropy, and gradient intersection.
- **Syntax validation:** not yet performed with a Mermaid parser or renderer. No Mermaid parser/CLI is installed in the available working environment. GitHub rendering check remains pending.
- **Semantic validation:** provisional comparison completed against Draft reference `STAGE1-CONSTRAIN-GRAPH-REF-01`; the required nodes and relationships above are represented. No independent live-project validation is claimed.
- **Operation boundary:** this is correction and documentation of the `constrain` working artifact. It is not an OE `diagram` operation, does not construct OE topology, and does not modify the target repository.


## `constrain` output convention — typed relationships

The completed Stage 1 observation exposed two distinct relationships in the constraint graph. The `constrain` instrument's `constraint.mmd` output now records them with distinct Mermaid syntax:

- **Chronological dependency:** solid directed edge `-->`. Use when the source gate must precede or be satisfied as a precondition for the destination gate.
- **Directional evidence:** dotted directed edge `-.->`. Use when the source gate's output contributes evidence to the destination gate's assessment or completion claim, without asserting chronological precedence or a prerequisite.

Each edge must carry a label describing its actual relationship. A one-way evidence flow must not be represented as a chronological dependency merely because it is directional. This is a small output-format clarification to `constrain`, grounded in the Stage 1 G4→G5 correction; it does not change `diagram-policy`.

The distinction is now reflected in `skills/constrain/SKILL.md`. The Stage 1 graph uses solid arrows for G1→G2, G2→G3, and G3→G4, and a dotted directional arrow for G4→G5.


## `traverse` pre-assessment — completed

**Assessment status:** complete. **Traversal status:** not attempted. The `traverse` invocation condition is met because the preceding `constrain` observation produced a constraint graph. The required position-space precondition is not met within this pinned target boundary.

**Instrument read:** `skills/traverse/SKILL.md`, blob `6e5a5cee82a2f71c24bf0bddd8a2e82e599f5608` on `oe-skills/master`. Its use conditions include operation after `constrain` produces a constraint graph. Its procedure requires ingress at gradient ∩ tightest pending gate, node traversal with code observation and inline `reconstruct`/`adequate`/`diagram`, gate crossing, cycle detection, and termination.

**Relevant linked specifications read for the inline procedure:**
- `skills/reconstruct/SKILL.md`, blob `58ced8896d04533bcb6294f184ad4a9c1b9faa9b`: re-derive a distinction from current conditions, perturb at least one axis, classify, and record evidence on a diagram node.
- `skills/adequate/SKILL.md`, blob `2c747eddac0b2e33df27de58a312a28e7bc96523`: code-level adequacy through a failing test, minimal passing code, and optional behavior-preserving refactor.
- `skills/diagram/SKILL.md`, blob `6139f519b07515ca04c69c927fbbe68d82cb6363`: every traversal node corresponds to a code region and every guard to a code constraint; diagram changes are committed alongside code.
- `skills/shift/SKILL.md`, blob `33a7a659385ce9875981a36bad7b8abcfc3f9fde`: read to establish the escalation destination for a detected cycle or convergence challenge; no `shift` operation was performed.

### Position-space assessment

The pinned target is a documentation subtree, not a code-bearing project. Its candidate structures do not satisfy the position model required by the current `traverse` procedure:

- `references/process.md` defines stages 0–8 as operational phases with goals, ordered activities, outputs, and completion criteria. It explicitly allows some parallel work (Stage 1 with the latter part of Stage 0; native display takeover alongside Stage 4; offline Stage 6 preparation in parallel with other work). This is a process sequence with branches, not a set of code-region positions.
- `experience/README.md` defines the experience files as domain-organised knowledge: recommended routes, completion criteria, and pitfalls. `patterns.md` is a problem-category taxonomy. These are document-navigation categories, not code positions or a current traversal path.
- The `traverse` node procedure says to inspect code at each position. The linked `diagram` specification makes the structural correspondence explicit: each node must map to a code region and each guard to a code constraint. The target subtree contains no code regions or code constraints to anchor those nodes and guards.

The stages and domains therefore support navigation through the target's documentation, but do not establish a `traverse`-compatible position space. This is a terrain-specificity finding about the current instrument specification and this bounded target; it is not a claim that stage/domain navigation is useless, nor a universal claim about every possible traversal instrument.

### Component applicability

| `traverse` component | Assessment | Basis / boundary |
|---|---|---|
| Invocation condition | Applicable | The prior `constrain` operation produced a constraint graph. This satisfies a stated `When to Use` condition, but does not by itself establish the position-space precondition. |
| Step 1 — ingress / available positions | Inapplicable as `traverse` ingress; dynamic inputs indeterminate | Stage and domain navigation exists, but there are no code-region positions or traversal diagram. Gradient intersection and tightest pending gate remain indeterminate; the constraint graph records no live project state, entropy ordering, or gradient. |
| Step 2a — observe code at each node | Inapplicable | No code regions exist within the pinned 22-file documentation subtree. |
| Step 2b — inline `reconstruct` | Indeterminate; not attempted | The target contains documented distinctions and rules, but no active project conditions, traversal nodes, or perturbation context from which to independently re-derive and classify a node distinction. No reconstruction claim is made. |
| Step 2c — inline `adequate` | Inapplicable | The step requires a code-writing node and a code-level failing/passing test. Neither exists within this target boundary. |
| Step 2d — inline `diagram` update | Inapplicable | The linked diagram contract requires nodes to correspond to code regions and guards to code constraints, and couples the diagram commit to the code change. Those structural counterparts are absent. |
| Step 3 — gate crossing | Indeterminate; not attempted | Five documented cross-cutting gates and their dependency/evidence relationships exist, but live satisfaction is unknown. The target/constraint graph does not classify them as structural, contingent, or unsatisfiable for a live traversal. |
| Step 4 — cycle detection | Not attempted | No traversal path or visited-position history exists against which a return with changed or unchanged distinction could be assessed. |
| Step 5 — termination | Not attempted; required conditions indeterminate | There is no active traversal, implemented distinction set, live gate state, or measured gradient against which the termination conditions can be evaluated. |

### Result and boundary

- **Overall `traverse` applicability:** inapplicable to the pinned `translation/en/` target in its current form. The absent structural precondition is a code-anchored position space (code regions as positions and code constraints as guards), not merely a missing request to produce code.
- **Partial navigation applicability:** not established. The stage/domain structure is usable for document navigation, but substituting it for code-region positions would change the instrument's node model rather than demonstrate that the current procedure operates on this terrain.
- **No traversal was performed.** No code was produced or changed; no traversal diagram or OE topology was created; no gates were crossed; no cycle or convergence result was claimed; no `reconstruct`, `adequate`, `diagram`, or `shift` operation was executed.
- The target repository and its pinned subtree were not modified.
- The existing `constrain` graph remains complementary to target navigation. Its live gate satisfaction, entropy ordering, and gradient intersection remain indeterminate.

## `diagram` pre-assessment — complete

**Assessment status:** complete. **Diagram operation:** inapplicable; not attempted.

The `diagram` specification was read at `oe-skills/master`, blob `6139f519b07515ca04c69c927fbbe68d82cb6363`. Its required representation is code-anchored: every node must correspond to a code region and every guard to a code constraint; diagram changes are committed alongside the corresponding code change.

Within the pinned `translation/en/` subtree (22 documentation files), there are no code regions or code constraints to serve as those required referents. The target's process stages, domain experience documents, and problem-pattern taxonomy provide bounded document navigation, but they do not satisfy the `diagram` instrument's code-anchored node/guard contract. The structural precondition is therefore absent.

This is the same terrain boundary identified by the `traverse` pre-assessment, not an independent claim that documentation cannot be diagrammed. The `constrain` output `audits/stage1-constraint.mmd` is not a `diagram` operation: it is the graph produced by `constrain`, and it remains the OE's Draft consolidation of distributed target constraints rather than OE topology or a code map.

No diagram operation was performed. No traversal or constraint diagram was edited under `diagram`; no code was changed; no OE topology was constructed; the target repository was not modified.

## Stage 1 closeout — `android-mainline-port` documentation subtree

**Target:** `incus-skills/android-mainline-port`, branch `translation/english-reconstruction`, pinned commit `592b3e7412e175835c67ed6d2c13bddaaa9f2313`, subtree `translation/en/` (22 files).

| Instrument | Result | Reason |
|---|---|---|
| `constrain` | Applicable; observation complete | Five cross-cutting gates identified; chronological dependency and directional evidence distinguished. The graph is complementary to target navigation. |
| `traverse` | Inapplicable; not attempted | Required code-anchored position space is absent. The target has process/domain navigation but no code-region positions or code-constraint guards. |
| `diagram` | Inapplicable; not attempted | Required code-region nodes and code-constraint guards are absent. |

**Bounded result:** the `constrain` relational observation transferred to this documentation target. The current `traverse` and `diagram` instruments did not, because their code-anchored position substrate is absent. This establishes applicability of `constrain` on this one target; it does not establish that relational observation is terrain-agnostic or universally transferable. The broader transfer claim remains a hypothesis for cross-target testing.

**Interpretive boundary:** the code-anchoring in `traverse`/`diagram` is treated as an instrument response to the unbounded position space of code, not as an instrument defect. The documentation target's bounded document navigation does not create that same pressure. Inapplicability here is therefore target-relative and structural.

**Next comparison:** do not construct a cross-target generalisation from this single observation. Select and assess the next target independently, preserving its own revision boundary and vocabulary. After a second target has been observed, compare instrument applicability and the presence/absence of the relevant terrain pressures. Candidate targets remain `heredoc-policy`/`diagram-policy` (joint policy-artifact target) or `incus-skills` (operational collection); no next target is selected by this closeout.

## Current continuation

Stage 1 observation for the pinned `android-mainline-port` English documentation subtree is closed. Baseline inventory and `constrain` are complete; `traverse` and `diagram` are inapplicable and were not attempted for the code-anchoring reasons recorded above. No OE topology or binding was produced, and the target repository was not modified. The next action is selection and independent baseline definition of a second target; cross-target comparison should follow that observation, not precede it. `bind-terrain` remains absent and deferred.
