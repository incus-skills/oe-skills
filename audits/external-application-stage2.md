# External Application — Stage 2 Continuation Record

## Purpose and status

This record preserves the independent baseline and bounded observation for the second external-application target. It does not revise the Stage 1 record; the comparison of the two closed observations is recorded separately in audits/external-application-comparison.md.

**Current state:** Stage 2 observation is closed for the pinned 26-file API-interface/module-contract boundary. The bounded constrain observation is complete and recorded in audits/stage2-constraint.mmd. Reading the current traverse and diagram specifications resolves the API-position question: both require code-anchored positions/guards, so API endpoint declarations and operation states are not qualifying substitutes. Their application to the API surface is inapplicable under the current specifications; neither operation was attempted. The four Async declaration groups are recorded as open development items in the stated work-in-progress target, not as defects requiring external adjudication. The graph has a dual role as OE observation record and development aid. No OE topology or binding has been produced. The target repository has not been modified.

## Target selection and revision boundary

**Repository:** incus-skills/incus-skills

**Branch:** master

**Pinned branch head / commit:** e9384162632acad6a6472ee06000b12d17de98a9

**Commit tree:** da362881275ccbdad8f71a857786c31a63f94b27

**Target boundary:** the following 26 files at the pinned commit. This is a bounded API-interface and module-contract corpus, not the full repository.

### Included files

Root architecture and interface:
- README.md
- METHODOLOGY.md
- interface.md

Shared API layer:
- core/SKILL.md
- core/references/async-operations.md
- core/references/extensions.md
- core/references/websocket-sessions.md

Resource-module entrypoints and endpoint contracts:
- clusters/SKILL.md
- clusters/references/endpoints.md
- images/SKILL.md
- images/references/endpoints.md
- instances/SKILL.md
- instances/references/endpoints.md
- networks/SKILL.md
- networks/references/endpoints.md
- profiles/SKILL.md
- profiles/references/endpoints.md
- projects/SKILL.md
- projects/references/endpoints.md
- storage/SKILL.md
- storage/references/endpoints.md

Config-generation convention and provenance:
- tools/partition.py
- tools/emit_config.py
- tools/emit_instances_config.py
- meta/SOURCE
- meta/partition_summary.txt

### Explicit exclusions

- compose/: a distinct incus-compose CLI surface, not one of the seven Incus REST resource modules in this target.
- recipes/: cross-cutting task walkthroughs.
- Domain-specific reference files other than the seven endpoint tables.
- Generated references/config.md outputs and meta/partition_decision_log.csv; their generation convention and provenance are represented by the included methodology, scripts, source pin, and summary.
- tests/, remaining tooling, DIAGRAMS.md, UPSTREAM.md, and other repository content.

These files remain part of the repository; they are outside this target boundary and are not treated as absent from the repository.

Target commit: https://github.com/incus-skills/incus-skills/commit/e9384162632acad6a6472ee06000b12d17de98a9

## Baseline inventory

The recursive repository tree at the pinned commit contained 134 entries and was not truncated. The selected target contains 26 files.

| Artifact group | Files | Contents |
|---|---:|---|
| Root architecture | 3 | Repository overview, design methodology, interface pointer/change log |
| Shared API layer | 4 | Core entrypoint; async operations; extension gating; WebSocket sessions |
| Resource modules | 14 | Seven entrypoints and seven endpoint contract tables |
| Generation convention | 3 | Config parser/partitioner and both config emitters |
| Generation provenance | 2 | Upstream source pin and partition summary |
| **Total** | **26** | |

The seven resource modules are clusters, images, instances, networks, profiles, projects, and storage. The core module is shared and loaded first. The separate compose module is excluded.

The seven endpoint tables contain 109 invocation rows:
- clusters: 13
- images: 9
- instances: 17
- networks: 32
- profiles: 6
- projects: 7
- storage: 25

Their declared Async values total 21 yes, 86 no, and 2 maybe. These are counts of table entries, not a count of unique server implementation endpoints or a verification against the upstream API specification.

## Target-declared organisation and characteristics

The target describes itself as a modular, selectively loaded skill tree. Its declared organisation is:
- core is loaded first and supplies shared API fundamentals.
- Resource modules map to API resource domains and are selected according to the task.
- Each resource module has a short SKILL.md entrypoint and a separate references/endpoints.md interface table, with additional operational references outside this target boundary.
- interface.md identifies the current interface as Incus REST API v1 over a Unix socket and points to per-module endpoint mappings, async semantics, and extension gating.
- Recipes are a separate cross-cutting task layer, excluded here.

The target explicitly distinguishes:
- Intent as stable user-facing identity;
- Invocation as the current API implementation;
- Async as the operation/wait behavior;
- Transport as HTTP or WebSocket.

The target also declares an interface/semantics/traps separation. Endpoint mappings are intended to be replaceable without editing operational semantics. The methodology describes a config generation pipeline: parse upstream config options, normalize and partition namespaces, triage, then emit module config tables. meta/SOURCE pins the source to Incus 7.0.1 and records 529 API extensions and 998 config entries.

These are descriptions of the target's declared organisation, not an OE-reconstructed topology.

## Completed constrain observation

The bounded constrain operation is complete for this target and revision. Its working graph is audits/stage2-constraint.mmd.

### Eight constraint gates observed

1. **Interface separation.** The interface pointer and per-module endpoint tables isolate invocation mappings from operational semantics. The target states a separability invariant: changing the interface should not require editing semantic/trap material.
2. **Endpoint invocation contract.** Each endpoint row binds an intent to a method/path invocation and declares async behavior and transport. Internal disagreements between endpoint-table Async values and module prose are observed and unresolved.
3. **Async operation completion.** An asynchronous call returns an operation reference; dependent resource actions must wait for the operation to reach a terminal state. Token operations and synchronous exceptions have distinct handling.
4. **Capability / extension gating.** Required API extensions are checked before invoking endpoints or features that depend on them.
5. **Resource and project scope.** Invocation construction must respect project query scoping and the target's server-/cluster-level and resource-specific exceptions.
6. **WebSocket session handling.** WebSocket endpoints require token exchange and session handling; asynchronous exec/console and synchronous SFTP have different entry paths.
7. **Module selection and shared dependencies.** The core module is loaded first; task-specific resource modules are selected as needed; cross-module references preserve shared semantics and resource relationships.
8. **Config partition and generation provenance.** Config keys are parsed from the pinned upstream source, normalized, assigned to modules, triaged, and emitted. The source pin and summary preserve generation provenance.

### Relationships

The graph records the following chronological dependencies:
- Interface pointer → endpoint invocation tables.
- Core/module selection → use of the corresponding endpoint contract.
- Capability check → gated endpoint invocation.
- Resource/project scope resolution → endpoint invocation construction.
- Async invocation → operation completion before dependent resource action.
- WebSocket invocation → session procedure.
- For asynchronous WebSocket operations, operation metadata precedes session connection.

It separately records a directional evidence relationship: the config partition outputs provide evidence for module-level config assignment. This is not represented as a chronological prerequisite for API invocation.

### Open Async declaration items — development feedback

The target is identified in the assessment context as a work in progress. On that basis, the following four groups are recorded as **open development items**: declarations present in the target's content whose completion/consistency remains to be resolved by the target's own development. They are not classified as defects in a finished artifact, and this observation does not adjudicate them against an external API authority.

- networks/SKILL.md says network create, delete, and update are asynchronous; the corresponding endpoint-table rows mark all three Async: no.
- images/SKILL.md says export is asynchronous; the endpoint table marks GET /1.0/images/{fingerprint}/export Async: no.
- storage/SKILL.md says pool creation is asynchronous; the endpoint table marks create pool Async: no.
- instances/SKILL.md says every state-changing endpoint returns 202; its endpoint table marks PATCH /1.0/instances/{name} Async: no. The shared async reference separately records a synchronous config-PATCH exception.

These are observed open items in the target's current development state. The target author/development process owns their resolution. If those declarations are later resolved, the target's own interface records and any development-facing copy of this graph should be updated together as appropriate. That future update is not an OE action and has not been performed here.

### Dynamic outputs that remain indeterminate

- **Entropy estimates:** indeterminate. The target is a version-pinned skill package, not a live task/server state.
- **Entropy ordering / tightest gate:** indeterminate.
- **Gradient intersection:** indeterminate; no live task gradient is supplied.
- **Current satisfaction of gates:** unknown. The files prescribe checks and behavior but do not establish the state of a particular Incus server or task.
- **Unsatisfiable gates:** none identified. This is not evidence that every gate is satisfiable in a live environment.

No entropy scale or live state has been inferred from static documentation.

### Applicability result

constrain is **applicable** to this target as a way to consolidate explicit interface, lifecycle, capability, scope, composition, and generation constraints. Dynamic ranking and gradient outputs remain indeterminate for lack of live task/server evidence.

## Position-model specification reading: traverse and diagram

The current instrument specifications were read directly to resolve whether code-anchoring is definitional or merely an example of a general position model.

- traverse/SKILL.md describes movement through position space as producing code as its deterministic output. Step 2a says: “Look at the code. Note what's visible.” Its inline adequacy step is red-green-refactor, and the diagram is updated alongside code.
- diagram/SKILL.md states that every node must correspond to a code region and every guard to a code constraint. Its common pitfalls include creating phantom nodes without corresponding code regions. The specification does not define a terrain-neutral bounded-state unit that may replace a code region.

Under the current specifications, code-anchoring is an operative instrument requirement, not an established terrain-specific example. Generalizing it to API endpoint states would change the instrument contract and require an explicit specification decision; it cannot be presented as a one-line clarification of an already defined general model.

The 109 endpoint rows, async operation lifecycle and WebSocket session transitions are genuine interface/state structure, but endpoint declarations are not the Incus server's implementation code regions. Their contract fields do not, by themselves, satisfy diagram's code-constraint referent. The three included Python scripts are code regions, but implement config parsing and generation, not the API endpoints; they do not convert the API surface into source-code positions.

**Result for the API endpoint/state position hypothesis: inapplicable under the current traverse and diagram specifications.** Neither operation was attempted. This is a bounded result about treating API declarations and operation states as substitutes for code regions/constraints. It is not a claim that the entire 26-file corpus contains no code or that a separate task focused on the included Python scripts could never use these instruments. No such script-focused traversal was selected or attempted.

No code was traversed or changed. No gate was crossed. No cycle/convergence result was produced. No diagram operation was performed.

## Application status

| Item | Status | Boundary / note |
|---|---|---|
| Target identity and revision | Established | Repository, branch, commit, and commit tree pinned above |
| Target boundary | Established | Exact 26-file API-interface/module-contract corpus |
| File inventory | Complete | 26 files; repository tree not truncated |
| Target-declared organisation | Observed | Not an OE topology |
| Endpoint inventory | Complete | 109 rows across seven module endpoint tables |
| constrain | Applied; bounded observation complete | Eight gates and typed relationships recorded |
| Async declarations | Open development items | Four groups in the stated work-in-progress target; resolution belongs to target development |
| traverse | API-position hypothesis inapplicable; not attempted | Current spec requires code observation/production; API endpoint declarations are not server implementation code regions |
| diagram | API-position hypothesis inapplicable; not attempted | Current spec requires code-region nodes and code-constraint guards |
| OE topology construction | Not attempted | No topology has been constructed |
| Binding | Not attempted | No binding has been performed |
| bind-terrain | Absent and deferred | No specification exists in the current operational tree |
| Target modification | None | Target repository remains unchanged |

## Dual output of the Stage 2 observation

The observation has two distinct outputs:

| Output | Audience | Content |
|---|---|---|
| Framework transfer result | OE collection | constrain applicable; API endpoint/state substitution for traverse/diagram inapplicable under current code-anchored specifications; no OE topology or binding |
| Development feedback | incus-skills target development | Eight consolidated constraint areas, four open Async declaration groups, and the config partition/generation provenance chain |

The graph at audits/stage2-constraint.mmd is an OE observation artifact and can also be used as a development aid. It does not modify the target or transfer ownership of its development items to OE. If the target author resolves the four Async groups, the target's own interface records and any development-facing graph copy should be updated by that development process.

## Stage 2 closeout

Stage 2 is **closed as a bounded observation**. constrain was applicable and completed. The specification reading establishes that the current traverse and diagram contracts are code-anchored; treating API endpoint/state declarations as their positions/guards is inapplicable under those contracts. Neither operation was attempted. A generalized bounded-state position model remains a possible future instrument-design decision, not a result of this observation.

The first target's closeout remains unchanged. Both target-level records are available as independent inputs to cross-target comparison.

## Continuation entry

The second target is pinned to incus-skills/incus-skills commit e9384162632acad6a6472ee06000b12d17de98a9, with the 26-file boundary listed above. The baseline inventory and constrain observation are complete. The four Async groups are open development items in the stated work-in-progress target, not defects submitted for external adjudication. The API endpoint/state position hypothesis is inapplicable under the current code-anchored traverse/diagram specifications; neither operation was attempted. The graph serves both as the OE constraint-observation record and as a development aid for the target author. Stage 2 is closed; cross-target comparison is recorded separately in audits/external-application-comparison.md. The target repository was not modified.
