# External Application — Criterion-Level Binding Observation

## Purpose and status

This is the first application of the criterion-level correspondence method. It tests the method's ability to produce a per-criterion observation on a bounded target; it does not test or validate the target, and it does not establish that the method is valid beyond this application.

The observation is a new method applied to the same target and revision as Stage 2. It is not a re-run of `constrain`, `traverse`, or `diagram`. Their Stage 2 results remain closed evidence and are not reassessed here.

**Result:** a 13-criterion correspondence matrix has been produced. Each criterion receives one status, with evidence from the target's own text. The matrix is not a terrain-level compatibility verdict and does not authorise target modification.

No target file was modified. No OE policy, topology, or instrument specification was changed. This record is the only OE file added by this operation.

## Target and revision boundary

**Repository:** `incus-skills/incus-skills`  
**Branch:** `master`  
**Pinned commit:** `e9384162632acad6a6472ee06000b12d17de98a9`  
**Commit tree:** `da362881275ccbdad8f71a857786c31a63f94b27`

**Target boundary:** the same 26-file API-interface and module-contract corpus pinned for Stage 2. This is not the full repository.

### Included files

Root architecture and interface:
- `README.md`
- `METHODOLOGY.md`
- `interface.md`

Shared API layer:
- `core/SKILL.md`
- `core/references/async-operations.md`
- `core/references/extensions.md`
- `core/references/websocket-sessions.md`

Resource-module entrypoints and endpoint contracts:
- `clusters/SKILL.md`
- `clusters/references/endpoints.md`
- `images/SKILL.md`
- `images/references/endpoints.md`
- `instances/SKILL.md`
- `instances/references/endpoints.md`
- `networks/SKILL.md`
- `networks/references/endpoints.md`
- `profiles/SKILL.md`
- `profiles/references/endpoints.md`
- `projects/SKILL.md`
- `projects/references/endpoints.md`
- `storage/SKILL.md`
- `storage/references/endpoints.md`

Config-generation convention and provenance:
- `tools/partition.py`
- `tools/emit_config.py`
- `tools/emit_instances_config.py`
- `meta/SOURCE`
- `meta/partition_summary.txt`

The Stage 2 exclusions remain exclusions: `compose/`, `recipes/`, other domain references, generated config tables and the partition decision log, tests, remaining tooling, and other repository content. Their exclusion from this target boundary is not evidence that they are absent from the repository.

## Method

For each of OE Policy Rules 1–13, the observation asks whether the bounded target contains a terrain-native expression that performs the criterion's structural function.

Statuses are mutually exclusive and assigned independently per criterion:

| Status | Meaning |
|---|---|
| **Existing** | Functional correspondence established in an identifiable expression |
| **Distributed** | Corollary exists across multiple artifacts; it is not consolidated within the terrain |
| **Unexpressed** | Corresponding structural need identified; no adequate expression exists |
| **Unresolved** | Candidate expression exists; correspondence is not established |
| **Inapplicable** | The conditions that give the criterion meaning are absent from the terrain |

Assignment constraints:
- Existing and Distributed are mutually exclusive. Fragmented expression is Distributed, not Existing.
- Inapplicable requires absence of the conditions that give the criterion meaning. Missing live operational state is not sufficient; where a candidate exists but cannot be tested, the status is Unresolved.
- Terminological or structural resemblance is a candidate, not proof of functional correspondence.
- Instrument unreadability is not criterion inapplicability.
- Every assignment is grounded in target text. Prior instrument results are context, not substitutes for target evidence.
- No status authorises modification. In particular, Unexpressed would identify an observation, not grant authority to fill the gap.

## Closed Stage 2 inputs retained without re-derivation

The following are carried forward as known Stage 2 evidence, not re-assessed by this operation:

- **Constraint structure:** Distributed. Eight constraint areas were observed across the 26-file corpus. The Stage 2 graph is the OE consolidation; it does not change the target's own Distributed status.
- **Position model:** Unresolved. Endpoint states are candidates; the current code-anchored `traverse`/`diagram` contracts are not met by API declarations and operation states.
- **Async declarations:** four open development-item groups in a work-in-progress target, not defects in a finished artifact and not externally adjudicated inconsistencies:
  - `networks/SKILL.md` versus its endpoint table for network create/delete/update;
  - `images/SKILL.md` versus its endpoint table for image export;
  - `storage/SKILL.md` versus its endpoint table for pool creation;
  - `instances/SKILL.md` versus its endpoint table for the PATCH exception.
- **Convergence:** no convergence event was observed in the bounded Stage 2 observation.
- **Operational state:** no live task/server state was available in that bounded observation.

The four Async groups remain part of the distributed constraint structure and are recorded as open development items. They are not relabelled as defects or used to force a different status in this matrix.

## Correspondence matrix

| OE criterion | Status | Target evidence and correspondence assessment |
|---|---|---|
| **Rule 1 — Concurrent operations principle** | **Unresolved** | `core/references/async-operations.md` describes server-side asynchronous operations, terminal-state waiting, operation locks, and retry behavior. `core/references/websocket-sessions.md` states that the four exec file descriptors connect concurrently and describes concurrent stream handling. These are real concurrency and lifecycle expressions in the target. The target does not identify a corollary to OE's specific concurrent operations—entrainment, traversal, and reconstruction—at every scale. API concurrency and concurrent streams are candidates only; functional correspondence is not established. |
| **Rule 2 — Artifact classification** | **Distributed** | `METHODOLOGY.md` distinguishes generated from hand-written artifacts and separates Interface, Semantics, and Traps. `README.md` and the module structure distinguish the shared core, resource modules, endpoint mappings, and supporting references. These terrain-native classifications perform an artifact-differentiation function, but are distributed across the methodology and repository organisation rather than expressed as one complete classification record for every output. They do not use OE's Code/Diagram/Comment/Skill/Difference vocabulary; that vocabulary is not imposed on the target. |
| **Rule 3 — Perturbation requirement** | **Unresolved** | `METHODOLOGY.md` describes live-daemon verification and automated structural/conformance checks on commits. Endpoint tables distinguish stable Intent from variable Invocation, and the operation references describe state changes and terminal outcomes. These are candidate input/output and state-change structures. The target does not establish that its output changes when the relevant input position changes, nor identify an equivalent perturbation test. The distributed constraint structure is known Stage 2 evidence, but does not by itself establish the perturbation criterion. |
| **Rule 4 — Reconstructability requirement** | **Unresolved** | `METHODOLOGY.md` describes the config-generation pipeline and regeneration procedure; `tools/partition.py`, `tools/emit_config.py`, and `tools/emit_instances_config.py` implement generation; `meta/SOURCE` pins Incus 7.0.1; and `meta/partition_summary.txt` records output counts. This is a substantial candidate reconstruction chain for generated config artifacts. The same methodology explicitly distinguishes hand-written operational content from generated content. The bounded corpus does not establish that every persisted output, especially hand-written endpoint and operational material, is re-derivable by a new agent without conversation context. The candidate is therefore unresolved for the criterion's full scope. |
| **Rule 5 — Convergence evidence** | **Unresolved** | `METHODOLOGY.md` describes live verification against Incus 7.0.1 and automated structural/conformance checks; `core/references/async-operations.md` describes terminal operation outcomes and failure handling. These are candidate evidence and outcome records. The target text does not establish a convergence record requiring a perturbation, what held, when, and by whom, joined into one attributable record. No convergence event was observed in the Stage 2 bounded observation; lack of a live event is not treated as Inapplicable. |
| **Rule 6 — Cascade detection requirement** | **Unresolved** | `core/references/async-operations.md` documents an instance operation lock, a second operation accepted and then failing during wait, and a retry procedure that waits for stable instance state before re-issuing the request. `core/references/websocket-sessions.md` documents session failure propagation and operation-state checks. These are candidate lifecycle, dependency, and failure-recovery expressions. The target does not establish detection of OE's specified traverse → reconstruct → shift drift cycle, its 3+ no-progress threshold, escalation, or persisted cascade state. The eight distributed constraint areas are relevant context but do not establish cascade detection. |
| **Rule 7 — Self-modification governance** | **Unresolved** | `README.md` and `METHODOLOGY.md` describe a modular, selectively loaded skill tree, its module composition, and structural verification. `METHODOLOGY.md` says structural checks validate tree shape and interface isolation. These are candidate architecture-maintenance and invariant-enforcement mechanisms. The bounded target text does not identify an authority rule governing who may modify the collection's topology or an equivalent protected topology artifact. A module tree and structural checks alone do not establish that governance correspondence. |
| **Rule 8 — Diagram primacy rule** | **Unresolved** | `METHODOLOGY.md` contains Mermaid diagrams for the config-generation pipeline and Interface/Semantics/Traps separation. The same target is organised and explained through README, methodology, SKILL entrypoints, and reference documents; the diagrams appear as explanatory representations within that documentation. Their presence is a candidate visual-structure expression, but the target does not establish a diagram as its primary documentation artifact or a no-separate-documentation-layer rule. |
| **Rule 9 — Scale boundary rule** | **Unresolved** | `README.md` and `METHODOLOGY.md` distinguish the always-loaded core, task-selected resource modules, and the separate cross-cutting recipe layer. This is a candidate scope/layer separation. The target does not establish the OE distinction between session-scale artifacts and task-level artifacts, or show that its layers enforce that same boundary. |
| **Rule 10 — Projection invariance requirement** | **Unresolved** | `METHODOLOGY.md` defines Intent as the stable user-facing identity and Invocation as the current interface implementation; it says the interface can be replaced without changing operational semantics. `interface.md` identifies the current REST interface. This is a candidate invariance across interface implementations. It is not evidence that a projection remains invariant under perturbation of observer position, and the target does not define an equivalent observer-position perturbation. |
| **Rule 11 — Prohibited** | **Distributed** | Target-native prohibitions and failure-avoidance constraints occur across `core/references/async-operations.md`, `core/references/extensions.md`, `core/references/websocket-sessions.md`, and the resource-module `SKILL.md` files. Examples include waiting for asynchronous operations before dependent actions, checking capability extensions before gated calls, distinguishing token operations from ordinary terminal operations, and the repeated Not/Do guidance for resource-specific traps. `METHODOLOGY.md` also describes structural and conformance checks for endpoint-table placement and API claims. These prohibitions are distributed rather than consolidated. This establishes a terrain-native failure-constraint function, not equivalence to every OE-specific prohibited condition (for example, phantom nodes or drift-cycle escalation). |
| **Rule 12 — Relationship to other policy layers** | **Unresolved** | `METHODOLOGY.md` distinguishes Interface, Semantics, and Traps, and separately generated from hand-written content. These are candidate layered-architecture expressions. The bounded corpus does not establish a policy hierarchy in which this target's rules may exceed a general policy but may not relax it. Layer separation is not, by itself, a policy-layer relationship. |
| **Rule 13 — Internal development of the language** | **Unresolved** | `METHODOLOGY.md` states that Intent uses the user's vocabulary rather than predicting tool names, and that the intent remains stable when the interface changes. `meta/SOURCE` and the methodology record upstream provenance and version pinning. These are candidates for preserving internal distinctions and source provenance. The target does not establish a procedure that records, when external terminology or structure is adopted, its provenance, reason for adoption, and effect on existing distinctions. Similarity or provenance alone does not establish that full correspondence. |

## Matrix interpretation

- **Distributed:** Rules 2 and 11.
- **Unresolved:** Rules 1, 3, 4, 5, 6, 7, 8, 9, 10, 12, and 13.
- **Existing:** none established in this application.
- **Unexpressed:** none assigned. The observation did not establish a corresponding structural need whose expression is absent; candidate correspondence remains unresolved instead.
- **Inapplicable:** none assigned. The bounded corpus did not establish absence of the conditions that give any of the 13 criteria meaning. In particular, lack of live operational state is not treated as inapplicability.

The absence of Existing, Unexpressed, and Inapplicable assignments is an observation result, not a claim that all criteria necessarily apply or that the target is incomplete. It reflects the evidence available in this bounded corpus and the conservative distinction between candidate resemblance and established correspondence.

The target's **constraint structure remains Distributed** as a cross-cutting Stage 2 finding. It is not an additional OE policy rule or a substitute status for any of Rules 1–13. The Stage 2 graph is OE's consolidation; the four Async groups remain open development items in the target's own development process.

## Verification and limits

1. **Every criterion in scope has a status:** Rules 1–13 each appear once in the matrix.
2. **Every status has target evidence:** each row identifies target files and the relevant content or section.
3. **No status is based on instrument results alone:** prior Stage 2 results are retained only as explicitly labelled context; each matrix assignment is reasoned from target text.
4. **The four Async groups remain Distributed development context, not defects:** they are recorded as open development items and do not alter the target's constraint-structure status.
5. **No target file was modified:** the target was read at the pinned commit only.
6. **No other OE file was modified:** this new audit record is the only file added by this operation.

This is one application of the method to one pinned target. It does not establish method validity beyond this application, close Stage 1, commence Stage 2 on a codebase terrain, or authorise creation of `bind-terrain`.

## Continuation boundary

- Stage 1's two-target skills-tree observations remain closed; the previously identified Stage 1 position-model status correction remains a separate pending record update and is not made here.
- Stage 2, meaning application to a codebase terrain, has not commenced.
- This matrix is a new criterion-level observation of the Stage 2 API-surface target, not a re-run or amendment of its instrument-level results.
- `bind-terrain` remains a design basis, not a committed instrument specification. This first application does not by itself satisfy the stated requirement for sufficient evidence across multiple targets.
- No policy, topology, or instrument specification has changed.
