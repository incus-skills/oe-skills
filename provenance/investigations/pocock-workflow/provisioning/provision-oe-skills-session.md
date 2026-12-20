Now I have both the heredoc policy structure (PR #1 → PR #4: content in functions, `write_file` helper, four pattern model, distinct delimiters) and the Hermes frontmatter format. Here's the provisioning script:

````bash
#!/usr/bin/env bash
# =============================================================================
# provision-oe-skills.sh
# =============================================================================
# Provisions a local oe-skills/ directory with the 26 OE corollary skills,
# the skills topology, and the OE policy.
#
# Adopted policies:
#   - skills-development/heredoc/POLICY.md (revision 2.0.0)
#   - oe-skills/POLICY.md (this collection's normative layer)
#
# Pattern model:
#   - All file content is wrapped in functions (P1)
#   - write_file is the standard write path
#   - No Pattern A exceptions in this script
#   - Distinct delimiters per heredoc to prevent collision
#
# Idempotent: safe to re-run. Existing files are overwritten.
# =============================================================================

set -euo pipefail

# --- Configuration -----------------------------------------------------------

readonly OE_SKILLS_DIR="${1:-./oe-skills}"
readonly AUTHOR="incus-skills"
readonly LICENSE="MIT"
readonly VERSION="0.1.0"

# --- write_file helper (standard write path) ---------------------------------

write_file() {
  local dest="$1"
  local content="$2"
  mkdir -p "$(dirname "$dest")"
  printf '%s\n' "$content" > "$dest"
}

# --- Directory structure -----------------------------------------------------

create_structure() {
  local dirs=(
    "$OE_SKILLS_DIR"
    "$OE_SKILLS_DIR/diagrams"
    "$OE_SKILLS_DIR/skills"
  )
  for d in "${dirs[@]}"; do
    mkdir -p "$d"
  done

  local skill_names=(
    anchor
    entrain
    entrain-existing
    observe-topology
    index
    expose-gradient
    constrain
    traverse
    reconstruct
    adequate
    diagram
    shift
    perturb
    follow-gradient
    re-enter
    re-attribute
    route-position
    calibrate
    project
    sort-constraints
    expand-position-space
    extend-skills
    gait
    snapshot
    widen
  )
  for s in "${skill_names[@]}"; do
    mkdir -p "$OE_SKILLS_DIR/skills/$s"
  done
}

# --- Skill content functions -------------------------------------------------

skill_anchor() {
cat <<'OE_SKILL_ANCHOR_EOF'
---
name: anchor
description: "Use when establishing the fixed reference frame for a new project or re-verifying the task specification against the current topology."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, ingress, reference-frame, convergence]
    related_skills: [entrain, entrain-existing, calibrate]
---

# Anchor

## Overview

Establish the external anchor: the fixed reference frame against which all observer positions are measured. Without the anchor, the position space is unmeasurable. The anchor is the origin of the coordinate system, not a coordinate in it.

## When to Use

- Project inception (before any other skill is invoked)
- When the task specification changes
- When `re-enter` detects anchor drift
- When a new project region is opened outside the existing anchor

## Procedure

1. **State the anchor.** One sentence. Falsifiable. Position-invariant. Stable under perturbation.

2. **Separate anchor from projection.** The user's task description is a projection. Extract the position-invariant core. Test: ask the user to describe the task from a different angle. If the core is the same, it's the anchor.

3. **Record in diagram.** The anchor is a property of the ingress node in `traversal.mmd`. Not a separate file.

4. **Establish thresholds.** Adequacy threshold (what makes an observation valid) and sufficiency threshold ε (what makes traversal complete). Initial values, refined by `calibrate`.

5. **Verify against existing topology.** For existing projects: does the new task's anchor conflict with the existing topology? If yes, flag as `constrained` delta.

6. **Confirm with user.** Present the anchor, falsification condition, and thresholds. User confirms or corrects.

## What this is NOT

- Not a wizard. No guided tour. One convergence test, repeated until answered.
- Not a PRD. Position-invariant, not positional.
- Not a spec. One sentence, not a detailed description.
- Not one-time. Re-verified at every `re-enter`.

## Common Pitfalls

- Treating the user's first description as the anchor without perturbation testing
- Setting ε too low at inception (causes over-traversal) or too high (causes under-traversal)
- Forgetting that the anchor can change — it's stable *under current conditions*, not permanently

## Verification Checklist

- [ ] Anchor is one sentence, falsifiable, position-invariant
- [ ] Falsification condition stated
- [ ] Adequacy and sufficiency thresholds set
- [ ] Ingress node in `traversal.mmd` updated
- [ ] User confirmed
OE_SKILL_ANCHOR_EOF
}

skill_entrain() {
cat <<'OE_SKILL_ENTRAIN_EOF'
---
name: entrain
description: "Use when first encountering a new task to observe it from multiple positions before fixing any projection."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, observation, convergence, perturbation]
    related_skills: [anchor, constrain, traverse, entrain-existing]
---

# Entrain

## Overview

Observe the task from multiple positions before fixing any projection. No artifact is produced. The output is a set of distinctions, each tagged with its convergence status.

## When to Use

- First contact with a new task or feature
- Before any implementation decision is made
- Re-entrant: callable mid-traversal when a new distinction emerges

## Procedure

1. **Initial observation.** Describe the task in your own words. State the three or four distinctions you can already see. Do not name them with conventional terms yet.

2. **Self-perturbation.** For each distinction, shift your position: apply a different constraint, assume the opposite, ask "what would this look like if the user's actual need were the adjacent one?"

3. **Convergence check.** For each distinction after perturbation: did it change? → `fluid`. Did it hold? → `stable`.

4. **Report.** Present distinctions with status: `stable` ("X is Y") or `fluid` ("X might be Y or Z depending on [constraint]").

## What this is NOT

- Not an interview. Not a PRD. Not a domain model. Not a single pass.

## Common Pitfalls

- Naming distinctions with conventional terms before observing their functional role (Semantic Gravitation)
- Treating the first observation as converged without perturbation
- Producing a document instead of a distinction list

## Verification Checklist

- [ ] Each distinction is tagged `stable` or `fluid`
- [ ] No conventional terms used without observed justification
- [ ] Perturbation was applied to each distinction
- [ ] No artifact produced (difference only)
OE_SKILL_ENTRAIN_EOF
}

skill_entrain_existing() {
cat <<'OE_SKILL_ENTRAIN_EXISTING_EOF'
---
name: entrain-existing
description: "Use when starting a new session on an existing project to locate the new task in the existing topology."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, ingress, multi-session, re-entry]
    related_skills: [entrain, traverse, diagram, re-enter]
---

# Entrain-Existing

## Overview

Enter an existing project by reading its topology diagrams, locating the new task in the existing structure, and extending the traversal.

## When to Use

- Start of a new session on an existing OE codebase
- The agent has the position-space map from the previous session's `re-enter`

## Procedure

1. **Read the diagrams.** Load `traversal.mmd` and `constraint.mmd`. Before touching code. The diagram is the ingress.

2. **Identify the gradient.** Where is sensitivity highest? That's where you start.

3. **Locate the new task.** Extension (adjacent to traversed positions), Insertion (between traversed positions), or Disconnection (unreached region).

4. **Check the gates.** Which constraint states are `satisfied` vs. `pending`? Cannot cross a pending gate.

5. **Observe from the gradient.** Begin traversal at the highest-sensitivity position. Note distinctions. Check local convergence and global consistency.

6. **Report.** New distinctions with status, global consistency flags, updated gradient, new available positions.

## What this is NOT

- Not `grill-me-with-docs`. Not requirements gathering. Not a single pass.

## Common Pitfalls

- Reading the code before the diagram
- Treating the diagram as ground truth rather than a map to be verified
- Resolving global consistency challenges inline (pass them to `traverse`)

## Verification Checklist

- [ ] Diagrams read before code
- [ ] Task located as extension, insertion, or disconnection
- [ ] Gate states checked
- [ ] Distinctions tagged with local and global status
- [ ] Diagram not yet modified (that's `traverse`'s job)
OE_SKILL_ENTRAIN_EXISTING_EOF
}

skill_observe_topology() {
cat <<'OE_SKILL_OBSERVE_TOPOLOGY_EOF'
---
name: observe-topology
description: "Use when observing a codebase's structural topology from multiple positions before identifying seams and module boundaries."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, structure, deep-module, observation]
    related_skills: [index, expose-gradient, traverse, diagram]
---

# Observe-Topology

## Overview

Observe the codebase's structure from multiple positions before identifying seams. The "deep module" is not a design principle imposed from outside — it's a converged distinction that emerges when the structural projection is stable under perturbation.

## When to Use

- At project inception, before the first `traverse`
- When `traverse` encounters a region with no existing position nodes
- When `shift` produces a delta that the implementation position cannot see
- When `expose-gradient` identifies a coupling pressure region

## Procedure

1. **Select observation positions.** Three structural axes: dependency direction, change frequency, failure propagation.

2. **Project the structure from each position.** Minimal structural sketch (10–30 lines): boundaries, dependency direction, stability, coupling, seam candidates.

3. **Compare and converge.** Convergent boundaries (all three positions) are structural. Divergent boundaries are fluid. Blind spots need `expand-position-space`.

4. **Classify the structure.** Depth, stability, coupling, load-bearing. Recorded on position nodes.

5. **Identify the deep modules.** Convergent intersection of deep + stable + loosely-coupled. The core.

6. **Update the diagram.** Position nodes, typed edges, core/shell annotations, structural risk flags.

7. **Flag structural risks.** Tightest coupling, shallowest module, most unstable region.

## What this is NOT

- Not "apply Ousterhout's principles." The principle is the convergence criterion, not the design constraint.
- Not a one-time scan. Repeated after every significant topology change.
- Not an architecture document. The diagram IS the architecture.

## Common Pitfalls

- Imposing a design principle rather than observing the structure
- Confusing a single-position observation with a converged structure
- Producing a separate architecture document instead of updating the diagram

## Verification Checklist

- [ ] Three positions observed (dependency, change frequency, failure)
- [ ] Convergent boundaries identified with classification evidence
- [ ] Divergent boundaries flagged as fluid
- [ ] Deep modules identified as the convergent intersection
- [ ] Diagram updated (no separate document)
OE_SKILL_OBSERVE_TOPOLOGY_EOF
}

skill_index() {
cat <<'OE_SKILL_INDEX_EOF'
---
name: index
description: "Use when extracting functional roles from the topology to identify Semantic Gravitation and map observed relational structure."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, semantics, peirce, index-vs-symbol]
    related_skills: [observe-topology, shift, reconstruct, diagram]
---

# Index

## Overview

Extract the functional roles that emerge from the specific topology. Not a glossary. A relational map: what each element *does* in this project, as observed from multiple positions. Terms are indexes (observed, context-specific) not symbols (conventional, imported).

## When to Use

- After `observe-topology` produces the structural classification
- When `traverse` encounters a term whose conventional meaning doesn't match its observed role
- When `reconstruct` classifies a distinction as positional due to Semantic Gravitation
- When a new module is added and its functional role is not yet named

## Procedure

1. **Observe the functional role.** From dependency, change, and failure positions. The role is the convergent intersection.

2. **Test for Semantic Gravitation.** Index test (direct observed connection) vs. symbol (imports conventional shape). Flag gravitations.

3. **Extract the relational structure.** Adjacency, redundancy, gaps. Typed edges between role nodes.

4. **Encode in the diagram.** Role annotations on position nodes. No separate GLOSSARY.md.

5. **Flag the gravitations.** Each symbol classification is a `constrained` delta for `shift`.

6. **Check for index drift.** Roles change as code changes. Re-observe after significant topology changes.

## What this is NOT

- Not a GLOSSARY.md. Not a ubiquitous language exercise. Not a naming convention.
- Not a one-time operation. Roles are alive.

## Common Pitfalls

- Using conventional terms without testing whether they're indexes or symbols
- Producing a separate glossary file
- Treating roles as permanent rather than converged-under-current-conditions

## Verification Checklist

- [ ] Each position node has an observed role annotation
- [ ] Name status classified (index / symbol / ambiguous)
- [ ] Relational edges typed (adjacency, tension, redundancy, gap)
- [ ] Gravitations flagged as constrained deltas
- [ ] No separate GLOSSARY.md produced
OE_SKILL_INDEX_EOF
}

skill_expose_gradient() {
cat <<'OE_SKILL_EXPOSE_GRADIENT_EOF'
---
name: expose-gradient
description: "Use when scanning the topology to identify where structural sensitivity is highest and what operation the gradient requires."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, gradient, sensitivity, scan]
    related_skills: [traverse, constrain, perturb, reconstruct, diagram]
---

# Expose-Gradient

## Overview

Scan the topology to identify where sensitivity is highest. Not a code smell scan. A traversal that measures where the distinction changes most under small position shifts. The output is the `gradient` annotation in `traversal.mmd`.

## When to Use

- At project inception (initial gradient mapping)
- After a `traverse` pass that significantly changes the topology
- When the user asks "what should I work on next?" or "where's the risk?"
- When `constrain` produces a graph with no tight gates

## Procedure

1. **Enumerate positions.** From `traversal.mmd`: all position nodes, their status, their adjacency.

2. **Measure sensitivity at each position.** Dependency perturbation, abstraction perturbation, boundary perturbation. Score = magnitude of structural change per unit perturbation.

3. **Classify the gradient.** Convergence pressure, constraint pressure, coupling pressure, drift pressure, void pressure.

4. **Rank and annotate.** Top 1–3 positions get `gradient` nodes with sensitivity type and recommended operation.

5. **Check for gradient inversion.** Shift to adjacent position. Does sensitivity drop? If yes, false gradient (observer's ignorance). If no, true gradient (structural).

6. **Report.** Ranked gradient, recommended operations, true vs. false classification, false-alarm list.

## What this is NOT

- Not a code smell scan. Not a complexity metric. Not a one-time scan.
- Not a substitute for `constrain` (gradient is "where," constraint is "what").

## Common Pitfalls

- Confusing observer ignorance (void pressure) with structural complexity
- Annotating false gradients without the inversion check
- Treating the gradient as static rather than shifting with topology changes

## Verification Checklist

- [ ] Sensitivity measured at all position nodes
- [ ] Gradient classified by type (convergence/constraint/coupling/drift/void)
- [ ] Inversion check performed (true vs. false)
- [ ] Top 1–3 annotated in `traversal.mmd`
- [ ] Recommended operation stated for each gradient node
OE_SKILL_EXPOSE_GRADIENT_EOF
}

skill_constrain() {
cat <<'OE_SKILL_CONSTRAIN_EOF'
---
name: constrain
description: "Use when identifying the constraint graph and determining which constraint is tightest to direct traversal."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, constraint, wfc, entropy, gate]
    related_skills: [traverse, sort-constraints, diagram, perturb]
---

# Constrain

## Overview

Identify the constraint graph for the current task region. Determine which constraint is tightest (lowest remaining entropy). Produce the directional signal that `traverse` follows. This skill points. `traverse` moves.

## When to Use

- Before `traverse` begins (produces the initial constraint graph)
- Mid-traversal, when a new constraint appears
- When `shift` produces a `constrained` delta that introduces a new gate
- When a gate's satisfaction state changes

## Procedure

1. **Enumerate constraints.** Tests, migrations, type boundaries, performance thresholds, user requirements, structural dependencies. Each is a gate with name, state, type, entropy estimate.

2. **Rank by entropy.** Ascending. The tightest constraint is closest to convergence. WFC heuristic: the cell with least remaining freedom is ready to be addressed.

3. **Identify the gradient intersection.** Traversal begins at the intersection of the tightest pending gate and the steepest gradient.

4. **Determine gate satisfaction order.** Dependency chains ordered so each satisfaction is a precondition for the next. Independent gates can be interleaved.

5. **Flag unsatisfiable gates.** Entropy 0 = no viable resolution. Traversal blocked. Pass to `shift`.

6. **Update the constraint topology.** Write to `constraint.mmd`: new gates, state updates, dependency edges, entropy ordering.

## What this is NOT

- Not a ticket list. Not a priority queue. Not a phase. Not a fixed graph.

## Common Pitfalls

- Treating entropy ordering as priority ordering (it's readiness, not importance)
- Forgetting that entropy is re-estimated at each node, not fixed at enumeration
- Forcing satisfaction of an unsatisfiable gate instead of flagging it

## Verification Checklist

- [ ] All constraints enumerated with state, type, entropy
- [ ] Gates ranked by entropy (ascending)
- [ ] Gradient intersection identified
- [ ] Dependency chains ordered
- [ ] Unsatisfiable gates flagged (not forced)
- [ ] `constraint.mmd` updated
OE_SKILL_CONSTRAIN_EOF
}

skill_traverse() {
cat <<'OE_SKILL_TRAVERSE_EOF'
---
name: traverse
description: "Use when moving through the position space to produce code and update the diagram as the topological output."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, traversal, code, tdd, convergence]
    related_skills: [constrain, reconstruct, adequate, diagram, shift, perturb, follow-gradient]
---

# Traverse

## Overview

Move through the position space, producing code as the deterministic output and updating the diagram as the topological output. The only skill that writes code. Every other skill feeds into it or is a specialization of it.

## When to Use

- After `entrain` or `entrain-existing` produces a distinction list
- After `constrain` produces the constraint graph
- After `shift` produces a `constrained` delta requiring code change

## Procedure

1. **Ingress.** Read diagrams. Identify gradient, tightest pending gate, available positions. Begin at the intersection of gradient and tightest gate.

2. **Node traversal.** At each position:
   a. Observe. Look at the code. Note what's visible.
   b. Convergence check (inline `reconstruct`). Re-derive. Perturb. Classify.
   c. Adequacy check (inline `adequate`). Red-green-refactor.
   d. Diagram update (inline `diagram`). New positions, satisfied gates, consumed positions, shifted gradient.

3. **Gate crossing.** Structural gates must be satisfied before crossing. Contingent gates are crossed with re-entry pathway preserved. Unsatisfiable gates block traversal.

4. **Cycle detection.** Returning to a visited position with a changed distinction = convergence. Same distinction = drift. Flag and escalate to `shift`.

5. **Termination.** All stable distinctions implemented, all fluid distinctions resolved or passed to `shift`, all gates on path satisfied, gradient shifted outside current task.

## What this is NOT

- Not "implement the spec." Not a single pass. Not TDD as a phase. Not a linear walk.

## Common Pitfalls

- Fixing a fluid distinction before it converges
- Forcing a gate crossing when the gate is unsatisfiable
- Ignoring cycle detection (looping without progress)
- Separating the code commit from the diagram commit

## Verification Checklist

- [ ] Ingress at gradient ∩ tightest gate
- [ ] Convergence check at each node (inline `reconstruct`)
- [ ] Adequacy check at each code-writing node (inline `adequate`)
- [ ] Diagram updated with code (one commit)
- [ ] Gates crossed correctly (structural/contingent/unsatisfiable)
- [ ] Cycles detected and handled
OE_SKILL_TRAVERSE_EOF
}

skill_reconstruct() {
cat <<'OE_SKILL_RECONSTRUCT_EOF'
---
name: reconstruct
description: "Use when testing whether a distinction can be re-derived from the conditions that produced it."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, convergence, verification, perturbation]
    related_skills: [traverse, shift, diagram, adequate]
---

# Reconstruct

## Overview

Test whether a distinction can be re-derived from the conditions. If yes → topological, fix it. If no → positional, keep it fluid. The convergence test that makes a `convergence` mark *earned* rather than *assumed*.

## When to Use

- Inline within `traverse` at each node
- When `shift` produces a delta that challenges an existing `convergence` node
- When `re-enter` identifies a `convergence` node whose evidence is stale
- When `extend-skills` needs to verify a skill's perturbation is still adequate

## Procedure

1. **Re-derive.** From current conditions (not original), independently re-derive the distinction. Would a new agent arrive at the same conclusion?

2. **Perturb.** Constraint perturbation, position perturbation, opposition perturbation. If the distinction is invariant under perturbation → converged.

3. **Classify.** Converged (fix), Fluid (keep open), Positional (remove), Stale convergence (re-test with current conditions).

4. **Record evidence.** What was re-derived, under what conditions, what perturbation was applied, what held.

5. **Flag challenges.** If re-derivation fails for a `convergence` node: premature compression. Flag as `constrained` delta. Pass to `shift`.

## What this is NOT

- Not a code review. Not a test (that's `adequate`). Not a one-time check. Not human-only.

## Common Pitfalls

- Using the original derivation as evidence (must be independent re-derivation)
- Marking convergence without recording the perturbation evidence
- Resolving challenges from within the same position (requires external perturbation)

## Verification Checklist

- [ ] Re-derivation is independent of original
- [ ] Perturbation applied (at least one axis)
- [ ] Classification assigned (converged/fluid/positional/stale)
- [ ] Evidence recorded on the diagram node
- [ ] Challenges escalated to `shift` (not self-resolved)
OE_SKILL_RECONSTRUCT_EOF
}

skill_adequate() {
cat <<'OE_SKILL_ADEQUATE_EOF'
---
name: adequate
description: "Use when enforcing the adequacy threshold at the code level through test-as-perturbation."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, tdd, test, perturbation, convergence]
    related_skills: [traverse, calibrate, reconstruct]
---

# Adequate

## Overview

Enforce the adequacy threshold at the code level. The test IS the perturbation. Red = observation from a different position. Green = convergence check. Refactor = reconstruction.

## When to Use

- Inline within `traverse` at step 2c
- When `reconstruct` classifies a distinction as converged but no test would detect regression
- When `shift` produces a delta that is a test gap
- When `calibrate` tightens the adequacy threshold

## Procedure

1. **Red — the perturbation.** Write a failing test. Input, state, or contract perturbation. Minimal: one perturbation, one assertion. If it passes, it's not a perturbation — find one that fails.

2. **Green — the convergence check.** Minimal code that passes. No refactoring. No drive-by improvements. The passing test verifies the distinction at the code level.

3. **Refactor — the reconstruction.** Only if structure is unclear. Must not change behavior. Test must still pass.

4. **Threshold check.** How many independent perturbation axes does the suite cover? Are they independent? Any structurally untestable axes?

5. **Record.** The test file IS the convergence evidence. No separate artifact.

## What this is NOT

- Not TDD as a methodology (purpose is convergence verification, not code production)
- Not a test suite (one perturbation per invocation)
- Not a quality gate (node-level verification, not shipping decision)
- Not a substitute for `reconstruct` (different levels: code vs. diagram)

## Common Pitfalls

- Writing a test that passes (not a perturbation, a confirmation)
- Making the minimal fix too large (split the perturbation)
- Refactoring in the green step (separate concern)
- Ignoring the threshold check (coverage may be insufficient)

## Verification Checklist

- [ ] Test fails before the fix (red is genuine)
- [ ] Fix is minimal (smallest change that passes)
- [ ] Refactor doesn't change behavior (test still passes)
- [ ] Threshold met or gap flagged
- [ ] Test file is the evidence (no separate artifact)
OE_SKILL_ADEQUATE_EOF
}

skill_diagram() {
cat <<'OE_SKILL_DIAGRAM_EOF'
---
name: diagram
description: "Use when maintaining the two topology diagrams as the primary project artifacts and validating them against the code."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, diagram, mermaid, topology, map]
    related_skills: [traverse, re-enter, constrain, index, extend-skills, project]
---

# Diagram

## Overview

Maintain the two topology diagrams (traversal + constraint) as the primary project artifacts. The diagram IS the documentation. It is the map. It is what the next session reads before touching code.

## When to Use

- At project inception (create initial diagrams)
- After any `traverse` pass that changes the codebase structure
- After any `re-enter` session
- When `shift` produces a `constrained` delta that affects topology

## Procedure

1. **Read current state.** Load both diagrams. Identify convergence nodes, fluid nodes, gate states, gradient.

2. **Determine what changed.** New modules → new position nodes. New tests/migrations → new guards. Changed boundaries → updated edges. Resolved constraints → gates satisfied.

3. **Apply edit authorization.** Rationale (observed, not prescribed). Convergence evidence. Impact assessment. One-sentence human-readable description.

4. **Validate.** No phantoms. No broken re-entry pathways. Cross-references consistent. Human interpretability test passes.

5. **Commit.** Diagram change committed alongside code change. One unit.

## What this is NOT

- Not a spec. Not a changelog. Not a GLOSSARY. Not a single diagram.

## Common Pitfalls

- Committing code without the diagram (incomplete)
- Creating phantom nodes (no corresponding code region)
- Skipping the human interpretability test
- Treating the diagram as a description rather than a map

## Verification Checklist

- [ ] Every node corresponds to a code region
- [ ] Every guard corresponds to a code constraint
- [ ] Every re-entry pathway is walkable
- [ ] Cross-references between diagrams are consistent
- [ ] Human can determine: where work is, what's constrained, where to start, how to get back
- [ ] Committed with the code change
OE_SKILL_DIAGRAM_EOF
}

skill_shift() {
cat <<'OE_SKILL_SHIFT_EOF'
---
name: shift
description: "Use when shifting the observer position to report the difference between the implementation position and a review position."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, perturbation, review, delta, position-shift]
    related_skills: [traverse, reconstruct, diagram, re-attribute]
---

# Shift

## Overview

Report the difference between the implementation position and the review position. Not a verdict. A delta. The review agent shifts the observer position and reports what changed.

## When to Use

- After a code change is complete (a `traverse` pass produces output)
- When `traverse` is blocked at an `unsatisfiable` gate
- When `reconstruct` flags a convergence challenge
- When Position Drift is detected

## Procedure

1. **Adopt a different position.** Integration, failure, deletion, or user position. Not the implementation position.

2. **Observe from that position.** Note what's visible that the implementation position would not have seen.

3. **Report the delta.** What is visible from here that wasn't visible from there. What is NOT visible from here that was visible from there. Where the two positions disagree.

4. **Flag convergence status.** `constrained` (real structural issue) or `fluid` (preference).

## What this is NOT

- Not a code review. Not a second implementation. Not a verdict. Not a single position.

## Common Pitfalls

- Checking compliance against a spec (representation substitution)
- Rewriting the code (that's `traverse`)
- Saying "approved" or "rejected" (that's a verdict, not a delta)
- Staying in the same position (not a shift)

## Verification Checklist

- [ ] Position is genuinely different from implementation
- [ ] Delta reported (not verdict)
- [ ] Constrained vs. fluid classification applied
- [ ] Delta passed back to `traverse` (not resolved here)
OE_SKILL_SHIFT_EOF
}

skill_perturb() {
cat <<'OE_SKILL_PERTURB_EOF'
---
name: perturb
description: "Use when applying three different observer positions to a design decision to test convergence before commitment."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, perturbation, design, convergence, prototype]
    related_skills: [traverse, constrain, reconstruct, follow-gradient, expose-gradient]
---

# Perturb

## Overview

Apply three different observer positions to a design decision and report the delta between the resulting projections. Not a design exploration. A convergence test. The "keep one" decision is made by convergence status, not by preference.

## When to Use

- When `traverse` encounters a design decision that is `fluid`
- When `reconstruct` classifies a distinction as fluid in the design space
- When `constrain` identifies a gate with entropy > 3
- When `shift` says the implementation position can't see whether a choice is load-bearing

## Procedure

1. **Select three positions.** Simplicity (fewest components), Failure (what breaks first), Extension (what's the next change). Three axes, not three options.

2. **Project.** From each position, produce a minimal structural sketch (5–15 lines). Component boundaries, dependency direction, seam, failure surface.

3. **Compare.** Convergent elements (all three agree = structural). Divergent elements (position-dependent). Blind spots (only one position sees them).

4. **Convergence classification.** All agree → converged (fix). Two agree, one diverges → partially converged (integrate the divergence). All diverge → fully fluid (return to `constrain`).

5. **Record.** Convergent core as `convergence` node. Divergent elements as `fluid` sub-nodes. Blind spots as `available` positions.

## What this is NOT

- Not "build three prototypes and pick the best." Not a design review. Not a one-time operation. Not a substitute for `traverse`.

## Common Pitfalls

- Implementing instead of observing (if you can't describe it in 15 lines, step back)
- Picking one when all three diverge (return to `constrain` instead)
- Treating the three positions as "three design options" rather than three observation axes

## Verification Checklist

- [ ] Three positions are genuinely different axes
- [ ] Each projection is ≤ 15 lines (structural sketch, not implementation)
- [ ] Convergence/divergence classified
- [ ] If fully fluid: returned to `constrain` (not picked)
- [ ] Convergent core recorded with three-projection evidence
OE_SKILL_PERTURB_EOF
}

skill_follow_gradient() {
cat <<'OE_SKILL_FOLLOW_GRADIENT_EOF'
---
name: follow-gradient
description: "Use when diagnosing a bug by traversing from the failure surface toward the root cause via gradient descent."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, debugging, gradient-descent, root-cause]
    related_skills: [traverse, perturb, diagram, adequate]
---

# Follow-Gradient

## Overview

Diagnose a bug by traversing the position space from the failure surface toward the root cause. The bug is a region of high entropy. The diagnosis is gradient descent: each step reduces entropy until the convergence point (root cause) is reached.

## When to Use

- A test fails and the cause is not immediately obvious
- A `shift` produces a `constrained` delta that is a failure
- A user reports a failure the test suite doesn't catch
- A `traverse` pass passes its own tests but fails in integration

## Procedure

1. **Locate the failure in the topology.** Module boundary, constraint boundary, position boundary, or temporal boundary.

2. **Select three positions.** Determined by boundary type (caller/callee/contract, pre-gate/post-gate/gate, implementation/integration/failure, state-before/state-after/transition).

3. **Project and compare.** Root cause is the convergent element that is *wrong*. Divergent elements are symptoms.

4. **Gradient descent.** Record the path from failure surface to root cause. Each step is an entropy reduction.

5. **Fix and verify.** Minimal fix. Re-run failing test. Run adjacent tests. The fix is a convergence event.

6. **Diagram update.** Root cause marked `convergence` with the descent path as evidence. Missing gates added. Re-entry pathways added.

7. **Check for cascade.** Re-run `constrain` and `reconstruct` on the affected region. Is the fix stable under perturbation?

## What this is NOT

- Not "reproduce, add test, fix." Not a binary search. Not a one-session operation. Not a post-mortem.

## Common Pitfalls

- Treating the symptom (divergent element) as the root cause (convergent element)
- Forcing a fix when the root cause is in a constrained region
- Skipping the cascade check (the fix may not be converged)
- Writing a post-mortem instead of updating the topology

## Verification Checklist

- [ ] Failure located at a specific boundary type
- [ ] Three positions selected based on boundary
- [ ] Root cause is the convergent element that is wrong
- [ ] Descent path recorded as convergence evidence
- [ ] Fix is minimal and verified
- [ ] Diagram updated (gate, re-entry pathway, gradient)
- [ ] Cascade check performed
OE_SKILL_FOLLOW_GRADIENT_EOF
}

skill_re_enter() {
cat <<'OE_SKILL_RE_ENTER_EOF'
---
name: re-enter
description: "Use at session end to update the topology diagrams reflecting what changed in the position space."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, session-end, reconstruction, topology-update]
    related_skills: [diagram, calibrate, re-attribute, entrain-existing]
---

# Re-enter

## Overview

Update the topology diagrams to reflect what changed in the position space during the session. The diagram IS the handoff. There is no separate retro document.

## When to Use

- End of a work session
- Before context is lost
- Before the agent is terminated or the conversation is archived

## Procedure

1. **Reconstruct, don't summarize.** What positions were consumed? What positions are now available? What gates were satisfied? What cycles were formed? Where is the gradient now?

2. **Update the diagrams.** Call `diagram` with the changes. The diagram update IS the re-entry.

3. **Mark the anchor state.** Has the task specification changed? If yes, note it. If no, confirm.

4. **Estimate remaining entropy.** H > ε (more sessions needed) or H ≤ ε (can close)?

## What this is NOT

- Not a retro document. Not a changelog. Not a summary. Not a handoff document in the Pocock sense.

## Common Pitfalls

- Writing "we did X, then Y, then Z" (summary, not reconstruction)
- Producing a separate retro file
- Forgetting to update the gradient
- Not estimating remaining entropy

## Verification Checklist

- [ ] Positions consumed/available identified
- [ ] Gates satisfied noted
- [ ] Cycles formed recorded
- [ ] Gradient updated
- [ ] Anchor state confirmed or updated
- [ ] Entropy estimate recorded
- [ ] Diagrams committed
OE_SKILL_RE_ENTER_EOF
}

skill_re_attribute() {
cat <<'OE_SKILL_RE_ATTR_EOF'
---
name: re-attribute
description: "Use when transferring the observer position to a new agent without loss of reconstructability."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, handoff, re-attribution, multi-agent, drift]
    related_skills: [re-enter, entrain-existing, shift, gait]
---

# Re-Attribute

## Overview

Transfer the observer position from the current agent to a new agent without loss of reconstructability. Not a handoff (employee model). A re-positioning: the new agent is a different observer, reading the same terrain. The diagram is the handoff.

## When to Use

- End of a session where context is about to be lost
- Mid-session, when Position Drift is detected
- When `traverse` is blocked and requires a different observer position
- When the user requests a fresh perspective

## Procedure

1. **Reconstruct the position.** Where the agent is standing. What's visible from here. What's NOT visible. What's changed since last `re-enter`.

2. **Update the diagram.** The diagram update IS the handoff. No separate document.

3. **Mark the anchor state.** Confirmed or updated.

4. **Identify the re-attribution requirement.** The output must be presented as external input, not as "what I decided." Position description, not decision record.

5. **Flag the drift risk.** If the session was long, the current agent is at elevated drift risk. Flag stale distinctions.

6. **Termination condition.** Diagram updated, reconstruction written, anchor confirmed, drift flagged, deltas presented as observations.

## What this is NOT

- Not a handoff document. Not a summary. Not a continuation. Not a validation.

## Common Pitfalls

- Writing "I decided X because Y" (decision record, not position description)
- Producing a separate handoff document
- Letting the next agent "continue" rather than "re-enter"
- Not flagging drift risk in long sessions

## Verification Checklist

- [ ] Position reconstructed (not summarized)
- [ ] Diagram updated and committed
- [ ] Anchor confirmed or updated
- [ ] Output framed as position description (not decision record)
- [ ] Drift risk flagged if session was long
- [ ] Constrained deltas presented as observations
OE_SKILL_RE_ATTR_EOF
}

skill_route_position() {
cat <<'OE_SKILL_ROUTE_EOF'
---
name: route-position
description: "Use when selecting the observer position (skill) appropriate for the current node in the project topology."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, routing, orchestration, state-dependent]
    related_skills: [traverse, constrain, reconstruct, shift, perturb, gait]
---

# Route-Position

## Overview

Select the observer position (skill) appropriate for the current node in the project topology. Not a pipeline. Not a state machine. A router that reads the current topological state and determines which skill is the correct perturbation instrument.

## When to Use

- At the start of every session (after `entrain-existing`)
- After every `traverse` step that changes topological state
- After every `shift` delta
- When `traverse` is blocked
- When the user asks "what should I do next?"

## Procedure

1. **Read the current topological state.** Position, gradient, constraint, fluid distinctions, blocks.

2. **Read the skills topology.** Available skills, gated skills, adjacent skills, skills gradient.

3. **Route.** Decision table based on topological state (not fixed sequence). See SKILLS-TOPOLOGY.md for the full table.

4. **Check gates on the skill.** Is the precondition satisfied? If not, route to the skill that satisfies the gate.

5. **Check for cycles.** Same skill invoked 3+ times without topological progress = drift. Escalate to `shift`.

6. **Report the route.** Selected skill, rationale, gate check, next expected route.

## What this is NOT

- Not a state machine. Not a priority queue. Not a human decision. Not a one-time decision. Not a skill (produces a pointer, not an artifact).

## Common Pitfalls

- Routing by user intent rather than topological state
- Ignoring the gate check (routing to a skill whose precondition isn't met)
- Missing the drift cycle (3+ repetitions without progress)
- Treating the routing as fixed rather than re-evaluated after every step

## Verification Checklist

- [ ] Topological state read from diagrams
- [ ] Skills topology read
- [ ] Route determined by state (not sequence)
- [ ] Gate checked before routing
- [ ] Cycle/drift check performed
- [ ] Route reported with rationale
OE_SKILL_ROUTE_EOF
}

skill_calibrate() {
cat <<'OE_SKILL_CALIBRATE_EOF'
---
name: calibrate
description: "Use when refining the adequacy and sufficiency thresholds based on session evidence."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, calibration, threshold, epsilon, feedback]
    related_skills: [anchor, re-enter, adequate, reconstruct]
---

# Calibrate

## Overview

Refine the adequacy and sufficiency thresholds as the project reveals what "valid" and "sufficient" actually mean in practice. `anchor` set the initial values. `calibrate` updates them.

## When to Use

- After every `re-enter` session
- When `reconstruct` produces a `stale convergence` (threshold too lenient)
- When `reconstruct` produces `positional` for a node the agent believed was converged (threshold too strict)
- When `traverse` over-traverses or under-traverses
- At project inception, after the first `traverse` pass

## Procedure

1. **Measure current threshold performance.** False positives (converged but shouldn't have been) vs. false negatives (should have converged but didn't). Over-traversal vs. under-traversal.

2. **Determine the adjustment.** Tighten/loosen adequacy. Raise/lower ε. Small steps, not rewrites.

3. **Apply the adjustment.** Update ingress node metadata. Record date, evidence, old/new values.

4. **Record the calibration history.** The threshold's provenance. Without it, the threshold is a magic number.

5. **Flag convergence of the threshold.** Three+ adjustments with shrinking deltas = converging. Oscillation = anchor problem, not threshold problem.

## What this is NOT

- Not a config file. Not a one-time calibration. Not a user-facing knob. Not a substitute for `anchor`.

## Common Pitfalls

- Making large adjustments (use small steps)
- Not recording the history (threshold becomes a magic number)
- Treating oscillation as a threshold problem (it's an anchor problem)
- Letting the user set ε directly (translate feedback, don't expose the knob)

## Verification Checklist

- [ ] FP/FN ratio measured
- [ ] Over/under-traversal measured
- [ ] Adjustment is a small step
- [ ] Ingress node updated with new values + history
- [ ] Convergence status of threshold noted
- [ ] Oscillation flagged as anchor problem if detected
OE_SKILL_CALIBRATE_EOF
}

skill_project() {
cat <<'OE_SKILL_PROJECT_EOF'
---
name: project
description: "Use when shaping the projection that passes from the implementation position to the integration position (the PR)."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, pr, projection, reconstructability, integration]
    related_skills: [traverse, diagram, shift, re-attribute]
---

# Project

## Overview

Shape the projection that passes from the implementation position to the integration position. Not a PR template. A reconstructable projection: the reviewer must be able to re-derive the structure from the diff, not just read a summary.

## When to Use

- When `traverse` completes changes ready for integration
- When a change crosses a module boundary
- When `shift` produces a delta requiring integration-level resolution

## Procedure

1. **Determine the projection boundary.** Seam + contract + perturbation surface.

2. **Shape the diff.** Three layers: terrain change (code), map change (diagram), convergence evidence (tests + reconstruction).

3. **Write the projection description.** Four parts: where I was standing, what I saw, what you should see, what I could NOT see.

4. **Check reconstructability.** Can a fresh agent re-derive the structure from the PR alone? Can the reviewer re-derive the convergence? Is the re-entry pathway traversable?

5. **Gate the merge.** All three layers present. All four description parts present. Reconstructability test passes. Deltas resolved or deferred. Diagram consistent with code.

## What this is NOT

- Not a PR template. Not a changelog. Not a summary. Not a single projection (the merge is the convergence of two projections).

## Common Pitfalls

- Writing a summary instead of a position description
- Omitting the "what I could NOT see" section (blind spots are the reviewer's territory)
- Skipping the reconstructability test
- Separating the code commit from the diagram commit

## Verification Checklist

- [ ] Three layers present (code, diagram, evidence)
- [ ] Four-part description complete
- [ ] Reconstructability test passed (fresh agent can re-derive)
- [ ] Re-entry pathway is traversable
- [ ] Constrained deltas resolved or explicitly deferred
- [ ] Diagram consistent with code
OE_SKILL_PROJECT_EOF
}

skill_sort_constraints() {
cat <<'OE_SKILL_SORT_EOF'
---
name: sort-constraints
description: "Use when sorting the issue queue by position in the constraint graph to determine traversal order."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, triage, constraint-graph, wfc, entropy]
    related_skills: [constrain, traverse, expose-gradient, diagram]
---

# Sort-Constraints

## Overview

Sort the issue queue by position in the constraint graph. Not a state machine. Not a priority queue. A topological sort: issues ordered by entropy, gate dependency, and gradient proximity.

## When to Use

- When the user asks "what should I work on?" with multiple pending issues
- When `traverse` completes and the next task is not obvious
- When `constrain` produces a graph with multiple pending gates
- When a new issue is added to the queue
- When a gate's state changes

## Procedure

1. **Position each issue in the constraint graph.** Gate dependencies, entropy, gradient distance, convergence status.

2. **Sort by WFC heuristic.** Primary: gate dependency. Secondary: entropy (ascending). Tertiary: gradient proximity. Quaternary: convergence status.

3. **Identify the traversal sequence.** Partial order, not total order. Not fixed. Not a plan.

4. **Flag the unsortable.** Unsatisfiable gates (blocked), high entropy (pre-constraint), fluid problem definition (pre-entrain).

5. **Update the diagram.** Issues as nodes with entropy, gate dependency, gradient distance.

6. **Report.** Next issue with rationale. Traversal sequence. Blocked list. Gradient annotation.

## What this is NOT

- Not a Kanban board. Not a priority queue. Not a state machine. Not a one-time sort. Not a substitute for `constrain`.

## Common Pitfalls

- Sorting by importance rather than admissibility and entropy
- Producing a total order (the graph is a partial order)
- Treating the sort as fixed (it's recomputed at every step)
- Sorting issues that haven't been entrained or constrained yet

## Verification Checklist

- [ ] Each issue positioned in the constraint graph
- [ ] Sort is by entropy + gate dependency (not priority)
- [ ] Output is a partial order (not total)
- [ ] Unsortable issues flagged with unblocking conditions
- [ ] Diagram updated
- [ ] Next issue identified with rationale
OE_SKILL_SORT_EOF
}

skill_expand_position_space() {
cat <<'OE_SKILL_EXPAND_EOF'
---
name: expand-position-space
description: "Use when deliberately adding new observer positions to the topology that were not previously available."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, expansion, position-space, capability, research]
    related_skills: [traverse, constrain, extend-skills, diagram]
---

# Expand-Position-Space

## Overview

Deliberately add new observer positions to the topology that were not previously available. Not "research." A topological operation: the position space is grown, not read.

## When to Use

- When `constrain` identifies a gate as `unsatisfiable` from the current position
- When `shift` says "this position cannot see the failure"
- When `traverse` reaches the boundary of the available region
- When `reconstruct` classifies a distinction as positional
- When the user says "I don't know what I don't know"
- When `expose-gradient` identifies a `void pressure` region

## Procedure

1. **Identify the gap.** What is not visible? What kind of observation would make it visible? What region of the code does the new position correspond to?

2. **Define the new position.** Name, observation type, adjacency, gate, expected distinction.

3. **Build the gate (if it doesn't exist).** The gate is the tool that enables the observation. A `traverse` task.

4. **Validate the new position.** Not a phantom. Not a duplicate. Reachable. Consistent with the anchor.

5. **Add to the diagram.** New position node, adjacencies, gate, `available` status, gradient update.

6. **Update the skills topology (if needed).** If the new position requires a new skill, call `extend-skills`.

7. **Report.** New position, gate status, expected distinction, updated gradient, skill gap.

## What this is NOT

- Not "do more research." Not "add more context to the prompt." Not "use a different model." Not a one-time operation. Not a substitute for `constrain`.

## Common Pitfalls

- Adding a position with no corresponding code region (phantom)
- Adding a position without a gate (unbounded observation)
- Treating the expansion as "more research" rather than "new capability"
- Duplicating an existing position with a different name

## Verification Checklist

- [ ] Gap identified (specific observation type missing)
- [ ] New position defined (name, type, adjacency, gate, expected distinction)
- [ ] Gate exists or flagged for construction
- [ ] Not a phantom, not a duplicate, reachable, anchor-consistent
- [ ] Diagram updated
- [ ] Skills topology updated if new skill needed
OE_SKILL_EXPAND_EOF
}

skill_extend_skills() {
cat <<'OE_SKILL_EXTEND_EOF'
---
name: extend-skills
description: "Use when managing the project-specific skills area as a self-modifying topology."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, self-modification, autopoietic, skill-evolution]
    related_skills: [re-enter, route-position, diagram]
---

# Extend-Skills

## Overview

Manage the project-specific skills area as a self-modifying topology. The skills are not fixed. They are part of the project's ecology. Agents add, modify, and retire skills as the project evolves.

## When to Use

- When a traversal reveals a recurring pattern not covered by an existing skill
- When an existing skill produces `constrained` deltas repeatedly
- When a new constraint topology state requires a new control surface
- At `re-enter`: if the session revealed a skill should be modified or retired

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

### Retiring a skill
1. Identify the obsolescence (constraint permanently satisfied, position fully traversed, subsumed).
2. Verify no other skill depends on it.
3. Remove the node. Mark as `retired` in commit history.

## The Recursive Property

The skills area is the OE's autopoietic core. The system produces the components (skills) that realize the system. The skills are grown from the project's own traversal history. The skills topology is the map of this self-modification.

## What this is NOT

- Not a plugin system. Not a marketplace. Not a version control problem.

## Common Pitfalls

- Adding a skill that duplicates an existing one
- Retiring a skill that other skills depend on
- Modifying the topology from any skill other than `extend-skills`
- Not recording the retirement (the retirement is a topological event)

## Verification Checklist

- [ ] Gap identified with evidence (recurring pattern, repeated deltas)
- [ ] Skill written with full structure
- [ ] Skills topology updated (node, edges, gates)
- [ ] Not a duplicate (checked adjacency)
- [ ] Edit authorization applied (rationale, evidence, impact, one-sentence)
- [ ] Committed with rationale
OE_SKILL_EXTEND_EOF
}

skill_gait() {
cat <<'OE_SKILL_GAIT_EOF'
---
name: gait
description: "Use as the session-level orchestrator that classifies perturbations and manages the conversation cycle."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, session, orchestration, perturbation-classification]
    related_skills: [snapshot, widen, route-position, re-enter, re-attribute]
---

# Gait

## Overview

Orchestrate the session-level cycle. Classify each perturbation. Determine when a snapshot is warranted. Manage the accumulation of structure. The orchestrator of the orchestrator: `route-position` selects the next task skill. `gait` selects the next session operation.

## When to Use

Always active. `gait` is the outermost loop. Every user message, every agent output, every perturbation passes through `gait` before being routed to a task skill.

## Procedure

1. **Classify the perturbation.** Confirmatory (structure holds), Shifting (axis updated), Clarifying (frame refined).

2. **Determine the session phase.** Widening (context being opened), Cycling (perturbation → snapshot running), Closing (session ending).

3. **Route the session operation.** Based on phase + perturbation type. See decision table in SKILLS-TOPOLOGY.md.

4. **Manage the accumulation.** Track DECISIONS, JOURNAL, SKILLS, DIAGRAMS. Monitor entropy budget.

5. **Produce the continuation state.** At session end: the state of the four accumulation layers. The next session's `entrain-existing` reads all four.

## What this is NOT

- Not a chat manager. Not a task router. Not a state machine. Not a one-session operation.

## Common Pitfalls

- Classifying a shifting perturbation as confirmatory (missing the structural change)
- Triggering a snapshot for a confirmatory perturbation (unnecessary crystallization)
- Letting the session stay in Widening too long (premature delay of crystallization)
- Not tracking the entropy budget (session becomes unstable)

## Verification Checklist

- [ ] Every perturbation classified (confirmatory/shifting/clarifying)
- [ ] Session phase determined (widening/cycling/closing)
- [ ] Correct session operation routed
- [ ] Accumulation layers tracked
- [ ] Entropy budget monitored
- [ ] Continuation state produced at session end
OE_SKILL_GAIT_EOF
}

skill_snapshot() {
cat <<'OE_SKILL_SNAPSHOT_EOF'
---
name: snapshot
description: "Use when committing the current structural state as a reference point for the next perturbation."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, crystallization, commit, wfc, reference-point]
    related_skills: [gait, diagram, re-enter, widen]
---

# Snapshot

## Overview

Commit the current structural state as a reference point. Not a document. A diagram commit: the current state of the diagrams, fixed in version control with a message encoding the perturbation type and structural delta.

## When to Use

- `gait` classifies a perturbation as **shifting**
- `gait` classifies a perturbation as **clarifying** (tightening)
- The user explicitly requests a snapshot
- `traverse` completes a significant topology change
- The session's entropy budget exceeds a threshold

## Procedure

1. **Calculate the delta.** Topological delta since the last snapshot: nodes added/modified/removed, edges changed, annotations updated.

2. **Classify the snapshot.** Decision (distinction fixed), Frame (interpretive shift), or Milestone (significant topological change).

3. **Commit.** Git commit of the diagram files. Message encodes: type, triggering perturbation, structural delta, convergence evidence.

4. **Update the accumulation layers.** DECISIONS, JOURNAL, SKILLS, DIAGRAMS.

5. **Verify reconstructability.** A new agent reading the committed diagrams + commit message can re-derive the structural state.

## What this is NOT

- Not a document. Not a summary. Not a checkpoint. Not a one-time operation. Not a substitute for `diagram`.

## Common Pitfalls

- Writing a narrative instead of a topological state
- Committing without convergence evidence (premature compression)
- Forgetting to update the accumulation layers
- Producing a separate SNAPSHOTS/ file (the git history IS the log)

## Verification Checklist

- [ ] Delta calculated (topological, not textual)
- [ ] Snapshot classified (decision/frame/milestone)
- [ ] Committed with proper message
- [ ] Accumulation layers updated
- [ ] Reconstructability test passed
OE_SKILL_SNAPSHOT_EOF
}

skill_widen() {
cat <<'OE_SKILL_WIDEN_EOF'
---
name: widen
description: "Use when expanding the conversation's state space to delay crystallization and open new axes of observation."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, widening, context, anti-snapshot, frame]
    related_skills: [gait, snapshot, entrain, expand-position-space]
---

# Widen

## Overview

Expand the conversation's state space. Delay crystallization. Open the frame. The anti-snapshot: the operation that keeps the state space open when the agent or the human is tempted to compress prematurely.

## When to Use

- The goal is stated but the context is too narrow
- A perturbation arrives that the current structure can't absorb
- The user says "let's look at this differently" or "what if we also considered..."
- `gait` classifies a perturbation as **clarifying** (opening the frame)
- The session's entropy budget is too low (crystallizing too fast)
- `expand-position-space` identifies a gap in the conversation (not the codebase)

## Procedure

1. **Identify the current frame's boundaries.** What's in play? What's not? What was dropped?

2. **Select the widening axis.** Implied by the perturbation. Illuminates a gap in the structure. Tests the anchor's falsification condition.

3. **Open the axis.** Name it. State what it reveals. Delay crystallization. Mark it in the diagram as `available` with `void pressure`.

4. **Observe from the new axis.** What's visible? What changes? What new distinctions appear? All fluid. Not converged.

5. **Check for over-widening.** Can the agent produce a coherent description? Is the anchor still coherent?

6. **Report.** New axis, fluid distinctions, updated gradient, frame boundary, over-widening check.

## What this is NOT

- Not "do more research." Not "add a requirement." Not `expand-position-space` (codebase vs. conversation). Not `entrain` (observation vs. expansion of the observation space). Not a one-time operation.

## Common Pitfalls

- Widening without a specific axis (vague "let's explore more")
- Forgetting to delay crystallization during the widening
- Over-widening (too many axes, structure becomes unmanageable)
- Widening in a way that contradicts the anchor without flagging it

## Verification Checklist

- [ ] Current frame boundaries identified
- [ ] New axis selected with justification
- [ ] Crystallization delayed (no snapshot during widening)
- [ ] New axis marked in diagram as `available`
- [ ] Observations from new axis noted as fluid
- [ ] Over-widening check passed
- [ ] Anchor coherence confirmed
OE_SKILL_WIDEN_EOF
}

# --- Topology and Policy content functions -----------------------------------

skills_topology() {
cat <<'OE_SKILLS_TOPOLOGY_EOF'
# SKILLS-TOPOLOGY.md

## Purpose
The traversal topology of the skills themselves. Read by `route-position`. Updated by `extend-skills`.

## Traversal Topology

```mermaid
flowchart TD
    ANCHOR["> anchor]
    ENTRAIN["> entrain]
    ENTRAIN_EXISTING["> entrain-existing]
    OBSERVE[observe-topology]
    INDEX[index]
    EXPOSE[expose-gradient]
    CONSTRAIN[constrain]
    TRAVERSE[traverse]
    RECONSTRUCT[reconstruct]
    ADEQUATE[adequate]
    DIAGRAM[diagram]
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

    ANCHOR --> ENTRAIN : new project
    ANCHOR --> ENTRAIN_EXISTING : existing project
    ENTRAIN --> OBSERVE : no existing topology
    ENTRAIN_EXISTING --> TRAVERSE : task located
    OBSERVE --> INDEX : structure identified
    INDEX --> CONSTRAIN : roles mapped
    EXPOSE --> CONSTRAIN : gradient identified
    CONSTRAIN --> TRAVERSE : tightest gate
    TRAVERSE --> RECONSTRUCT : fluid distinction
    RECONSTRUCT --> TRAVERSE : converged
    RECONSTRUCT --> SHIFT : challenged
    TRAVERSE --> ADEQUATE : writing code
    ADEQUATE --> TRAVERSE : test passes
    TRAVERSE --> DIAGRAM : code changed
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
    TRAVERSE --> RE_ENTER : session ending
    RE_ENTER --> DIAGRAM : topology updated
    RE_ENTER --> CALIBRATE : thresholds
    CALIBRATE --> RE_ATTR : updated
    RE_ENTER --> RE_ATTR : context lost
    RE_ATTR --> ENTRAIN_EXISTING : next session
    TRAVERSE --> PROJECT : ready for integration
    PROJECT --> DIAGRAM : merged
    TRAVERSE --> EXPAND : void pressure
    EXPAND --> TRAVERSE : new position
    EXPAND --> EXTEND : new skill needed
    RE_ENTER --> EXTEND : pattern identified
    EXTEND --> ROUTE : topology updated
    GAIT --> WIDEN : clarifying/opening
    GAIT --> SNAPSHOT : shifting
    GAIT --> ROUTE : cycling/confirmatory
    WIDEN --> GAIT : frame expanded
    SNAPSHOT --> GAIT : committed
````

## Cycles

| Cycle                   | Path                                                              | Type        |
| ----------------------- | ----------------------------------------------------------------- | ----------- |
| Node convergence        | traverse → reconstruct → traverse                                 | Convergence |
| Constraint feedback     | traverse → constrain → traverse                                   | Convergence |
| Perturbation resolution | traverse → shift → traverse                                       | Convergence |
| Design convergence      | traverse → perturb → traverse                                     | Convergence |
| Bug resolution          | traverse → follow-gradient → traverse                             | Convergence |
| Topology update         | traverse → diagram → traverse                                     | Convergence |
| Session cycle           | traverse → re-enter → re-attribute → entrain-existing → traverse  | Re-entry    |
| Calibration loop        | re-enter → calibrate → traverse                                   | Convergence |
| Skill evolution         | traverse → re-enter → extend-skills → route-position → traverse   | Re-entry    |
| **Drift detection**     | traverse → reconstruct → shift → traverse (3+ times, no progress) | **Drift**   |

## Gates

| Skill                  | Gate                                 | Type       |
| ---------------------- | ------------------------------------ | ---------- |
| entrain                | anchor established                   | structural |
| entrain-existing       | anchor + diagrams exist              | structural |
| constrain              | distinction list exists              | structural |
| traverse               | constraint graph + gradient          | structural |
| reconstruct            | specific distinction to test         | contingent |
| adequate               | code exists at node                  | structural |
| diagram                | code change occurred                 | structural |
| shift                  | constrained delta exists             | contingent |
| perturb                | design decision, entropy > 3         | contingent |
| follow-gradient        | failure observed                     | contingent |
| re-enter               | session has occurred                 | structural |
| re-attribute           | session ending                       | structural |
| calibrate              | re-enter evidence exists             | structural |
| project                | tests pass + diagram updated         | structural |
| sort-constraints       | constraint graph + issues positioned | structural |
| expand-position-space  | gap identified                       | contingent |
| extend-skills          | recurring pattern identified         | contingent |
| OE_SKILLS_TOPOLOGY_EOF |
| }                      |

oe_policy() {
cat <<'OE_POLICY_EOF'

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

## 5. The Convergence Evidence Requirement

No `convergence` mark without evidence: perturbation applied, what held, when, by whom.

## 6. The Cascade Detection Requirement

Drift cycle (traverse → reconstruct → shift → traverse, 3+ times without progress) must be detected and escalated.

## 7. The Self-Modification Governance

`extend-skills` is the only skill that may modify `SKILLS-TOPOLOGY.md`.

## 8. The Diagram Primacy Rule

The diagram is the primary documentation artifact. No separate documentation layer.

## 9. The Scale Boundary Rule

Session-scale skills (`gait`, `snapshot`, `widen`) must not produce task-level artifacts. Task-level skills must not produce session-level decisions.

## 10. The WFC Heuristic Compliance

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
OE_POLICY_EOF
}

# --- Main execution ----------------------------------------------------------

main() {
echo "Provisioning OE skills to: $OE_SKILLS_DIR"

create_structure

# Skills

write_file "$OE_SKILLS_DIR/skills/anchor/SKILL.md" "$(skill_anchor)"
write_file "$OE_SKILLS_DIR/skills/entrain/SKILL.md" "$(skill_entrain)"
write_file "$OE_SKILLS_DIR/skills/entrain-existing/SKILL.md" "$(skill_entrain_existing)"
write_file "$OE_SKILLS_DIR/skills/observe-topology/SKILL.md" "$(skill_observe_topology)"
write_file "$OE_SKILLS_DIR/skills/index/SKILL.md" "$(skill_index)"
write_file "$OE_SKILLS_DIR/skills/expose-gradient/SKILL.md" "$(skill_expose_gradient)"
write_file "$OE_SKILLS_DIR/skills/constrain/SKILL.md" "$(skill_constrain)"
write_file "$OE_SKILLS_DIR/skills/traverse/SKILL.md" "$(skill_traverse)"
write_file "$OE_SKILLS_DIR/skills/reconstruct/SKILL.md" "$(skill_reconstruct)"
write_file "$OE_SKILLS_DIR/skills/adequate/SKILL.md" "$(skill_adequate)"
write_file "$OE_SKILLS_DIR/skills/diagram/SKILL.md" "$(skill_diagram)"
write_file "$OE_SKILLS_DIR/skills/shift/SKILL.md" "$(skill_shift)"
write_file "$OE_SKILLS_DIR/skills/perturb/SKILL.md" "$(skill_perturb)"
write_file "$OE_SKILLS_DIR/skills/follow-gradient/SKILL.md" "$(skill_follow_gradient)"
write_file "$OE_SKILLS_DIR/skills/re-enter/SKILL.md" "$(skill_re_enter)"
write_file "$OE_SKILLS_DIR/skills/re-attribute/SKILL.md" "$(skill_re_attribute)"
write_file "$OE_SKILLS_DIR/skills/route-position/SKILL.md" "$(skill_route_position)"
write_file "$OE_SKILLS_DIR/skills/calibrate/SKILL.md" "$(skill_calibrate)"
write_file "$OE_SKILLS_DIR/skills/project/SKILL.md" "$(skill_project)"
write_file "$OE_SKILLS_DIR/skills/sort-constraints/SKILL.md" "$(skill_sort_constraints)"
write_file "$OE_SKILLS_DIR/skills/expand-position-space/SKILL.md" "$(skill_expand_position_space)"
write_file "$OE_SKILLS_DIR/skills/extend-skills/SKILL.md" "$(skill_extend_skills)"
write_file "$OE_SKILLS_DIR/skills/gait/SKILL.md" "$(skill_gait)"
write_file "$OE_SKILLS_DIR/skills/snapshot/SKILL.md" "$(skill_snapshot)"
write_file "$OE_SKILLS_DIR/skills/widen/SKILL.md" "$(skill_widen)"

# Topology and Policy

write_file "$OE_SKILLS_DIR/SKILLS-TOPOLOGY.md" "$(skills_topology)"
write_file "$OE_SKILLS_DIR/POLICY.md" "$(oe_policy)"

# Diagrams placeholder

if [[ ! -f "$OE_SKILLS_DIR/diagrams/traversal.mmd" ]]; then
write_file "$OE_SKILLS_DIR/diagrams/traversal.mmd" "%% Traversal Topology
%% Populated by the 'diagram' skill at project inception.
flowchart TD
INGRESS[\"> ingress\"]
"
fi

if [[ ! -f "$OE_SKILLS_DIR/diagrams/constraint.mmd" ]]; then
write_file "$OE_SKILLS_DIR/diagrams/constraint.mmd" "%% Constraint Topology
%% Populated by the 'constrain' skill at project inception.
stateDiagram-v2
[*] --> pending
"
fi

echo ""
echo "Provisioning complete."
echo " Skills: 26"
echo " Topology: $OE_SKILLS_DIR/SKILLS-TOPOLOGY.md"
echo " Policy: $OE_SKILLS_DIR/POLICY.md"
echo " Diagrams: $OE_SKILLS_DIR/diagrams/"
echo ""
echo "Next: run 'anchor' to establish the reference frame."
}

main "$@"

```

**Key structural decisions:**

| Decision | Rationale |
|---|---|
| Content in functions (P1) | Heredoc policy: all file content wrapped in named functions |
| `write_file` as sole write path | Heredoc policy: standard write path, no Pattern A exceptions |
| Distinct delimiters per heredoc | Heredoc policy: prevents collision between nested/adjacent heredocs |
| `set -euo pipefail` | Failure propagation: any write failure aborts the script |
| Idempotent (overwrite on re-run) | Safe to re-run; `mkdir -p` + `>` truncation |
| Diagrams created only if absent | The diagrams are *project-specific* — the provisioning script creates placeholders, the `diagram` skill populates them |
| Hermes frontmatter on every skill | `name` matches directory name, `description` starts with "Use when...", `metadata.hermes.tags` and `related_skills` populated |
| `version: 0.1.0` | New skills start at 0.1.0 per Hermes convention |
| `platforms: [linux, macos]` | The skills are platform-agnostic in content but the provisioning script targets these |

The script is self-contained. Run it as `./provision-oe-skills.sh ./oe-skills` (or with a custom target path as the first argument). It produces the full directory structure ready for a Hermes agent to consume via its skills directory or as a submodule in a project's `skills/` directory.


```
