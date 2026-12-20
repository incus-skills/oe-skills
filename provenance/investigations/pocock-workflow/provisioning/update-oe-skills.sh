#!/usr/bin/env bash
#````bash
#!/usr/bin/env bash
# =============================================================================
# update-oe-skills.sh
# =============================================================================
# Updates the oe-skills repo to reflect the widenings from the design session.
#
# Changes:
#   - Adds 2 new skills: bind-terrain, tension
#   - Updates INGRESS.md (EOP/LPL/terrain/instruments layering, five-component
#     orthogonality, three-level distinction, productive tension)
#   - Updates POLICY.md (rules 7a, 12, 13, 14)
#   - Updates SKILLS-TOPOLOGY.md (new nodes, edges, cycles)
#   - Adds WORKFLOWS.md (5 task-type mermaid diagrams)
#   - Adds DOCS-FORM.md (the _docs.md template)
#   - Adds skills/map-entropy/_docs.md (worked example)
#   - Updates extend-skills (conditionality principle)
#   - Updates calibrate (skill participation monitoring)
#
# Adopted policies:
#   - skills-development/heredoc/POLICY.md (revision 2.0.0)
#   - oe-skills/POLICY.md
#
# Pattern model:
#   - All file content wrapped in functions (P1)
#   - write_file is the standard write path
#   - Distinct delimiters per heredoc
#
# Idempotent: safe to re-run. Existing files are overwritten.
# =============================================================================

set -euo pipefail

readonly REPO_DIR="${1:-.}"
readonly VERSION="0.2.0"

# --- write_file helper -------------------------------------------------------

write_file() {
  local dest="$1"
  local content="$2"
  mkdir -p "$(dirname "$dest")"
  printf '%s\n' "$content" >"$dest"
}

# --- New skill: bind-terrain -------------------------------------------------

skill_bind_terrain() {
  cat <<'OE_SKILL_BIND_TERRAIN_EOF'
---
name: bind-terrain
description: "Use when the session's terrain changes and the instruments need to be re-bound to the new terrain's vocabulary."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, terrain, binding, eop, lpl]
    related_skills: [gait, route-position, anchor, traverse]
---

# Bind-Terrain

## Overview

Re-bind the LPL grammar onto a new terrain's ecology. The EOP is the
same. The LPL is the same. The instruments are re-specialized. This
is a re-binding operation, not an entry. You do not "enter" an EOP.
You re-bind the instruments to a different terrain within the same
EOP.

## When to Use

- When the session's terrain changes (codebase → temporal system,
  codebase → pattern ecology)
- When `gait` detects that the current instruments are producing
  terrain-inappropriate output (the vocabulary no longer matches
  the terrain's ecology)
- At project inception, when the terrain is first identified

## Procedure

1. **Identify the terrain type.** What is the EOP operating on?
   Codebase, temporal system, pattern ecology, or other.

2. **Map the LPL grammar onto the terrain.** The grammar is
   terrain-agnostic. The mapping is:
   - "Position" → the terrain's observer positions
   - "Gradient" → the terrain's high-sensitivity regions
   - "Gate" → the terrain's constraints
   - "Re-entry" → the terrain's re-entry surfaces
   - "Convergence" → the terrain's stability condition

3. **Specialize the instruments.** For each terrain-agnostic
   core skill, determine its terrain-specific form:
   - `traverse` → "write code" / "trace a recurrent movement" /
     "navigate a temporal sequence"
   - `adequate` → "test-as-perturbation" / "phase-marker
     verification" / "recurrence check"
   - `diagram` → "map module boundaries" / "map temporal
     structure" / "map locus transitions"

4. **Record the binding.** The binding is a property of the
   session, not of the terrain. It is stored in the session's
   context (not in a file). The next `bind-terrain` invocation
   supersedes it.

5. **Verify the binding.** After re-binding, invoke `route-position`
   with the new terrain's topological state. If the routing
   produces coherent instrument selections, the binding is valid.
   If it produces incoherent selections (routing to an instrument
   whose terrain-specific form doesn't exist), the binding is
   incomplete. Flag the gap.

## What this is NOT

- Not "entering" an EOP. The EOP is the context. You're always
  in it. You re-bind the instruments.
- Not a one-time operation. The binding is re-evaluated when the
  terrain changes.
- Not a terrain-specific skill. It's a meta-skill that operates
  on the terrain-agnostic core.

## Common Pitfalls

- Treating the binding as a configuration file (it's session
  context, not a file)
- Forgetting to re-bind after a terrain change (the instruments
  produce terrain-inappropriate output)
- Conflating the LPL (grammar, terrain-agnostic) with the
  instruments (vocabulary, terrain-specific)

## Verification Checklist

- [ ] Terrain type identified
- [ ] LPL grammar mapped onto terrain's ecology
- [ ] Instruments specialized for the terrain
- [ ] Binding recorded in session context
- [ ] `route-position` produces coherent selections under the
      new binding
OE_SKILL_BIND_TERRAIN_EOF
}

# --- New skill: tension ------------------------------------------------------

skill_tension() {
  cat <<'OE_SKILL_TENSION_EOF'
---
name: tension
description: "Use when traversability and reconstructability are in local conflict at a diagram node."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, tension, mfhis, tree, productive-tension]
    related_skills: [diagram, reconstruct, calibrate]
---

# Tension

## Overview

Manage the local resolution of the productive tension between
traversability (The Tree) and reconstructability (MFHIS) at a
specific diagram node. The tension is always present. It is the
engine, not a problem to be solved. `tension` determines the
local priority and records the resolution as a property of the
node.

## When to Use

- When `diagram` produces a compression that is tighter (more
  traversable) but loses re-entry pathways (less reconstructable)
- When `reconstruct` produces a compression that is looser (more
  reconstructable) but harder to traverse
- When `calibrate` detects that the traversability/reconstructability
  balance has shifted at a specific node
- When a new observer reports that a diagram node is "unreadable"
  (traversability too low) or "unverifiable" (reconstructability
  too low)

## Procedure

1. **Detect the conflict.** Identify the specific node where
   traversability and reconstructability are in tension. The
   conflict is: "this node's compression prioritizes X at the
   expense of Y."

2. **Determine the local priority.** Is this node a *navigation*
   node (the observer needs to traverse it quickly → prioritize
   traversability) or a *verification* node (the observer needs
   to re-derive the structure → prioritize reconstructability)?
   The priority is a property of the node's role in the topology,
   not a global rule.

3. **Record the resolution.** Annotate the node in the diagram:
   - `tension: traversability-priority` or `tension:
     reconstructability-priority`
   - The rationale (why this node prioritizes one over the other)
   - The trade-off (what was lost: re-entry pathways or
     navigation speed)

4. **Flag for the next observer.** The annotation tells the next
   observer: "this node's compression is local. It does not
   represent the global balance. The tension is resolved here in
   favor of X. If you need Y, you must re-derive from the
   traversed region, not from this node's compression."

5. **Check for systemic tension.** If more than N nodes (N
   calibrated by `calibrate`) have the same tension resolution,
   the tension is systemic, not local. The LPL grammar may need
   adjustment. Flag it.

## What this is NOT

- Not a global rule. The resolution is per-node.
- Not a problem to be solved. The tension is the engine.
- Not a substitute for `diagram` or `reconstruct`. It arbitrates
  between them. It doesn't produce the compression.
- Not a one-time decision. The tension shifts as the topology
  changes. The resolution is re-evaluated at `re-enter`.

## Common Pitfalls

- Resolving the tension globally (one rule for all nodes)
- Ignoring the tension (letting one dimension dominate)
- Treating the resolution as permanent (it's local and
  re-evaluated)
- Forgetting to flag the trade-off (the next observer doesn't
  know what was lost)

## Verification Checklist

- [ ] Conflict identified at a specific node
- [ ] Local priority determined (traversability or
      reconstructability)
- [ ] Resolution recorded on the node with rationale
- [ ] Trade-off flagged
- [ ] Systemic tension check performed
- [ ] Next observer can see the resolution and its limits
OE_SKILL_TENSION_EOF
}

# --- Updated INGRESS.md ------------------------------------------------------

ingress_md() {
  cat <<'OE_INGRESS_EOF'
# INGRESS.md — OE Skills: Initial Position

## Status

This collection contains two distinct layers:

1. **The pattern language (LPL)**: the notation system (topology,
   policy, artifact classification, routing grammar) that governs
   how compressions are composed, validated, and re-entered.
   Terrain-agnostic.

2. **The instruments**: 28 stabilized compressions of recurrent
   movements observed in the operational ecology of agent sessions
   on codebase terrains. Terrain-specific.

The language is the grammar. The instruments are the sentences.
A new terrain produces new sentences under the same grammar.

- Collection established: 2026-11
- Current position: Self-referential application (converging the
  skills against their own policy)
- No external application has occurred yet
- ε is uncalibrated (no `calibrate` history)
- The Rosetta stone is pending (no `index` observation of the
  collection's own vocabulary)

---

## The Layering

| Layer | What it is | Language-dependent? |
|---|---|---|
| **EOP** (Ecology Oriented Programming) | Methodology. Meta-position. The discipline of operating within an observable ecology. | No. Language-agnostic. |
| **LPL** (Locus Pattern Language) | The pattern language within EOP. The grammar: topology structure, policy, artifact classification, routing. | No. Terrain-agnostic. |
| **Terrain** | What the EOP operates *on*. Has its own implementation language, its own ecology, its own observer positions. | Yes. |
| **Instruments** | The 28 skills. Re-bound per terrain via `bind-terrain`. | Partially. Grammar same, vocabulary terrain-specific. |

The "programming" in Ecology Oriented Programming is not a
reference to a PL. It is the *act* — the operation of navigating,
perturbing, and re-entering within an ecology. The ecology is
observable in the target terrain.

---

## The Disciplines

| Discipline | Question | Function |
|---|---|---|
| **MFHIS** | What becomes visible from this position, and what remains reconstructable? | Observational discipline |
| **The Tree** | What is coupled to what, and what other positions become reachable? | Structural navigation discipline |
| **Calendar** | When and in what recurrence does a relation become available, activated, or re-enterable? | Temporal availability discipline |
| **The Tree × Calendar** | Which structural re-entry becomes possible under which temporal condition? | Conditioned structural re-entry |

**Note:** "The Tree" (capitalized, with article) refers to the
discipline. Lowercase "tree," "node," "edge" refer to graph
theory structures in the diagram syntax.

### Negative Constraints

| Discipline | Must not become |
|---|---|
| MFHIS | Ontology (claims what *exists* rather than what *is visible*) |
| The Tree | Prescribed sequence (the topology becomes a pipeline) |
| Calendar | Scheduler (temporal availability becomes a fixed schedule) |
| The Tree × Calendar | "Where + when" (the coupling collapses to a coordinate pair) |

### The Productive Tension

MFHIS preserves reconstructability. The Tree preserves
traversability. They are in *productive tension*: a compression
that is tighter (more traversable) loses re-entry pathways (less
reconstructable). The tension is the engine, not a problem to be
solved. `tension` manages the local resolution at each node.

---

## The Five-Component Orthogonality

| Component | Role | Surface |
|-----------|------|---------|
| **OE (Operational Ecology)** | The shared field | The relational terrain where forces, gradients, affordances, back-actions, and observer populations exist |
| **MFHIS** | Observational discipline | Preserves reconstructability |
| **The Tree** | Structural navigation discipline | Compresses stable relations into traversable structure |
| **Calendar** | Temporal availability discipline | Exposes when relations become available |
| **EOP** | Ecological programming context | The context in which the disciplines become operational |

OE is the shared field. MFHIS, The Tree, and Calendar are
orthogonal disciplines applied to it. EOP is the context in which
they operate. None is prior to the others. Their distinctions are
separable but coupled through the shared field.

---

## What Has Been Established

| Element | Status |
|---------|--------|
| 28 skills written | Converged (structure stable, content fluid) |
| SKILLS-TOPOLOGY.md | Converged (edges, gates, cycles, gradient) |
| POLICY.md (14 rules) | Converged (normative, testable) |
| Corollary table (vs. Pocock) | Converged (the inversion is structural) |
| Diagram policy (from skills-development) | Converged (adopted) |
| Session layer (gait, snapshot, widen) | Converged (structure, not yet exercised) |
| Workflow diagrams (5 task types) | Converged (paths through topology) |
| EOP/LPL/terrain/instruments layering | Converged (stabilized in session) |
| Five-component orthogonality | Converged (stabilized in session) |
| Productive tension as structural element | Converged (stabilized in session) |
| Negative constraints for disciplines | Converged (stabilized in session) |

---

## What Remains Open

| Open Question | Status |
|---------------|--------|
| The Rosetta stone (index of the collection's own vocabulary) | Pending `index` observation |
| ε calibration | Pending `calibrate` history |
| External application (generalization test) | Pending self-referential convergence |
| Whether the method transfers across runtimes | Not yet tested |
| Whether the compression into SKILL.md preserves reconstructability | Not yet tested |
| The policy compliance evidence for each skill | Pending first application |
| The Calendar dimension in SKILLS-TOPOLOGY.md | Pending (temporal availability annotations) |
| The LPL grammar's terrain-agnostic core vs. terrain-specific vocabulary | Pending `bind-terrain` application |

These are not prerequisites for action. They are recorded so that
future sessions can recognize what has not yet been established.

---

## The Three Levels This Collection Preserves

| Level | What it is | Where it lives |
|-------|-----------|---------------|
| **Operational ecology** | The actual sessions: agents applying skills, producing differences, updating diagrams | Git history, session logs (external) |
| **Recurrent operational movements** | The patterns that emerge: the cycles, the gradient shifts, the convergence events | SKILLS-TOPOLOGY.md (the cycles table), diagram git history |
| **Methodological descriptions (instruments)** | The SKILL.md files as provisional compressions of the movements | `skills/*/SKILL.md` |

The three levels are not a hierarchy. They are epistemic
dependencies. A SKILL.md (level 3) is a compression of a
recurrent movement (level 2) that was observed in an operational
session (level 1). The compression is provisional. It is revised
by `extend-skills` when the observation contradicts it.

---

## Ingress Points

The observer selects the ingress that matches their position.

| Ingress | Function | Where to Start |
|---------|----------|---------------|
| **Operational** | "I need to do X." Which skill? | SKILLS-TOPOLOGY.md → the gradient → the routing table |
| **Structural** | "How does this work?" What's the shape? | This INGRESS.md → SKILLS-TOPOLOGY.md → POLICY.md |
| **Normative** | "What are the rules?" What's prohibited? | POLICY.md (rules 1–14) |
| **Comparative** | "How is this different from Pocock?" | The corollary table (provisional, pending `index`) |
| **Continuation** | "I'm resuming." Where was I? | The last diagram commit (git log) → the gradient → `entrain-existing` |
| **Investigative** | "What's not yet established?" | The "What Remains Open" table above |
| **Disciplinary** | "What are the disciplines?" What governs the instruments? | The "Disciplines" section above + POLICY.md rules 12–14 |

The observer is not led. They are given access.

---

## Entry Prompt for the Next Session

1. This collection contains two layers: the LPL (grammar,
   terrain-agnostic) and the instruments (vocabulary,
   terrain-specific).
2. The self-referential application is in progress.
3. The Rosetta stone is pending. The vocabulary is provisional
   until `index` is applied.
4. ε is uncalibrated.
5. The external application has not occurred.
6. Your position is inside the emerging ecology, not outside it.
7. The sufficiency constraint applies.
8. You are free to enter from any ingress.
9. "The Tree" (capitalized, with article) is the discipline.
   Lowercase "tree" is a graph theory structure.
10. EOP is the context. You do not "enter" it. You re-bind
    instruments to a terrain via `bind-terrain`.

---

## What This Collection Is Not

- Not a methodology (the EOP is the methodology; this is the LPL + instruments)
- Not a pipeline (the operations are concurrent)
- Not a tutorial (it doesn't teach; it tests)
- Not a documentation site (the website is a projection, not the source)
- Not a deliverable (it's a preservation surface)
- Not final (every SKILL.md is a provisional compression)
- Not a catalog (patterns are conditional on participation above threshold)
- Not a set of fixed instruments (they are compressions that transform with the movement)

---

## Relationship to operational-method-ecology

This collection is the LPL + instruments. The
`operational-method-ecology` repository is the investigation into
the method. This collection preserves the grammar and the
vocabulary. That repository preserves the conditions under which
the understanding of the grammar and vocabulary develops. They
are complementary. Neither subsumes the other.
OE_INGRESS_EOF
}

# --- Updated POLICY.md -------------------------------------------------------

policy_md() {
  cat <<'OE_POLICY_EOF'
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
OE_POLICY_EOF
}

# --- Updated SKILLS-TOPOLOGY.md ----------------------------------------------

skills_topology() {
  cat <<'OE_TOPOLOGY_EOF'
# SKILLS-TOPOLOGY.md

## Purpose
The traversal topology of the skills themselves. Read by
`route-position`. Updated by `extend-skills`.

## Traversal Topology

```mermaid
flowchart TD
    ANCHOR["> anchor]
    ENTRAIN["> entrain]
    ENTRAIN_EXISTING["> entrain-existing]
    BIND[bind-terrain]
    OBSERVE[observe-topology]
    INDEX[index]
    EXPOSE[expose-gradient]
    CONSTRAIN[constrain]
    TRAVERSE[traverse]
    RECONSTRUCT[reconstruct]
    ADEQUATE[adequate]
    DIAGRAM[diagram]
    TENSION[tension]
    SHIFT[shift]
    PERTURB[perturb]
    FOLLOW[follow-gradient]
    RE_ENTER[re-enter]
    RE_ATTR[re-attribute]
    ROUTE[route-position]
    CALIBRATE[calibrate]
    PROJECT[project]
    SORT[sort-constraints]
    EXPAND[expand-position-space]
    EXTEND[extend-skills]
    GAIT[gait]
    SNAPSHOT[snapshot]
    WIDEN[widen]

    %% INGRESS
    ANCHOR --> ENTRAIN : new project
    ANCHOR --> ENTRAIN_EXISTING : existing project
    ANCHOR --> BIND : terrain identified
    BIND --> ROUTE : instruments re-bound
    ENTRAIN --> OBSERVE : no existing topology
    ENTRAIN_EXISTING --> TRAVERSE : task located
    OBSERVE --> INDEX : structure identified
    INDEX --> CONSTRAIN : roles mapped
    EXPOSE --> CONSTRAIN : gradient identified

    %% CORE TRAVERSAL
    CONSTRAIN --> TRAVERSE : tightest gate
    TRAVERSE --> RECONSTRUCT : fluid distinction
    RECONSTRUCT --> TRAVERSE : converged
    RECONSTRUCT --> SHIFT : challenged
    TRAVERSE --> ADEQUATE : writing code
    ADEQUATE --> TRAVERSE : test passes
    TRAVERSE --> DIAGRAM : code changed
    DIAGRAM --> TENSION : traversability/reconstructability conflict
    TENSION --> DIAGRAM : local resolution recorded
    DIAGRAM --> TRAVERSE : gradient shifted
    TRAVERSE --> PERTURB : entropy > 3
    PERTURB --> TRAVERSE : convergent core
    PERTURB --> CONSTRAIN : fully fluid
    TRAVERSE --> FOLLOW : failure
    FOLLOW --> TRAVERSE : fix applied
    TRAVERSE --> SHIFT : unsatisfiable gate
    SHIFT --> TRAVERSE : resolved
    TRAVERSE --> CONSTRAIN : new constraint
    CONSTRAIN --> SORT : multiple issues
    SORT --> TRAVERSE : next issue

    %% SESSION
    TRAVERSE --> RE_ENTER : session ending
    RE_ENTER --> DIAGRAM : topology updated
    RE_ENTER --> CALIBRATE : thresholds
    CALIBRATE --> RE_ATTR : updated
    RE_ENTER --> RE_ATTR : context lost
    RE_ATTR --> ENTRAIN_EXISTING : next session

    %% OUTPUT
    TRAVERSE --> PROJECT : ready for integration
    PROJECT --> DIAGRAM : merged

    %% EXPANSION
    TRAVERSE --> EXPAND : void pressure
    EXPAND --> TRAVERSE : new position
    EXPAND --> EXTEND : new skill needed

    %% SELF-MODIFICATION
    RE_ENTER --> EXTEND : pattern identified
    EXTEND --> ROUTE : topology updated

    %% SESSION LAYER (concurrent)
    GAIT --> WIDEN : clarifying/opening
    GAIT --> SNAPSHOT : shifting
    GAIT --> ROUTE : cycling/confirmatory
    GAIT --> BIND : terrain change detected
    WIDEN --> GAIT : frame expanded
    SNAPSHOT --> GAIT : committed
    ROUTE --> TRAVERSE : ready to move
    ROUTE --> CONSTRAIN : constraint pressure
    ROUTE --> PERTURB : convergence pressure
    ROUTE --> FOLLOW : failure observed
    ROUTE --> EXPOSE : no clear direction
    ROUTE --> RECONSTRUCT : drift pressure
    ROUTE --> RE_ATTR : session ending
````

## Cycles

| Cycle                   | Path                                                              | Type            |
| ----------------------- | ----------------------------------------------------------------- | --------------- |
| Node convergence        | traverse → reconstruct → traverse                                 | Convergence     |
| Constraint feedback     | traverse → constrain → traverse                                   | Convergence     |
| Perturbation resolution | traverse → shift → traverse                                       | Convergence     |
| Design convergence      | traverse → perturb → traverse                                     | Convergence     |
| Bug resolution          | traverse → follow-gradient → traverse                             | Convergence     |
| Topology update         | traverse → diagram → traverse                                     | Convergence     |
| **Tension resolution**  | **diagram → tension → diagram**                                   | **Convergence** |
| Session cycle           | traverse → re-enter → re-attribute → entrain-existing → traverse  | Re-entry        |
| Calibration loop        | re-enter → calibrate → traverse                                   | Convergence     |
| Skill evolution         | traverse → re-enter → extend-skills → route-position → traverse   | Re-entry        |
| **Terrain re-binding**  | **gait → bind-terrain → route-position → traverse**               | **Re-entry**    |
| **Drift detection**     | traverse → reconstruct → shift → traverse (3+ times, no progress) | **Drift**       |

## Gates

| Skill                 | Gate                                                 | Type       |
| --------------------- | ---------------------------------------------------- | ---------- |
| entrain               | anchor established                                   | structural |
| entrain-existing      | anchor + diagrams exist                              | structural |
| bind-terrain          | terrain type identified                              | structural |
| constrain             | distinction list exists                              | structural |
| traverse              | constraint graph + gradient                          | structural |
| reconstruct           | specific distinction to test                         | contingent |
| adequate              | code exists at node (terrain-specific)               | structural |
| diagram               | code change occurred                                 | structural |
| tension               | traversability/reconstructability conflict at a node | contingent |
| shift                 | constrained delta exists                             | contingent |
| perturb               | design decision, entropy > 3                         | contingent |
| follow-gradient       | failure observed                                     | contingent |
| re-enter              | session has occurred                                 | structural |
| re-attribute          | session ending                                       | structural |
| calibrate             | re-enter evidence exists                             | structural |
| project               | tests pass + diagram updated                         | structural |
| sort-constraints      | constraint graph + issues positioned                 | structural |
| expand-position-space | gap identified                                       | contingent |
| extend-skills         | recurring pattern identified                         | contingent |

## Gradient (Skill Invocation Frequency)

| Rank | Skill                      | Frequency                  |
| ---- | -------------------------- | -------------------------- |
| 1    | traverse                   | Very high                  |
| 2    | reconstruct                | High                       |
| 3    | diagram                    | High                       |
| 4    | constrain                  | Medium-high                |
| 5    | route-position             | Medium-high                |
| 6    | adequate                   | Medium                     |
| 7    | shift                      | Medium                     |
| 8    | perturb                    | Medium-low                 |
| 9    | follow-gradient            | Medium-low                 |
| 10   | tension                    | Medium-low                 |
| 11   | re-enter                   | Low                        |
| 12   | calibrate                  | Low                        |
| 13   | re-attribute               | Low                        |
| 14   | expose-gradient            | Low                        |
| 15   | sort-constraints           | Low                        |
| 16   | project                    | Low                        |
| 17   | expand-position-space      | Low                        |
| 18   | extend-skills              | Low                        |
| 19   | observe-topology           | Very low                   |
| 20   | index                      | Very low                   |
| 21   | entrain / entrain-existing | Very low                   |
| 22   | anchor                     | Very low                   |
| 23   | bind-terrain               | Very low                   |
| 24   | gait                       | Continuous (session layer) |
| 25   | snapshot                   | Low (session layer)        |
| 26   | widen                      | Low (session layer)        |

## Prohibited

- Phantom skills (no SKILL.md)
- Disconnected skills (no edges)
- Ungated traversal of gated skills
- Infinite drift cycle (3+ repetitions without progress)
- Terrain-specific assumptions in the LPL grammar (Rule 14)
- Global tension resolution (Rule 12: tension is per-node)
OE_TOPOLOGY_EOF
}

# --- WORKFLOWS.md -------------------------------------------------------------

workflows_md() {
  cat <<'OE_WORKFLOWS_EOF'

# WORKFLOWS.md — Common Task Paths Through the Topology

Each workflow is a path through the topology, not a chain. The
session layer (gait, widen, snapshot) is concurrent throughout.

---

## Task: New Project

```mermaid
flowchart TD
    subgraph Session ["Session Layer (concurrent)"]
        GAIT[gait]
        WIDEN[widen]
        SNAP[snapshot]
    end

    ANCHOR[anchor] --> BIND[bind-terrain]
    BIND --> ENTRAIN[entrain]
    ENTRAIN --> OBSERVE[observe-topology]
    OBSERVE --> INDEX[index]
    INDEX --> CONSTRAIN[constrain]
    CONSTRAIN --> TRAVERSE[traverse]

    subgraph Core ["Traversal Core (cyclic)"]
        TRAVERSE --> RECONSTRUCT[reconstruct]
        RECONSTRUCT -->|converged| TRAVERSE
        RECONSTRUCT -->|challenged| SHIFT[shift]
        SHIFT -->|resolved| TRAVERSE
        TRAVERSE --> ADEQUATE[adequate]
        ADEQUATE -->|pass| TRAVERSE
        TRAVERSE --> DIAGRAM[diagram]
        DIAGRAM --> TENSION[tension]
        TENSION -->|resolved| DIAGRAM
        DIAGRAM -->|gradient shifted| TRAVERSE
        TRAVERSE --> PERTURB[perturb]
        PERTURB -->|converged| TRAVERSE
        PERTURB -->|fully fluid| CONSTRAIN
    end

    TRAVERSE --> EXPOSE[expose-gradient]
    EXPOSE --> CONSTRAIN

    TRAVERSE --> REENTER[re-enter]
    REENTER --> CALIBRATE[calibrate]
    CALIBRATE --> REATTR[re-attribute]

    GAIT -.->|classify| TRAVERSE
    WIDEN -.->|open frame| ENTRAIN
    SNAP -.->|commit| DIAGRAM
```

---

## Task: New Feature (Existing Project)

```mermaid
flowchart TD
    subgraph Session ["Session Layer (concurrent)"]
        GAIT[gait]
        SNAP[snapshot]
    end

    ENTEX[entrain-existing] --> CONSTRAIN[constrain]
    CONSTRAIN --> TRAVERSE[traverse]

    subgraph Core ["Traversal Core (cyclic)"]
        TRAVERSE --> RECONSTRUCT[reconstruct]
        RECONSTRUCT -->|converged| TRAVERSE
        RECONSTRUCT -->|challenged| SHIFT[shift]
        SHIFT -->|resolved| TRAVERSE
        TRAVERSE --> ADEQUATE[adequate]
        ADEQUATE -->|pass| TRAVERSE
        TRAVERSE --> DIAGRAM[diagram]
        DIAGRAM --> TENSION[tension]
        TENSION -->|resolved| DIAGRAM
        DIAGRAM -->|gradient shifted| TRAVERSE
        TRAVERSE --> PERTURB[perturb]
        PERTURB -->|converged| TRAVERSE
        PERTURB -->|fully fluid| CONSTRAIN
        TRAVERSE --> FOLLOW[follow-gradient]
        FOLLOW -->|fix applied| TRAVERSE
    end

    TRAVERSE --> PROJECT[project]
    PROJECT --> DIAGRAM
    TRAVERSE --> REENTER[re-enter]
    REENTER --> CALIBRATE[calibrate]
    CALIBRATE --> REATTR[re-attribute]

    GAIT -.->|classify| TRAVERSE
    SNAP -.->|commit| DIAGRAM
```

---

## Task: Bug Fix

```mermaid
flowchart TD
    subgraph Session ["Session Layer (concurrent)"]
        GAIT[gait]
        SNAP[snapshot]
    end

    ENTEX[entrain-existing] --> FOLLOW[follow-gradient]

    subgraph Descent ["Gradient Descent"]
        FOLLOW -->|locate boundary| POS3[three positions]
        POS3 -->|compare| ROOT[root cause identified]
        ROOT -->|entropy = 0| FIX[traverse: fix]
    end

    FIX --> ADEQUATE[adequate]
    ADEQUATE -->|test passes| DIAGRAM[diagram]
    DIAGRAM --> CASCADE{cascade check}
    CASCADE -->|stable| REENTER[re-enter]
    CASCADE -->|unstable| FOLLOW

    GAIT -.->|classify| FOLLOW
    SNAP -.->|commit| DIAGRAM
```

---

## Task: Architecture Improvement

```mermaid
flowchart TD
    subgraph Session ["Session Layer (concurrent)"]
        GAIT[gait]
        WIDEN[widen]
        SNAP[snapshot]
    end

    ENTEX[entrain-existing] --> EXPOSE[expose-gradient]
    EXPOSE --> OBSERVE[observe-topology]
    OBSERVE --> INDEX[index]
    INDEX --> CONSTRAIN[constrain]
    CONSTRAIN --> PERTURB[perturb]

    subgraph Design ["Design Convergence"]
        PERTURB -->|converged core| TRAVERSE[traverse]
        PERTURB -->|fully fluid| CONSTRAIN
    end

    TRAVERSE --> RECONSTRUCT[reconstruct]
    RECONSTRUCT -->|converged| TRAVERSE
    RECONSTRUCT -->|challenged| SHIFT[shift]
    SHIFT -->|resolved| TRAVERSE
    TRAVERSE --> ADEQUATE[adequate]
    ADEQUATE -->|pass| TRAVERSE
    TRAVERSE --> DIAGRAM[diagram]
    DIAGRAM --> TENSION[tension]
    TENSION -->|resolved| DIAGRAM
    DIAGRAM --> REENTER[re-enter]

    GAIT -.->|classify| PERTURB
    WIDEN -.->|open frame| EXPOSE
    SNAP -.->|commit| DIAGRAM
```

---

## Task: Multi-Session Continuation

```mermaid
flowchart TD
    subgraph Prev ["Previous Session"]
        REENTER[re-enter] --> REATTR[re-attribute]
    end

    subgraph Next ["New Session"]
        ENTEX[entrain-existing] --> ROUTE[route-position]

        ROUTE -->|constraint pressure| CONSTRAIN[constrain]
        ROUTE -->|convergence pressure| PERTURB[perturb]
        ROUTE -->|failure observed| FOLLOW[follow-gradient]
        ROUTE -->|no clear direction| EXPOSE[expose-gradient]
        ROUTE -->|drift pressure| RECONSTRUCT[reconstruct]
        ROUTE -->|ready to move| TRAVERSE[traverse]
        ROUTE -->|terrain change| BIND[bind-terrain]
        ROUTE -->|session ending| REENTER2[re-enter]

        CONSTRAIN --> TRAVERSE
        PERTURB --> TRAVERSE
        FOLLOW --> TRAVERSE
        EXPOSE --> CONSTRAIN
        RECONSTRUCT -->|converged| TRAVERSE
        RECONSTRUCT -->|challenged| SHIFT[shift]
        SHIFT --> TRAVERSE
        BIND --> ROUTE : re-bound
    end

    REATTR ==>|diagram is the handoff| ENTEX
    TRAVERSE -.->|state change| ROUTE
```

---

## Task: Terrain Change

```mermaid
flowchart TD
    subgraph Current ["Current Terrain"]
        TRAVERSE1[traverse] --> REENTER1[re-enter]
        REENTER1 --> REATTR1[re-attribute]
    end

    subgraph Transition ["Re-binding"]
        GAIT[gait] -->|terrain change detected| BIND[bind-terrain]
        BIND -->|instruments re-specialized| ROUTE[route-position]
    end

    subgraph New ["New Terrain"]
        ROUTE --> TRAVERSE2[traverse]
        TRAVERSE2 --> DIAGRAM2[diagram]
        DIAGRAM2 --> TENSION2[tension]
        TENSION2 --> DIAGRAM2
    end

    REATTR1 -.->|session context preserved| GAIT
    BIND -.->|LPL grammar unchanged| ROUTE
```

---

## Reading the Diagrams

- **Solid arrows** (`-->`): directed traversal (one skill completes, next begins)
- **Dashed arrows** (`-.->`): concurrent session-layer operations
- **Thick arrows** (`==>`): the re-entry edge (the diagram IS the handoff)
- **Subgraphs**: structural boundaries (traversal core, session layer, descent)
- **Decision nodes** (`{}`): topology state determines the next route
- **The cycle** within the traversal core is the standing wave: the
  convergence signal. The distinction is stabilizing. The cycle
  IS the work.
OE_WORKFLOWS_EOF
}

# --- DOCS-FORM.md -------------------------------------------------------------

docs_form_md() {
  cat <<'OE_DOCS_FORM_EOF'

# DOCS-FORM.md — The _docs.md Template

The `_docs.md` form for each skill. The docs website is a
_projection_ of these files, not the source. The source of truth
is: SKILL.md → SKILLS-TOPOLOGY.md → POLICY.md → diagrams.

## Authority Chain

```
POLICY.md → SKILLS-TOPOLOGY.md → SKILL.md → _docs.md → website
```

Each level is a projection of the one above. The website is the
most lossy. The policy is the least.

## Template

````markdown
# The /<skill-name> Skill

<One-sentence job description.>

## What it does

<The perturbation. The position. What it observes that other
positions cannot. The convergence test it performs. 2–3
paragraphs.>

## When to reach for it

<The topological state that triggers it.>

| What you have (topological state) | Reach for         |
| --------------------------------- | ----------------- |
| <state A>                         | <this skill>      |
| <state B>                         | <adjacent skill>  |
| <state C>                         | <different skill> |

## Where it sits in the topology

```mermaid
flowchart LR
    <incoming> -->|trigger| THIS[<this skill>]
    THIS -->|output| <outgoing>
    THIS -.->|concurrent| <inline skill>
```
````

Cycles it participates in:

- <cycle 1>
- <cycle 2>

## What it produces

| Output     | Classification                          | Where it lives |
| ---------- | --------------------------------------- | -------------- |
| <output 1> | <code/diagram/comment/skill/difference> | <location>     |

## Common questions

**Q: <The collapse warning this skill addresses.>**
A: <How the skill operationalizes the push factor.>

**Q: <The boundary with an adjacent skill.>**
A: <How to tell which one to use.>

**Q: <The "is this working?" question.>**
A: <The convergence evidence to look for.>

## It's working if

- <Topological sign 1: the gradient shifted>
- <Topological sign 2: the gate was satisfied>
- <Topological sign 3: the convergence evidence is present>
- <Topological sign 4: the next skill is correctly routed>

## Source

This document is a _projection_ of the skill's structure. The
source of truth is:

- `skills/<name>/SKILL.md` (the instrument)
- `SKILLS-TOPOLOGY.md` (the position in the topology)
- `POLICY.md` (the normative constraints)
- `diagrams/` (the actual map, in the project)

This document is updated by `re-enter` when the skill's
structure changes. It is not a deliverable. It is a rendering
of the structure for the reader position.

````

## The Key Structural Difference from Pocock

| | Pocock docs | OE docs |
|---|---|---|
| "Where it fits" | A chain: A → B → C → D | A topology: edges, cycles, adjacencies |
| "When to reach for it" | User intent: "I want to build X" | Topological state: "the gradient is at P with constraint pressure" |
| "What it produces" | An artifact (PRD, spec, ticket) | A classification (code, diagram, difference) |
| "It's working if" | "The artifact looks correct" | "The topology changed in the expected way" |
| Groupings | Sequential (01 → 02 → 03...) | Functional (scale + operation type) |
| The flow | One spine, one direction | Multiple entry points, cycles, concurrent operations |
| Source | The docs ARE the source | The docs are a *projection*. The structure is the source. |

**Note:** The terms "topological state," "constraint pressure,"
"gradient," "drift" in this table are *provisional*. They are
working terms pending `index` observation. The Rosetta stone
will convert them from symbols to indexes.
OE_DOCS_FORM_EOF
}

# --- Worked example: map-entropy _docs.md ------------------------------------

map_entropy_docs() {
  cat <<'OE_MAP_ENTROPY_DOCS_EOF'
# The /map-entropy Skill

Maps the entropy of the remaining position space across sessions.
The diagram IS the map. There is no separate wayfinder file.

## What it does

`map-entropy` maintains the persistent topology of the position
space. It is not a ticket tracker. It is a map of where the
observer can go, where it has been, and where the gradient is
steepest.

The map has four regions:

| Region | What it holds | Operational meaning |
|---|---|---|
| **Traversed** | Consumed positions with convergence evidence | The "decisions so far" — with evidence, not gists |
| **Available** | Untraversed positions reachable under current constraints | The "frontier" — ordered by entropy, not by session count |
| **Constrained** | Positions blocked by pending gates | The "fog" — typed (structural vs. contingent) |
| **Gradient** | High-sensitivity regions | The "where the work is" — measured, not intuited |

A ticket is a unit of *work to be done*. A position is a unit of
*observation to be made*. The work is the traversal. The position
is where you're standing when you do it.

## When to reach for it

`map-entropy` is not user-invoked. It is maintained by:
- `re-enter` at session end (writes the map)
- `entrain-existing` at session start (reads the map)
- `traverse` during a session (updates the map)

| What you have (topological state) | What's active |
|---|---|
| A new project, no existing topology | `anchor` → `bind-terrain` → `entrain` → `observe-topology` |
| An existing project, new session | `entrain-existing` (reads the map) |
| Mid-session, a position is consumed | `traverse` → `diagram` (updates the map) |
| Session ending | `re-enter` → `diagram` (commits the map) |
| The available region is empty | Topology converged. H ≤ ε. |

## Where it sits in the topology

```mermaid
flowchart LR
    REENTER[re-enter] -->|writes| MAP[map-entropy]
    MAP -->|reads| ENTEX[entrain-existing]
    TRAVERSE[traverse] -->|updates| MAP
    MAP -->|gradient + tightest gate| TRAVERSE
    CONSTRAIN[constrain] -->|entropy ordering| MAP
    MAP -->|available region| EXPOSE[expose-gradient]
````

Cycles it participates in:

- **Session cycle**: traverse → re-enter → map-entropy → entrain-existing → traverse
- **Constraint feedback**: traverse → constrain → map-entropy → traverse

## What it produces

| Output                      | Classification | Where it lives        |
| --------------------------- | -------------- | --------------------- |
| `traversal.mmd` (updated)   | Diagram        | `diagrams/`           |
| `constraint.mmd` (updated)  | Diagram        | `diagrams/`           |
| The tightest gate (pointer) | Difference     | In-context            |
| The gradient annotation     | Diagram        | `traversal.mmd`       |
| The entropy estimate        | Diagram        | Ingress node metadata |

There is no separate wayfinder file. The two `.mmd` files ARE
the map. The git history of `diagrams/` IS the journal.

## Common questions

**Q: How is this different from a ticket tracker?**
A: A ticket is consumed by being done. A position is consumed
by being observed. The ticket's completion is binary. The
position's consumption is a convergence event.

**Q: Where is the "fog of war"?**
A: The `constrained` region. But the fog is _typed_: you know
what kind of constraint blocks the position, what entropy it
has, and what would unblock it.

**Q: What replaces the "destination"?**
A: The `anchor`. Position-invariant, not a projection from one
position.

**Q: What replaces the "four ticket types"?**
A: The four regions of the map. The "how" is determined by
`route-position` at traversal time. The "where" is determined
by the map.

## It's working if

- A new session's `entrain-existing` reads the map and _chooses
  its ingress_ based on the gradient
- The traversed region carries convergence evidence
- The constrained region is typed and the blocks are measurable
- The gradient is earned (measured by `expose-gradient`)
- The map is committed with the code (one unit)
- A human who hasn't seen the project can read the map and
  determine: where the work is, what's constrained, where to
  start, how to get back

## Source

This document is a _projection_ of the skill's structure. The
source of truth is:

- `skills/map-entropy/SKILL.md` (the instrument)
- `SKILLS-TOPOLOGY.md` (the position in the topology)
- `POLICY.md` (the normative constraints)
- `diagrams/traversal.mmd` + `diagrams/constraint.mmd` (the
  actual map, in the project)
OE_MAP_ENTROPY_DOCS_EOF
}

# --- Updated extend-skills (conditionality addition) --------------------------

skill_extend_skills() {
  cat <<'OE_SKILL_EXTEND_V2_EOF'
---

name: extend-skills
description: "Use when managing the project-specific skills area as a self-modifying topology."
version: 0.2.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
hermes:
tags: [oe, operational-ecology, self-modification, autopoietic, skill-evolution, conditionality]
related_skills: [re-enter, route-position, diagram, calibrate]
---

# Extend-Skills

## Overview

Manage the project-specific skills area as a self-modifying
topology. The skills are not fixed. They are stabilized
compressions of recurrent movements. They exist conditionally:
while the movement stabilizes above threshold. They carry the
history of their re-entries (hysteresis). They are partially
observer-relative.

## When to Use

- When a traversal reveals a recurring pattern not covered by an existing skill
- When an existing skill produces `constrained` deltas repeatedly
- When a new constraint topology state requires a new control surface
- At `re-enter`: if the session revealed a skill should be modified or retired
- When `calibrate` flags a skill as a dissolution candidate (not invoked across N sessions)

## Procedure

### Adding a skill

1. Identify the gap (recurring, uncovered, stable convergence condition).
2. Write the skill (same structure: Purpose, Trigger, Procedure, What this is NOT, Termination, Output).
3. Update the skills topology (new node, adjacencies, gates, gradient).
4. Validate (not a duplicate, clear trigger, clear output, invocable from topology alone).

### Modifying a skill

1. Identify the failure (repeated constrained deltas, premature convergence).
2. Determine the change (wider perturbation, different axis, new gate).
3. Apply edit authorization rules.
4. Update the skills topology if adjacencies or gates change.

### Retiring a skill (fossilization)

1. Identify the obsolescence:
   - Constraint permanently satisfied
   - Position fully traversed
   - Subsumed by another skill
   - **Dissolution**: not invoked across N consecutive sessions (N calibrated by `calibrate`)
2. Verify no other skill depends on it.
3. Mark as `dissolved` in the topology (not deleted).
4. Preserve the compression in git history (the fossil).
5. Annotate the locus as "unstable" in `traversal.mmd`.
6. The skill can be re-stabilized if the recurrent movement re-emerges.

### Distinguishing language-level from instrument-level edits

- **Language-level** (LPL grammar): changes to POLICY.md, changes
  to the topology structure, changes to the artifact
  classification. These are terrain-agnostic.
- **Instrument-level** (vocabulary): changes to a specific
  SKILL.md's terrain-specific forms. These are terrain-specific.
- A language-level edit affects all terrains. An instrument-level
  edit affects one terrain.

## The Recursive Property

The skills area is the OE's autopoietic core. The system produces
the components (skills) that realize the system. The skills are
stabilized compressions of recurrent movements observed in the
operational ecology. The skills topology is the map of this
self-modification.

## What this is NOT

- Not a plugin system. Not a marketplace. Not a version control
  problem. Not a catalog (patterns are conditional on
  participation above threshold).

## Common Pitfalls

- Adding a skill that duplicates an existing one
- Retiring a skill that other skills depend on
- Modifying the topology from any skill other than `extend-skills`
- Deleting rather than fossilizing (the hysteresis is lost)
- Confusing language-level edits with instrument-level edits
- Not monitoring dissolution (a dead skill in the topology is
  noise)

## Verification Checklist

- [ ] Gap identified with evidence (recurring pattern, repeated deltas, dissolution)
- [ ] Skill written with full structure
- [ ] Skills topology updated (node, edges, gates)
- [ ] Not a duplicate (checked adjacency)
- [ ] Edit authorization applied (rationale, evidence, impact, one-sentence)
- [ ] Language-level vs. instrument-level distinction made
- [ ] Committed with rationale
- [ ] If retired: marked `dissolved`, not deleted. Fossil preserved.
OE_SKILL_EXTEND_V2_EOF
}

# --- Updated calibrate (skill participation monitoring) -----------------------

skill_calibrate() {
  cat <<-'OE_SKILL_CALIBRATE_V2_EOF'
---

name: calibrate
description: "Use when refining the adequacy, sufficiency, and skill-participation thresholds based on session evidence."
version: 0.2.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
hermes:
tags: [oe, operational-ecology, calibration, threshold, epsilon, feedback, participation]
related_skills: [anchor, re-enter, adequate, reconstruct, extend-skills]
---

# Calibrate

## Overview

Refine the adequacy, sufficiency, and skill-participation
thresholds as the project reveals what "valid," "sufficient,"
and "active" actually mean in practice. `anchor` set the initial
values. `calibrate` updates them.

## When to Use

- After every `re-enter` session
- When `reconstruct` produces a `stale convergence` (threshold too lenient)
- When `reconstruct` produces `positional` for a node the agent believed was converged (threshold too strict)
- When `traverse` over-traverses or under-traverses
- When a skill is not invoked across N consecutive sessions (dissolution candidate)
- At project inception, after the first `traverse` pass

## Procedure

### 1. Measure adequacy threshold performance

False positives (converged but shouldn't have been) vs. false
negatives (should have converged but didn't).

### 2. Measure sufficiency threshold performance

Over-traversal vs. under-traversal.

### 3. Measure skill participation

For each skill in the topology: how many sessions since last
invocation? If N > threshold (calibrated value), flag as
dissolution candidate. Pass to `extend-skills`.

### 4. Determine the adjustment

Small steps, not rewrites. WFC heuristic applied to the
threshold.

### 5. Apply the adjustment

Update ingress node metadata. Record date, evidence, old/new
values.

### 6. Record the calibration history

The threshold's provenance. Without it, the threshold is a
magic number.

### 7. Flag convergence of the threshold

Three+ adjustments with shrinking deltas = converging.
Oscillation = anchor problem, not threshold problem.

## What this is NOT

- Not a config file. Not a one-time calibration. Not a
  user-facing knob. Not a substitute for `anchor`.

## Common Pitfalls

- Making large adjustments
- Not recording the history
- Treating oscillation as a threshold problem (it's an anchor
  problem)
- Not monitoring skill participation (dead skills accumulate)
- Letting the user set ε directly

## Verification Checklist

- [ ] FP/FN ratio measured
- [ ] Over/under-traversal measured
- [ ] Skill participation monitored per skill
- [ ] Adjustment is a small step
- [ ] Ingress node updated with new values + history
- [ ] Convergence status of threshold noted
- [ ] Oscillation flagged as anchor problem if detected
- [ ] Dissolution candidates passed to `extend-skills`
OE_SKILL_CALIBRATE_V2_EOF
}

# --- Main execution ------------------------------------------------------------

main() {
  echo "Updating OE skills repo: $REPO_DIR"
  echo "Version: $VERSION"
  echo ""

  # New skill directories

  mkdir -p "$REPO_DIR/skills/bind-terrain"
  mkdir -p "$REPO_DIR/skills/tension"

  # New skills

  write_file "$REPO_DIR/skills/bind-terrain/SKILL.md" "$(skill_bind_terrain)"
  write_file "$REPO_DIR/skills/tension/SKILL.md" "$(skill_tension)"

  # Updated existing skills

  write_file "$REPO_DIR/skills/extend-skills/SKILL.md" "$(skill_extend_skills)"
  write_file "$REPO_DIR/skills/calibrate/SKILL.md" "$(skill_calibrate)"

  # Top-level files

  write_file "$REPO_DIR/oe-skills/INGRESS.md" "$(ingress_md)"
  write_file "$REPO_DIR/POLICY.md" "$(policy_md)"
  write_file "$REPO_DIR/SKILLS-TOPOLOGY.md" "$(skills_topology)"
  write_file "$REPO_DIR/WORKFLOWS.md" "$(workflows_md)"
  write_file "$REPO_DIR/DOCS-FORM.md" "$(docs_form_md)"

  # Worked example _docs.md

  write_file "$REPO_DIR/skills/map-entropy/_docs.md" "$(map_entropy_docs)"

  echo ""
  echo "Update complete."
  echo ""
  echo " New skills: bind-terrain, tension (28 total)"
  echo " Updated skills: extend-skills, calibrate"
  echo " Updated files: INGRESS.md, POLICY.md, SKILLS-TOPOLOGY.md"
  echo " New files: WORKFLOWS.md, DOCS-FORM.md"
  echo " New docs: skills/map-entropy/_docs.md"
  echo ""
  echo " New policy rules: 7a (conditionality), 12 (productive tension),"
  echo " 13 (calendar constraint), 14 (EOP/LPL/terrain layering)"
  echo ""
  echo "Next: run 'anchor' to establish the reference frame for"
  echo "the self-referential application session."
}

main "$@"
#
# ```
#
# **Summary of changes from the initial provisioning:**
#
# | Change | Type | Rationale |
# |---|---|---|
# | `bind-terrain` added | New skill (27th) | Terrain re-binding operation. The LPL is the same, the vocabulary changes. |
# | `tension` added | New skill (28th) | Local resolution of the productive tension between MFHIS and The Tree at a diagram node. |
# | `extend-skills` updated | v0.2.0 | Conditionality principle (rule 7a). Fossilization instead of deletion. Language-level vs. instrument-level distinction. |
# | `calibrate` updated | v0.2.0 | Skill participation monitoring. Dissolution candidate detection. |
# | `INGRESS.md` rewritten | Updated | EOP/LPL/terrain/instruments layering. Five-component orthogonality. Disciplines with negative constraints. Productive tension. Three-level distinction. |
# | `POLICY.md` updated | v0.2.0 | Rules 7a, 12, 13, 14 added. Negative constraints for MFHIS, The Tree, Calendar. EOP/LPL/terrain layering rule. |
# | `SKILLS-TOPOLOGY.md` updated | Updated | Two new nodes. Tension resolution cycle. Terrain re-binding cycle. Updated gradient table. |
# | `WORKFLOWS.md` added | New file | Six task-type mermaid diagrams (including terrain change). |
# | `DOCS-FORM.md` added | New file | The `_docs.md` template. Authority chain. Key structural difference table (marked provisional). |
# | `skills/map-entropy/_docs.md` added | New file | Worked example of the docs form. |
#
#
# `````
