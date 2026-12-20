# Corollary from anti-pattern

Can we now begin constructing a skills collection/tree that provides a corollary to the each of the pocock ai skills and their use cases. We have established them as an anti-pattern|inversion, do we have suficient structure to develop from our established premises?

---

Yes. The structure is sufficient. Here's the mapping, and the structural principles that make it a _corollary_ rather than a _revision_.

**The inversion principle:** Pocock's skills are _role procedures that produce artifacts_. The corollary skills are _perturbation instruments that test for convergence_. The unit of identity shifts from role to control surface. The unit of output shifts from artifact to _difference_ (what changed when the position shifted).



| Pocock Skill                    | Role Model Function                            | Corollary Skill             | Position Model Function                                                                                                                                                                                                                                              |
| ------------------------------- | ---------------------------------------------- | --------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `grill-me` / `grill-with-docs`  | PM interviews, produces PRD                    | **`entrain`**               | Agent observes the task from multiple positions _before_ fixing any projection. No artifact. Distinctions are only fixed when stable under perturbation.                                                                                                             |
| `domain-modeling`               | Builds GLOSSARY.md, ubiquitous language        | **`index`**                 | Extracts _functional roles_ that emerge from the specific topology. Not a glossary of conventional terms — a map of observed relational structure.                                                                                                                   |
| `to-spec`                       | Compresses conversation into spec              | **`reconstruct`**           | Tests whether the current understanding can be _re-derived_ from the conditions. If yes → topological, fix it. If no → keep traversing. No spec artifact.                                                                                                            |
| `to-tickets`                    | Splits spec into tracer-bullet tickets         | **`constrain`**             | Identifies the constraint graph. Works from the tightest constraint. A "ticket" is a node whose entropy is below ε — not an artifact, a _readiness state_.                                                                                                           |
| `prototype`                     | Three throwaway versions                       | **`perturb`**               | Three different observer positions, three different projections. The "keep one" is the convergence check. Explicitly a perturbation experiment, not a design exploration.                                                                                            |
| `implement` / `implement-spec`  | Builds from spec with TDD                      | **`traverse`**              | Moves through the task, checking at each node whether the projection is stable. TDD is not a phase — it's the _adequacy constraint_ operating at the code level.                                                                                                     |
| `tdd`                           | Red-green-refactor loop                        | **`adequate`**              | The test _is_ the perturbation. Red = observation from a different position. Green = convergence check. Refactor = reconstruction. Already a microcosm of the three concurrent operations.                                                                           |
| `code-review`                   | Two-axis review (standards + spec)             | **`shift`**                 | The review agent shifts the observer position and reports the _difference_, not a verdict. "Does this match the spec?" is representation substitution. "What does the terrain look like from here?" is perturbation.                                                 |
| `retro`                         | Retrospective on the session                   | **`re-enter`**              | Not a summary of what happened. A _reconstruction_: what changed in the topology, what cycles were formed, what positions are now available that weren't before. The re-entry pathways are preserved, not compressed.                                                |
| `wayfinder`                     | Maps multi-session work as decision tickets    | **`map-entropy`**           | Maps the _entropy of the remaining position space_. A "ticket" is a region where H > ε. Traversal continues until H ≤ ε. The sufficiency constraint made operational.                                                                                                |
| `diagnosing-bugs`               | Diagnosis loop for hard bugs                   | **`follow-gradient`**       | The bug is a region of high entropy. The diagnosis is traversal that reduces entropy until the convergence point (root cause) is reached. Gradient descent through the position space.                                                                               |
| `triage`                        | State machine for issues                       | **`sort-constraints`**      | Not a state machine (positional). Issues sorted by their position in the constraint graph. The "state" is the current entropy of the issue's position in the topology.                                                                                               |
| `handoff` / `claude-handoff`    | Hand conversation to fresh agent               | **`re-attribute`**          | Not a "handoff" (employee model). A _re-positioning_: the new agent is a different observer position. The projection that passes between positions must be _reconstructable_, not a summary.                                                                         |
| `ask-matt`                      | Meta-router                                    | **`route-position`**        | Not a router to a "skill" (role). A router that selects the _observer position_ (profile) appropriate for the current node in the topology.                                                                                                                          |
| `codebase-design`               | Deep modules, boundaries, dependency direction | **`observe-topology`**      | The agent observes the codebase's structure from multiple positions _before_ identifying seams. "Deep module" is not a design principle imposed from outside — it's a _converged distinction_ that emerges when the projection is stable.                            |
| `improve-codebase-architecture` | Scan for deepening opportunities               | **`expose-gradient`**       | Not a scan for "opportunities" (positional). A traversal that exposes the _gradient_ — where the topology is most sensitive to position, where the distinction changes most under perturbation. That's where the work is.                                            |
| `research`                      | Research before implementation                 | **`expand-position-space`** | Not "research" (a phase). A _deliberate expansion of the available position space_ — adding new observer positions that weren't available before, so the traversal can reach regions of the topology that were previously unreachable.                               |
| `pr`                            | Pull request shape                             | **`project`**               | The PR is the _projection_ that passes from the implementation position to the integration position. Its shape is determined by the _reconstructability requirement_: the reviewer must be able to re-derive the structure from the diff, not just read the summary. |
| `wizard`                        | Guided setup                                   | **`anchor`**                | Not a "wizard" (a guided tour through a fixed sequence). The _establishment of the external anchor_ — the fixed reference frame against which all observer positions are measured. The task specification, held constant.                                            |
| `setup-matt-pocock-skills`      | Configure tracker, labels, docs paths          | **`calibrate`**             | Not "setup" (configuring a pipeline). _Calibrating the adequacy and sufficiency thresholds_ for this specific codebase and task. Setting ε. Defining what "converged" means here.                                                                                    |





---
> Proposed Update
> Here's the updated table with the artifact classification column added and the three new skills inserted.

**The inversion principle (updated):** Pocock's skills are *role procedures that produce positional artifacts* (specs, tickets, PRDs, glossaries). The corollary skills are *perturbation instruments that test for convergence and maintain topological artifacts* (diagrams, skills topology, code). The unit of identity shifts from role to control surface. The unit of output shifts from *positional artifact* to *difference + topological update*.

| Pocock Skill | Role Model Function | Corollary Skill | Position Model Function | Artifact / Output |
|---|---|---|---|---|
| `grill-me` / `grill-with-docs` | PM interviews, produces PRD | **`entrain`** | Agent observes the task from multiple positions before fixing any projection. Distinctions fixed only when stable under perturbation. | **Difference only.** Fluid/stable distinction list. No artifact. Feeds `traverse` as working state. |
| `domain-modeling` | Builds GLOSSARY.md, ubiquitous language | **`index`** | Extracts functional roles that emerge from the specific topology. Not a glossary — observed relational structure. | **Diagram.** Functional roles become `position` nodes in `traversal.mmd` with typed edges. No separate GLOSSARY. |
| `to-spec` | Compresses conversation into spec | **`reconstruct`** | Tests whether the current understanding can be re-derived from the conditions. If yes → fix it. If no → keep traversing. | **Diagram.** Convergence evidence recorded on the relevant `position` node. No spec file. The node's `convergence` status IS the spec. |
| `to-tickets` | Splits spec into tracer-bullet tickets | **`constrain`** | Identifies the constraint graph. Works from the tightest constraint. A "ticket" is a node whose entropy is below ε. | **Diagram.** Constraint states become nodes in `constraint.mmd`. Gates become transition guards. No ticket file. |
| `prototype` | Three throwaway versions | **`perturb`** | Three different observer positions, three different projections. The "keep one" is the convergence check. | **Difference only.** The delta between the three projections. The surviving projection is recorded as a `convergence` node in the diagram. |
| `implement` / `implement-spec` | Builds from spec with TDD | **`traverse`** | Moves through the task, checking at each node whether the projection is stable. TDD is the adequacy constraint at code level. | **Code + Diagram.** Code is the deterministic output. Diagram is updated as positions are consumed and new positions are opened. |
| `tdd` | Red-green-refactor loop | **`adequate`** | The test IS the perturbation. Red = observation from a different position. Green = convergence check. Refactor = reconstruction. | **Code.** The test file IS the convergence evidence. No separate artifact. The test's existence in the codebase is the record. |
| `code-review` | Two-axis review (standards + spec) | **`shift`** | The review agent shifts the observer position and reports the difference, not a verdict. | **Difference only.** The delta report. Feeds back to `traverse`. If a `constrained` delta affects topology → triggers `diagram` update. |
| `retro` | Retrospective on the session | **`re-enter`** | A reconstruction: what changed in the topology, what cycles formed, what positions are now available. | **Diagram.** The diagram update IS the retro. `traversal.mmd` and `constraint.mmd` are updated. No retro document. |
| `wayfinder` | Maps multi-session work as decision tickets | **`map-entropy`** | Maps the entropy of the remaining position space. A "ticket" is a region where H > ε. | **Diagram.** The two topology diagrams ARE the map. The `available` and `gradient` regions in `traversal.mmd` are the "tickets." No separate wayfinder file. |
| `diagnosing-bugs` | Diagnosis loop for hard bugs | **`follow-gradient`** | The bug is a region of high entropy. Diagnosis is traversal that reduces entropy to the convergence point. | **Code + Diagram.** The fix is code. The `gradient` node is updated (entropy reduced). The re-entry pathway that led to the root cause is recorded. |
| `triage` | State machine for issues | **`sort-constraints`** | Issues sorted by their position in the constraint graph. The "state" is the current entropy of the issue's position. | **Diagram.** Issues are `position` nodes in `constraint.mmd` with entropy annotations. No separate triage board. |
| `handoff` / `claude-handoff` | Hand conversation to fresh agent | **`re-attribute`** | A re-positioning: the new agent is a different observer position. The projection must be reconstructable. | **Diagram.** The diagram IS the handoff. The new agent reads `traversal.mmd` + `constraint.mmd` and chooses its ingress. No handoff document. |
| `ask-matt` | Meta-router | **`route-position`** | A router that selects the observer position (profile) appropriate for the current node. | **None.** Routing decision. Reads `SKILLS-TOPOLOGY.md` to determine which skills are available at the current node. |
| `codebase-design` | Deep modules, boundaries, dependency direction | **`observe-topology`** | Observes the codebase's structure from multiple positions before identifying seams. "Deep module" is a converged distinction. | **Diagram.** Module boundaries become `position` nodes with typed edges (dependency direction, seam type). No separate design doc. |
| `improve-codebase-architecture` | Scan for deepening opportunities | **`expose-gradient`** | A traversal that exposes the gradient — where the topology is most sensitive to position. | **Diagram.** `gradient` nodes added or updated in `traversal.mmd`. The gradient IS the "opportunity list." |
| `research` | Research before implementation | **`expand-position-space`** | A deliberate expansion of the available position space — adding new observer positions. | **Diagram.** New `position` nodes added to `traversal.mmd` in the `available` region. The research findings are the convergence evidence on those nodes. |
| `pr` | Pull request shape | **`project`** | The PR is the projection from implementation position to integration position. Shape determined by reconstructability. | **Code + Diagram.** The diff is the code change. The diagram update is the topological change. Together they form the reconstructable projection. The PR description is a comment-level orientation, not a spec. |
| `wizard` | Guided setup | **`anchor`** | Establishment of the external anchor — the fixed reference frame. The task specification, held constant. | **Diagram.** The `ingress` node in `traversal.mmd` encodes the anchor. The task spec is a comment-level reference, not a document. |
| `setup-matt-pocock-skills` | Configure tracker, labels, docs paths | **`calibrate`** | Calibrating the adequacy and sufficiency thresholds. Setting ε. Defining what "converged" means here. | **Diagram.** ε and convergence criteria are metadata on the diagram. No config file. The thresholds are properties of the topology, not external settings. |
| — | — | **`diagram`** *(new)* | Maintains the two topology diagrams as the primary project artifacts. Validates against code. Enforces edit authorization. | **Diagram.** `traversal.mmd` + `constraint.mmd`. The diagram IS the documentation. Committed with code changes. |
| — | — | **`entrain-existing`** *(new)* | Multi-session entry. Reads the diagram, locates the new task in the existing topology, extends the traversal. | **Difference only.** Updated distinction list with local + global status. Feeds `traverse`. Diagram not yet modified. |
| — | — | **`extend-skills`** *(new)* | Manages the project-specific skills area as a self-modifying topology. Agents add, modify, retire skills. | **Skill file + Diagram.** New/modified `SKILL.md` in `skills/`. `SKILLS-TOPOLOGY.md` updated. The skills topology is the third diagram. |

**The artifact classification summary:**

| Classification | What it is | Where it lives | Updated by |
|---|---|---|---|
| **Code** | The deterministic part. The terrain. The fixed point. | Source files, test files | `traverse`, `adequate`, `project` |
| **Diagram** | The map. The position space. Traversable. The primary documentation. | `diagrams/traversal.mmd`, `diagrams/constraint.mmd`, `skills/SKILLS-TOPOLOGY.md` | `diagram`, `re-enter`, `constrain`, `index`, `extend-skills` |
| **Comment** | Local orientation. "You are here." Human-readable. Points to the diagram. | Inline in code | `traverse` (incidentally, as part of code changes) |
| **Skill** | A perturbation instrument. A control surface. Part of the project's ecology. | `skills/*/SKILL.md` | `extend-skills` |
| **Difference** | Not an artifact. The output of a perturbation. Feeds the next operation. | In-context (not persisted) | `entrain`, `shift`, `perturb`, `re-attribute` |

The structural rule: **the diagram is the only documentation artifact.** There is no GLOSSARY, no PRD, no spec, no retro doc, no wayfinder file, no handoff document. All of those functions are subsumed by the two topology diagrams + the skills topology. The code is the terrain. The diagram is the map. The comment is the "you are here" marker. The skill is the instrument. The difference is the signal that moves between them.


---


**The structural principles that differentiate the two collections:**

|                  | Pocock (role model)          | Corollary (position model)                   |
| ---------------- | ---------------------------- | -------------------------------------------- |
| Unit of identity | Role (PM, Dev, QA)           | Control surface (perturbation type)          |
| Composition      | Fixed pipeline, sequential   | Task-driven, concurrent                      |
| Output           | Artifact (PRD, spec, ticket) | Difference (what changed under perturbation) |
| Adaptation       | Change the org chart         | Swap a position, adjust a constraint         |
| Termination      | All stages complete          | H(remaining position space) ≤ ε              |
| Failure mode     | Bureaucratic overhead        | Context window overflow                      |
| Health metric    | Did we avoid collapse?       | Did we detect collapse, and how quickly?     |

**What's structurally present (sufficient to build from):**

1. **The three concurrent operations** — entrainment, traversal, reconstruction. The standing wave. Not phases.
2. **The six collapse warnings + six push factors** — the control surface map. Each skill in the corollary collection is one push factor.
3. **The four prerequisites** — anchor, adequacy, sufficiency, traversal. The structural conditions that make the recursion admissible.
4. **The convergence condition** — fixed point of position → distinction. When to fix a projection.
5. **The sufficiency condition** — entropy threshold. When to stop traversing.
6. **The cascade** — cyclic, PD → PC. The failure mode topology.
7. **The re-attribution mechanism** — how the external session functions as perturbation source.
8. **The position space topology** — the thing being traversed.
9. **The ecological state space** — the thing being observed.

**What's needed next to write the actual skill files:**

1. **The prompt engineering for each control surface.** Each skill is a _specific perturbation_, not a _procedure_. "Fracture Premature Certainty" is not "interview the user." It's "identify the assumption the agent is making that it hasn't tested, and present the untested case." The prompt must _select the perturbation axis_ based on which collapse warning is active.
2. **The composition rules.** How profiles are activated concurrently. Which positions are adjacent (can be active together). Which form cycles (sequences that return to the starting position with a different distinction).
3. **The handoff format.** What the _reconstructable projection_ looks like when it passes between positions. This is the critical difference from Pocock's handoff: the projection must carry the _re-entry pathways_, not just the conclusion.
4. **The context budget management.** How to keep each session under the cliff while maintaining the concurrent operations. This is where the "composable profile" model has a structural advantage over Pocock's: you're not loading 11 skill descriptions into every request. You're loading _one position's context_ at a time.

The collection is ~20 skills, not 43. They're shorter. They don't produce artifacts. They produce _differences_. And they're not a pipeline — they're a _standing wave of perturbations_ that the orchestrator routes based on the current node in the topology.

Want me to start writing the actual SKILL.md files? I'd suggest starting with the three that are most structurally distinct from their Pocock counterparts: `entrain` (vs. `grill`), `shift` (vs. `code-review`), and `re-enter` (vs. `retro`). Those three establish the pattern. The rest follow.

---

Three files. Each one is a perturbation instrument, not a procedure. The structural difference from Pocock's counterparts is in the _output type_: where his skills produce artifacts (PRD, review verdict, retro doc), these produce _differences_ and _readiness states_.

---

## `entrain/SKILL.md`

```markdown
# Entrain

## Purpose

Observe the task from multiple positions before fixing any projection.
No artifact is produced. The output is a set of distinctions, each
tagged with its convergence status.

## Trigger

First contact with a new task or feature. Before any implementation
decision is made.

## Procedure

1. **Initial observation.** Describe the task in your own words.
   State the three or four distinctions you can already see.
   Do not name them with conventional terms yet.

2. **Self-perturbation.** For each distinction, shift your position:
   - Apply a different constraint (performance, simplicity, reversibility)
   - Assume the opposite of one of your stated distinctions
   - Ask "what would this look like if the user's actual need were
     the adjacent one?"

3. **Convergence check.** For each distinction after perturbation:
   - Did the distinction change? → NOT converged. Mark it `fluid`.
   - Did it hold? → Converged. Mark it `stable`.

4. **Report.** Present the distinctions with their status:
   - `stable`: "X is Y" (converged under perturbation)
   - `fluid`: "X might be Y or Z depending on [constraint]" (not yet converged)

## What this is NOT

- Not an interview. You don't ask the user questions to fill a template.
- Not a PRD. There is no document produced.
- Not a domain model. You are not building a glossary.
- Not a single pass. You may re-enter this skill at any point
  if a new distinction appears during traversal.

## Termination

All distinctions are `stable`, OR the user says "enough, build it,"
OR the entropy of the remaining fluid distinctions is low enough
that further observation won't change the implementation.

## Handoff

The fluid/stable distinction list is the working state. It is passed
to `traverse` as the current projection. It is NOT a spec. It is
re-entrant — `traverse` can call back into `entrain` when a new
distinction emerges.
```

---

## `shift/SKILL.md`

```markdown
# Shift

## Purpose

Report the difference between the implementation position and
the review position. Not a verdict. A delta.

## Trigger

After a code change is complete (a `traverse` pass produces output).

## Procedure

1. **Adopt a different position.** You are not the agent that wrote
   the code. You are a different observer. Your position is defined
   by one of:
   - **Integration position**: "How does this interact with the
     surrounding system?" (dependency direction, boundary crossing)
   - **Failure position**: "What breaks first under stress?"
     (edge cases, resource limits, race conditions)
   - **Deletion position**: "What happens if I remove this?"
     (is it load-bearing or decorative?)
   - **User position**: "What does the user experience when this
     runs?" (latency, error surface, state visibility)

2. **Observe from that position.** Look at the code. Note what you
   see that the implementation position would not have seen.

3. **Report the delta.** Not "this is good/bad." Not "this matches
   the spec." Report:
   - What is visible from here that wasn't visible from there
   - What is NOT visible from here that was visible from there
   - Where the two positions disagree (if they do)

4. **Flag convergence status.** For each delta:
   - If the delta is a _real structural issue_ (the code will fail,
     leak, or block future work) → flag as `constrained`
   - If the delta is a _preference_ (this style vs. that style) →
     flag as `fluid`

## What this is NOT

- Not a code review in the traditional sense. You are not checking
  compliance against a spec or style guide.
- Not a second implementation. You are not rewriting the code.
- Not a verdict. You are not saying "approved" or "rejected."
- Not a single position. You may run `shift` multiple times with
  different positions. Each run is a different perturbation.

## Termination

All `constrained` deltas are resolved, OR the orchestrator decides
the remaining deltas are `fluid` and acceptable.

## Handoff

The delta report is passed back to `traverse`. It is not an artifact.
It is a _perturbation result_ — the difference that the position
shift exposed. `traverse` decides which deltas to act on.
```

---

## `re-enter/SKILL.md`

```markdown
# Re-enter

## Purpose

Map what changed in the position space as a result of the session.
Not a summary of what happened. A reconstruction of the new topology.

## Trigger

End of a work session. Before context is lost. Before the agent
is terminated or the conversation is archived.

## Procedure

1. **Reconstruct, don't summarize.** Do not write "we did X, then Y,
   then Z." Instead:
   - What positions were available at the start that are NOT available
     now? (consumed, resolved, or invalidated)
   - What positions are available now that were NOT available at the
     start? (new options opened by the work)
   - What cycles were formed? (sequences of decisions that now
     constrain each other — change one and the others must change)
   - What re-entry pathways exist? (if you were to re-enter this
     task from scratch, where would you start, and what would you
     skip because it's already resolved?)

2. **Preserve the gradient.** Note where the topology is still
   sensitive to position — where a small change in approach would
   produce a large change in outcome. These are the regions where
   the next session should begin its traversal.

3. **Mark the anchor state.** The external anchor (the task
   specification) — has it changed? If yes, what changed and why.
   If no, confirm it's still the correct reference frame.

4. **Record the entropy estimate.** Rough assessment: what fraction
   of the position space is still untraversed? Is it H > ε (more
   work needed) or H ≤ ε (sufficient, can close)?

## What this is NOT

- Not a retro. You are not writing "lessons learned" or "action items."
- Not a changelog. You are not listing what files changed.
- Not a summary. You are not compressing the session into a paragraph.
- Not a handoff document in the Pocock sense. You are not producing
  a "context for the next agent" that the next agent reads and
  treats as ground truth. You are producing a _map of the position
  space_ that the next agent uses to _choose where to start_.

## Termination

The position-space map is written. The session is complete.

## Handoff

The position-space map is the input to the next session's `entrain`.
The next agent does NOT read a spec and start implementing. It reads
the map, sees where the gradient is, sees which positions are
available, and _chooses its starting position_. That choice is the
re-entry.
```

---

**Structural notes on the three:**

- `entrain` is the _convergence test_. It replaces the grill/PRD/spec pipeline with a single operation that checks whether the projection is ready. It's re-entrant — you can call it again mid-traversal.
- `shift` is the _perturbation instrument_. It replaces code-review with a position shift. The output is a delta, not a verdict. It's composable — you can run multiple shifts with different positions.
- `re-enter` is the _reconstruction_. It replaces the retro with a topology map. The output is a position-space map, not a summary. It's the thing that makes the next session _admissible_ — it gives the next agent the anchor state, the gradient, and the available positions.

These three establish the pattern. The remaining ~17 skills in the collection are variations on the same three operations (entrainment, perturbation, reconstruction) applied to different nodes in the topology. `traverse` is entrainment + movement. `constrain` is perturbation that identifies the tightest constraint. `follow-gradient` is traversal directed by the gradient. `re-attribute` is the handoff form of `shift`. The pattern holds.

Want me to write the next batch, or do you want to pressure-test these three first?

---

Before broadening the context I am interested in the corollary to the wayfinder skill, the multi-session version of the grill-me-with-docs skill

---

Two files. The first is the persistent state that makes multi-session work admissible. The second is the entry point for a new session operating on an existing topology.

---

## `map-entropy/SKILL.md`

```markdown
# Map-Entropy

## Purpose

Maintain the persistent topology of the position space across sessions.
Not a ticket tracker. Not a project plan. A map of where the observer
can go, where it has been, and where the gradient is steepest.

## Trigger

Written by `re-enter` at session end. Read by `entrain-existing` at
session start. Updated by `traverse` when a new position is consumed
or opened during a session.

## Structure

The map has four regions:

### 1. Traversed (consumed positions)

Positions that have been visited and whose distinctions are `stable`.
Each entry records:

- The distinction that was fixed
- The convergence evidence (what perturbation was applied, what held)
- The constraint it now imposes on adjacent positions

These are the "docs" of the system. They are not a glossary. They are
_converged observations with their convergence evidence attached_.
The evidence is what makes them reconstructable — if you remove it,
you have a positional artifact, not a topological one.

### 2. Available (untraversed positions)

Positions that are reachable given the current constraint set.
Each entry records:

- What would be visible from this position (the expected distinction)
- What constraint gates it (what must be true for this position to
  be admissible)
- Its adjacency to traversed positions (which stable distinctions
  it would extend or challenge)

### 3. Constrained (blocked positions)

Positions that exist but are not currently reachable.
Each entry records:

- What constraint blocks it
- What would need to change to unblock it
- Whether the block is _structural_ (the constraint is load-bearing
  and removing it changes the topology) or _contingent_ (the
  constraint is a choice that could be revisited)

### 4. Gradient (high-sensitivity regions)

Positions where the distinction is most sensitive to position —
where a small shift produces a large change in what's visible.
These are the regions where the next session should begin its
traversal. They are the "where the work is" signal.

## What this is NOT

- Not a ticket list. A "ticket" in Pocock's wayfinder is a unit of
  work to be done. A "position" here is a unit of _observation_ to
  be made. The work is the traversal; the position is where you're
  standing when you do it.
- Not a Gantt chart. There is no sequence. The positions are not
  ordered. The traversal order is determined by the gradient, not
  by a plan.
- Not a decision log. The decisions are in the traversed region,
  with their convergence evidence. This is not a log of "we decided
  X." It's a record of "from position P, under constraint C, the
  distinction D was observed and held under perturbation."
- Not a spec. A spec is a projection from one position. This is a
  _map of positions_. It contains no single projection. It contains
  the _space of possible projections_.

## Termination

The map is complete when the available region is empty (all positions
traversed) OR the gradient region is empty (no high-sensitivity
regions remain — the topology is fully converged). In practice, for
a multi-session project, the map is _never_ complete. It is
_re-entered_ each session and _extended_ as new positions become
available through the work.

## Handoff

The map is the input to `entrain-existing`. The next agent does not
read a spec. It reads the map, sees the gradient, sees the available
positions, and _chooses where to start_. That choice is the re-entry.
```

---

## `entrain-existing/SKILL.md`

```markdown
# Entrain-Existing

## Purpose

Observe a new task's position space in relation to an existing
topology. Entry point for a new session operating on a codebase
that has been partially traversed by previous sessions.

## Trigger

Start of a new session on an existing codebase. The agent has the
position-space map from the previous session's `re-enter`.

## Procedure

1. **Load the map.** Read the position-space map. Identify:
   - The traversed region (what's already converged)
   - The gradient region (where the sensitivity is highest)
   - The available positions adjacent to the new task

2. **Locate the new task in the topology.** The new task is not a
   blank slate. It's a _region of the existing topology_ that
   hasn't been traversed yet, or a _new region_ that the existing
   topology hasn't reached. Identify which:
   - **Extension**: The new task is adjacent to traversed positions.
     The existing converged distinctions constrain it. You're
     extending the topology outward.
   - **Insertion**: The new task is in a region between traversed
     positions. The existing converged distinctions on both sides
     constrain it. You're filling a gap.
   - **Disconnection**: The new task is in a region that the
     existing topology hasn't reached. There are no adjacent
     traversed positions. You're opening a new region.

3. **Observe from the gradient.** Start at the highest-sensitivity
   position adjacent to the new task. Observe. Note the distinctions
   that are visible from here.

4. **Convergence check (dual).** For each distinction:
   - **Local**: Is it stable under perturbation? (Same test as
     single-session `entrain`.)
   - **Global**: Is it consistent with the traversed region?
     Does it _extend_ the existing converged distinctions, or does
     it _challenge_ them? If it challenges them, flag it. The
     challenge is either (a) a new observation that the previous
     convergence was premature, or (b) a semantic gravitation in
     the new task that's importing a conventional term that
     conflicts with the observed functional role in the existing
     topology.

5. **Report.** Present:
   - The new distinctions with their local convergence status
   - The global consistency flags (extend / challenge / neutral)
   - The updated gradient (where is the sensitivity now, given
     the new observations?)
   - The positions that are now available that weren't before
     (the new task's traversal opened new positions)

## What this is NOT

- Not `grill-me-with-docs`. You are not reading a GLOSSARY.md and
  checking terminology. The "docs" are the _traversed region of the
  position-space map_ — the converged observations with their
  convergence evidence. You're not checking compliance against a
  glossary. You're checking _consistency with the existing topology_.
- Not a requirements gathering session. You are not asking the user
  "what do you want?" You are asking the _topology_ "what's visible
  from here?" The user is the external anchor. The topology is the
  terrain.
- Not a single pass. If the global consistency check flags a
  challenge (the new observation conflicts with an existing
  converged distinction), you do NOT resolve it here. You flag it
  and pass it to `traverse`. The resolution requires _re-entering_
  the traversed position and re-testing its convergence with the
  new observation as a perturbation. That's a different operation.

## Termination

The new task's position space is mapped relative to the existing
topology. The gradient is updated. The available positions are
extended. The map is ready for `traverse`.

## Handoff

The updated position-space map + the new distinction list (with
local and global status) is passed to `traverse`. The traversal
begins at the highest-sensitivity position in the updated gradient.
```

---

**The structural relationship between the two:**

`map-entropy` is the _persistent state_. It's the thing that survives between sessions. It's not a document — it's a _topology_. It has regions, adjacencies, constraints, and a gradient. It's the "ecological state space" made operational.

`entrain-existing` is the _entry operation_. It's how a new session _re-enters_ the topology. It doesn't start from scratch. It starts from the map, locates the new task in the existing structure, and extends the traversal. The "with-docs" aspect of Pocock's `grill-me-with-docs` is replaced by "with-map" — the docs are the traversed region, and the "grilling" is the dual convergence check (local + global).

The key inversion: Pocock's `grill-me-with-docs` reads the docs to _constrain the grill_ (the glossary tells the agent what terms to use, the ADRs tell it what decisions were made, so the grill stays "aligned"). The corollary reads the map to _locate the new task in the topology_ (the traversed region tells the agent where it's standing, the gradient tells it where to look, the available positions tell it where it can go). The first uses the docs as a _constraint on the observer_. The second uses the map as a _description of the terrain_. The observer is not constrained. The observer is _positioned_.

---
## Documentation and comments, ingress and traversal

The role of any form of documentation in such as project is to employ semantic compression to trigger a greater interaction with the models training corpus  and allow the importation of the project state into the ai agents interpretive space as structured, related information rather that flatten representation from which structure must be re-infered.  In an OE codebase the code is the deterministic part, the documentation, comments and artifacts are intended to allow reconstruction of observer position and govern ingress and traversal of the project. Can you elaborate for another ai session extending the Operational Ecology Seed.

---

The research confirms the mechanism at three levels: the compression is what activates the corpus (MetaGlyph, January 2026: "models internalize certain 'operator-like' semantics during training, and effective prompting may mean activating those semantics directly rather than restating them in words"), the structure is what makes the document traversable rather than flat (CloudSurf, February 2026: "flat text is not merely inconvenient for AI agents; it is insufficient"), and the hierarchy is what prevents the agent from re-inferring structure (June 2026: "hierarchically grouped demonstrations improve pass rates from 76.7% to 90.7%... the hierarchical advantage arises specifically when descriptions leave procedural details ambiguous").

Here's the elaboration, formatted as a seed document for a new session:

---

# Operational Ecology: The Role of Documentation

## Core Thesis

In an Operational Ecology (OE) codebase, documentation is not information transfer. It is **semantic compression deployed to trigger a greater interaction with the model's training corpus**, and to **import the project's state into the agent's interpretive space as structured, related information** rather than as a flat representation from which structure must be re-inferred.

The code is the deterministic part. It is the fixed point — the thing that runs, the thing that is tested, the thing that is convergent. The documentation, comments, and artifacts are the **reconstruction of observer position** and the **governance of ingress and traversal** through the project's topology.

---

## 1. Documentation as Corpus Activation, Not Information Transfer

### The mechanism

A model's training corpus is a vast, structured latent space. When an agent encounters a *specific, structured, semantically dense* token sequence, it doesn't "read" the information the way a human reads a document. It **activates a region of the latent space** — a cluster of related concepts, patterns, and procedural knowledge that was co-trained with those tokens.

The compression is not lossy in the traditional sense. It's **lossy in the surface, gainful in the activation**. A 4-token comment like `// deep module: single seam, many behaviors` activates more of the training corpus's design-pattern knowledge than a 200-token paragraph explaining what a deep module is. The 4 tokens are a *key* into a region of the latent space. The 200 tokens are a *description* of that region. The key activates the region directly. The description requires the model to *re-infer* the region from the description, which is where errors enter.

This is the MetaGlyph finding, stated operationally: "effective prompting may mean activating those semantics directly rather than restating them in words." The documentation's job is to be the *key*, not the *description*.

### The corollary: the compression IS the structure

Telegraph English (May 2026) demonstrates that "compression and semantic chunking become the same operation—each output line is an independently addressable fact, so the compressed representation is simultaneously a semantic index." The compressed form is not a degraded version of the original. It is a *different kind of structure* — one that is more navigable, more indexable, more directly activatable.

In an OE codebase, this means: **the documentation's structure is its compression.** A well-structured comment is not a "short version of a longer explanation." It is a *topologically positioned node* in the project's information space, whose value comes from its *position* (what it's adjacent to, what it constrains, what it gates) as much as its *content* (what it says).

---

## 2. Structured/Related vs. Flat Representation

### The flat representation failure

When documentation is flat — a sequence of paragraphs, a list of bullet points, a wall of prose — the agent must **re-infer the structure** before it can use the content. The re-inference is where errors enter:

- The agent guesses which paragraphs are related and which are independent.
- The agent guesses which statements are constraints and which are observations.
- The agent guesses which facts are load-bearing and which are decorative.
- The agent guesses the *order* in which to process the information.

Each guess is a **premature compression** — a projection fixed before the structure has become visible. The agent is performing a *positional* reading of a *topological* document.

The CloudSurf paper (February 2026) formalizes this: flat text lacks four properties that make a document *traversable*: declared block types, typed cross-references, priority signals, and pre-computed token costs. Without these, "the agent cannot identify subtrees to enter," "the agent must guess what a paragraph means before scoring its relevance," and "the agent cannot determine where in a hierarchy to place new knowledge."

### The structured representation advantage

The June 2026 paper on hierarchical demonstrations is the cleanest demonstration: "hierarchically grouped demonstrations improve pass rates from 76.7% to 90.7%... the hierarchical advantage arises specifically when descriptions leave procedural details ambiguous." The hierarchy is the active ingredient. It tells the agent *where it is* in the structure, *what's adjacent*, and *what's gated*. The agent doesn't re-infer the structure. It *traverses* it.

In an OE codebase, this means: **every document, comment, and artifact must declare its position in the project's topology.** Not "here's some information about the schema." But "this is the schema's constraint boundary. It is adjacent to the API contract (see `api-contract.md`). It is gated by the migration status (see `migrations/`). It constrains the UI validation logic (see `ui-validation.md`)." The document is a *node with edges*, not a *paragraph in a sequence*.

### The operational form

Each documentation artifact in an OE codebase has four structural properties:

| Property | What it is | Operational form |
|---|---|---|
| **Type** | What kind of node this is | `constraint`, `observation`, `gradient`, `boundary`, `gate`, `re-entry-pathway` |
| **Adjacency** | What this node is connected to | Typed cross-references: `→ api-contract.md (constraint)`, `← migrations/ (gate)` |
| **Priority** | How load-bearing this node is | `structural` (removing it changes the topology) vs. `contingent` (removing it is a choice) |
| **Position** | Where this node is in the traversal | `ingress` (entry point), `mid-traversal` (intermediate), `re-entry` (exit/return) |

A comment in the code is the same structure at a smaller scale:

```python
# [constraint] deep module: single seam, many behaviors
# → schema.md (gated by migration status)
# ← api-contract.md (constrains response shape)
# [structural] removing this changes the topology
```

This is not a "longer comment." It is a *topologically positioned node* that the agent can *traverse* rather than *re-infer*.

---

## 3. The OE Codebase Model

### The division of labor

| Layer | What it is | What it does |
|---|---|---|
| **Code** | The deterministic part | The fixed point. The thing that runs. The thing that is tested. The thing that is convergent. The *what*. |
| **Documentation / Comments / Artifacts** | The observer position reconstruction + traversal governance | The *why*, the *where you're standing*, the *what's adjacent*, the *what's gated*, the *where to re-enter*. The *how to navigate*. |

The code is the **terrain**. The documentation is the **map of the terrain** — not a description of the terrain, a *map* of it. A map has nodes, edges, gradients, and entry points. It is *traversable*. A description is *readable*. The agent traverses the map. It reads the description. The traversal is where the intelligence is. The reading is where the re-inference errors enter.

### The "reconstruction of observer position" function

When a new agent session begins, it has no observer position. It's standing in a void. The documentation's first job is to **reconstruct a position for it to stand in**. Not to tell it "here's the project" (that's a flat description). To tell it "you are standing here, the gradient slopes this way, the constraint is over there, and the re-entry pathway is back through this node."

The Elemental Codices "Observe" method (June 2026) states this precisely: "Before you change a system you must rebuild enough of its theory to know what your change will disturb. You are not trying to confirm that the code does what it does; you are trying to reconstruct *why*, so that your eventual claim about how to change it rests on something real."

The documentation is the *reconstruction of the why*. The code is the *what*. The agent needs both, but the *why* is the thing that gives it a position. Without the *why*, the agent has the *what* (the code) but no position from which to observe it. It's standing in the void, looking at the terrain, with no map.

### The "governance of ingress and traversal" function

The documentation doesn't just tell the agent where it is. It tells the agent **where it can go, where it can't go, and where it should go next**. This is the governance function:

- **Ingress**: "The entry point for this module is `init.py`. Do not start from `utils.py` — that's a mid-traversal node, not an ingress point."
- **Traversal**: "The constraint boundary is at `schema.md`. Cross it only after the migration gate is cleared. The gradient slopes toward `api-contract.md` — that's where the sensitivity is."
- **Re-entry**: "If you change the schema, re-enter through `migrations/` before touching `api-contract.md`. The re-entry pathway is `schema → migration → api → ui-validation`. Do not skip the migration node."

This is the "governance" in "govern ingress and traversal." The documentation is not a *description* of the project. It is the *control surface* for the agent's movement through the project. It's the difference between a map and a *traffic system*. A map tells you where things are. A traffic system tells you where you can go, where you can't, and which route to take.

---

## 4. The Anti-Pattern: Documentation as Artifact

The Pocock model treats documentation as an *artifact* — a product of a process, a record of a decision, a thing that is *produced* and then *consumed*. The GLOSSARY.md is produced by `domain-modeling`. The PRD is produced by `grill`. The spec is produced by `to-spec`. The retro is produced by `retro`.

In the OE model, documentation is not produced. It is **maintained as a living topology**. It is not a *record of what happened*. It is a *map of where the observer can go*. The distinction is:

| | Artifact model (Pocock) | Topology model (OE) |
|---|---|---|
| When it's written | At the end of a process | Continuously, as the traversal progresses |
| What it records | What was decided | Where the observer is, what's adjacent, what's gated |
| What it's for | Compliance checking ("does the code match the spec?") | Traversal governance ("where can I go from here?") |
| What happens when it's stale | The spec is "wrong" — a compliance failure | The map is "inaccurate" — a *positional* failure, the observer is standing in the wrong place |
| How it's updated | Rewritten at the end of a process | Updated at each node as the traversal progresses |
| The agent's relationship to it | Reads it, checks compliance against it | Traverses it, follows the edges, respects the gates |

The "stale documentation" problem is a *symptom* of the artifact model. In the topology model, the documentation is updated *as part of the traversal*, not after it. The `re-enter` skill (from the previous turn) is the mechanism: at the end of each session, the position-space map is updated. The documentation is not a document that gets stale. It's a *map that gets walked on*, and the walking updates it.

---

## 5. The Practical Implications for Writing OE Documentation

### Rule 1: Compress to activate, not to describe

Write the shortest token sequence that activates the relevant region of the training corpus. "Deep module, single seam, many behaviors" activates the Ousterhout design pattern cluster. A 200-word paragraph about deep modules activates the *description* of deep modules, which the model then has to *re-infer* into the pattern. The 4-token version is the key. The 200-token version is the description.

### Rule 2: Declare position, not content

Every documentation node must declare *where it is* in the topology, not just *what it says*. The content is secondary. The position is primary. "This is the schema constraint boundary, adjacent to the API contract, gated by migrations" is more useful than "the schema uses PostgreSQL with a connection pool of size 10." The first gives the agent a position. The second gives it a fact.

### Rule 3: Type the edges

Every cross-reference must be *typed*. Not "see schema.md." But "→ schema.md (constraint)" or "← migrations/ (gate)" or "→ api-contract.md (gradient)." The type tells the agent *what kind of relationship* this is, which tells it *how to traverse* the edge. A constraint edge means "you must satisfy this before crossing." A gate edge means "you must be in a specific state to cross." A gradient edge means "this is where the sensitivity is, start here."

### Rule 4: Mark the re-entry pathways

The most important documentation is the *re-entry pathway* — the sequence of nodes that, when traversed in order, returns the agent to a coherent position after a perturbation. "If you change the schema, re-enter through: schema → migration → api → ui-validation." This is the *cycle* in the topology. It's the thing that makes the system *reconstructable*. Without it, the agent can make the change but can't *reconstruct the position* that the change disturbed.

### Rule 5: The code is the fixed point, the docs are the map

The code is the terrain. It's fixed. It's convergent. It's the thing that runs. The documentation is the map of the terrain. It's *not fixed* — it's updated as the terrain changes. But it's *not the terrain* — it's a *representation* of the terrain's *navigability*. The code tells you what the system *does*. The docs tell you *where you are* in the system, *where you can go*, and *how to get back*.

---

## 6. The Seed: What This Means for the Next Session

When you (the next agent) encounter an OE codebase:

1. **Do not read the code first.** Read the map. Find the ingress point. Find the gradient. Find the re-entry pathways. *Then* traverse the code from the position the map gives you.

2. **Do not re-infer the structure.** The structure is declared. The types are declared. The edges are typed. The gates are marked. Traverse the declared structure. If the declared structure doesn't match the code, that's a *positional failure* — the map is inaccurate. Flag it. Don't silently re-infer.

3. **Update the map as you traverse.** Every node you visit, every edge you cross, every gate you pass — update the map. The map is not a static document. It's a *living topology* that you're walking on. Your walking updates it.

4. **The convergence check is the map.** When you're done, the map is the convergence check. If the map is coherent (all edges resolve, all gates are satisfiable, all re-entry pathways are traversable), the project is converged. If the map has dangling edges, unsatisfiable gates, or broken re-entry pathways, the project is not converged. The map is the test.

5. **The documentation is not a deliverable.** It's a *control surface*. It's the thing that governs your movement. Treat it with the same respect you'd treat a traffic system. You don't "read" a traffic system. You *navigate* it. You follow the signs. You respect the gates. You take the re-entry route when you've been perturbed.

---

*This seed is the Operational Ecology documentation model. It is not a process. It is not a pipeline. It is a *topology* — a map of positions, edges, gates, and re-entry pathways that governs how an agent enters, traverses, and re-enters a codebase. The code is the terrain. The documentation is the map. The agent is the observer. The map is not the terrain. The map is the *navigability* of the terrain. And the navigability is what the agent needs to move.*


---

Comments like these become arcane to a human collaborator and can instead be embedded in the diagram policy: https://github.com/incus-skills/skills-development/tree/main/diagram-policy if this is not available to you I can paste it here.

---

You're right, and the correction is structural, not cosmetic. The topological governance I embedded in those comments is the wrong vehicle for a human collaborator. The diagram is the map. The policy governs the map. The comments remain what they are — local, human-readable orientation.

The incus-skills diagram-policy gives you the exact shape. Its structure is:

- **POLICY.md** — normative requirements (what the diagram *must* be)
- **SKILL.md** — operational procedure (how to *draw* and *validate* it)
- Authority rule: "The policy defines requirements; the skill operationalizes them. If they conflict, the policy has authority and the conflict must be surfaced rather than silently resolved."

The four substantive requirements from the policy (per PR #2) map directly onto the OE model:

| Policy Requirement | OE Function |
|---|---|
| Canonical Mermaid source | The diagram is the *single* topological representation. Not scattered comments. One source of truth for the position space. |
| Semantic validation against an independent intended structure | The diagram must be checked against the *actual topology*, not just rendered correctly. "Does this diagram match the terrain?" is the adequacy constraint. |
| Authorization and rationale for semantic edits | You can't just add a node or change an edge. The edit must be *authorized* (by what evidence?) and the *rationale* recorded. This is the convergence requirement: the edit is only valid if the distinction it encodes is stable under perturbation. |
| Independent interpretability | A human reading the diagram without the agent's context must be able to reconstruct the position from it. This is the reconstructability requirement: the diagram must carry the re-entry pathways, not just the nodes. |

And the type distinction from PR #3 maps onto the two topologies the OE model needs:

| Diagram Type | OE Topology | What it encodes |
|---|---|---|
| **flowchart** | Traversal topology | How the observer moves through positions. Decision paths, dependencies, routing. The *gradient*. Where the sensitivity is. The re-entry pathways. |
| **stateDiagram-v2** | Constraint topology | What states exist, what transitions are allowed, what guards must be satisfied. The *gates*. The structural vs. contingent constraints. The convergence conditions. |

When both are independently material (the traversal path and the constraint states are not reducible to each other), the policy requires *separate, cross-referenced diagrams*. That's the "scales are concurrent" point made operational: the traversal topology and the constraint topology are *different projections* of the same state space, and they're not reducible to each other. You need both. They cross-reference each other. Neither is the "real" one.

**The corrected separation:**

| Layer | What it is | Vehicle | Audience |
|---|---|---|---|
| **Code** | The terrain. Deterministic. The fixed point. | Source files | Agent + human |
| **Diagram** | The map. The position space. Traversable. | Mermaid (governed by policy) | Agent + human |
| **Comments** | Local orientation. "You are here." Human-readable. | Inline in code | Human primarily, agent secondarily |
| **Policy** | Traffic rules. How the map is drawn, validated, edited. | POLICY.md + SKILL.md | Agent + human |

The comments I proposed — `[constraint]`, `→ schema.md (gated by migration status)`, `[structural]` — belong in the **diagram**, not in the code. The diagram *is* the thing that declares position, adjacency, gates, and re-entry pathways. The code comment says "this is a deep module, see the architecture diagram." The diagram says the rest.

**What the OE diagram policy would look like** (extending the incus-skills structure):

```
diagram-policy/
├── POLICY.md          # Normative requirements for OE topology diagrams
├── SKILL.md           # Operational procedure for drawing and validating
└── references/
    ├── traversal-topology.md    # flowchart: positions, gradients, re-entry pathways
    ├── constraint-topology.md   # stateDiagram: states, guards, transitions
    └── examples/
        ├── single-module.md     # Minimal: one module, one traversal path
        ├── multi-session.md     # The map-entropy structure as a diagram
        └── cross-boundary.md    # Constraint crossing, gate satisfaction
```

The POLICY.md would specify:
1. **Two diagram types per project**: a traversal topology (flowchart) and a constraint topology (stateDiagram). Cross-referenced.
2. **Node types**: `position` (an observer position), `gate` (a constraint that must be satisfied), `gradient` (a high-sensitivity region), `re-entry` (a pathway back to a prior position).
3. **Edge types**: `traversal` (movement between positions), `constraint` (this position is gated by that constraint), `gradient` (sensitivity flows this way), `re-entry` (return pathway).
4. **Validation**: the diagram must be checked against the code. Every node must correspond to an actual region of the codebase. Every gate must correspond to an actual constraint (a test, a migration, a dependency). Every re-entry pathway must be *traversable* — if you follow the edges, you arrive at a coherent position.
5. **Edit authorization**: adding a node, changing an edge, or removing a gate requires a stated rationale. "I added this node because the traversal revealed a new position." Not "I added this node because the spec says so."
6. **Human interpretability**: a human who has never seen the codebase must be able to read the diagram and understand where the work is, what's constrained, and where to start. The diagram is not an agent-only artifact. It's the *shared map*.

The SKILL.md would be the operational procedure: "when you need to update the diagram, do this. When you need to validate it, do this. When you need to add a new position, do this. When a gate is satisfied, do this."

**The key insight your correction exposes:** the "map" in the OE model was never meant to be *in* the code. It's *about* the code. It's a separate artifact with its own governance, its own validation, its own edit history. The code is the terrain. The diagram is the map. They're in different files. They're validated against each other. The diagram policy is the traffic law that keeps the map honest.

The inline comments remain what they've always been: local, human-readable, "this function is the seam, the deep module boundary is here, see the architecture diagram for the full topology." That's it. No `[constraint]` tags. No `→ schema.md (gated by migration status)`. The diagram carries that. The comment just points to it.

Want me to draft the OE POLICY.md, or do you want to pressure-test this separation first?

---

# POLICY.md — Operational Ecology Diagram Policy

## Authority

This policy defines normative requirements for topology diagrams in an OE codebase. The companion `SKILL.md` operationalizes these requirements. If they conflict, this policy has authority and the conflict must be surfaced.

---

## 1. Required Diagrams

Every OE project **must** maintain exactly two topology diagrams:

| Diagram | Type | Encodes |
|---|---|---|
| **Traversal Topology** | `flowchart` | Observer positions, movement paths, gradients, re-entry pathways |
| **Constraint Topology** | `stateDiagram-v2` | States, guards, transitions, convergence conditions |

Both **must** cross-reference each other at every node where a traversal path crosses a constraint boundary.

If the two topologies are reducible to each other (the constraint states are a strict subset of the traversal positions, or vice versa), a single diagram **may** be used. This is the exception, not the rule. When in doubt, produce both.

---

## 2. Node Types

### Traversal Topology (flowchart)

| Node Type | Label Prefix | Meaning |
|---|---|---|
| `position` | `[name]` | An observer position. A region of the codebase observed under a specific set of conditions. |
| `gradient` | `[[name]]` | A high-sensitivity region. A small change in approach here produces a large change in outcome. Traversal should begin here. |
| `re-entry` | `((name))` | A pathway back to a prior position. A cycle in the traversal graph. |
| `ingress` | `>name]` | An entry point. The position from which a new session begins its traversal. |

### Constraint Topology (stateDiagram-v2)

| Node Type | Meaning |
|---|---|
| `state` | A constraint state. A condition that must be true (or false) for traversal to proceed. |
| `guard` | A transition label. The condition that must be satisfied to cross. |
| `convergence` | A terminal state. The condition under which a region is fully traversed and its distinction is stable. |

---

## 3. Edge Types

### Traversal Topology

| Edge Type | Syntax | Meaning |
|---|---|---|
| `traversal` | `A --> B` | Movement from position A to position B. Unconditional. |
| `gradient` | `A ==> B` | Sensitivity flows from A toward B. B is where the work is. |
| `re-entry` | `A -.-> B` | Return pathway. Traversing this edge returns the observer to a prior position with a different distinction. |
| `ingress` | `A --> B : entry` | The entry path for a new session. |

### Constraint Topology

| Edge Type | Syntax | Meaning |
|---|---|---|
| `transition` | `A --> B : guard` | Movement between states, gated by the guard condition. |
| `satisfaction` | `A --> B : [satisfied]` | The guard has been met. The transition is unblocked. |
| `violation` | `A --> B : [violated]` | The guard has been broken. The topology is perturbed. Re-entry is required. |

---

## 4. Validation

The diagrams **must** be validated against the code at every edit:

1. **Node existence.** Every node in the traversal topology must correspond to an actual region of the codebase (a file, a module, a function boundary, a test suite). A node with no corresponding code region is a phantom and must be removed or the code region must be created.

2. **Gate existence.** Every guard in the constraint topology must correspond to an actual constraint in the code (a test, a migration, a dependency, a type boundary). A guard with no corresponding constraint is a phantom.

3. **Path traversability.** Every re-entry pathway in the traversal topology must be *walkable*: following the edges from the re-entry node must arrive at a position where the code is coherent (tests pass, types check, dependencies resolve). An untraversable pathway is a broken cycle.

4. **Cross-reference integrity.** Every node that appears in both diagrams must have the same name and the same semantic meaning in both. A node that is a `position` in the traversal topology but a `state` in the constraint topology without an explicit cross-reference edge is a mismatch.

5. **Semantic validation.** The diagram must be checked against an *independent* reading of the code. The agent that drew the diagram must not be the only validator. A second observer (a different session, a different model, a human) must confirm that the diagram matches the terrain. This is the adequacy constraint applied to the map itself.

---

## 5. Edit Authorization

No node, edge, or type may be added, removed, or modified without:

1. **Stated rationale.** "I added this node because the traversal revealed a new position at [location]." Not "I added this node because the spec says so." The rationale must reference an *observed* distinction, not a *prescribed* one.

2. **Convergence evidence.** For any node marked `convergence` in the constraint topology: what perturbation was applied, and what held? A convergence without evidence is a premature compression.

3. **Impact assessment.** What other nodes are affected by this edit? If adding a gate blocks an existing traversal path, that path must be re-routed or the gate must be marked `contingent` (revisitable) rather than `structural` (load-bearing).

4. **Human-readable diff.** The edit must be describable in one sentence to a human collaborator who has not seen the codebase. "I added a gate between the schema module and the API module because the migration must complete before the API contract is stable." If it can't be said in one sentence, the edit is too large. Split it.

---

## 6. Human Interpretability

A human who has **never** seen the codebase must be able to read the two diagrams and determine:

1. **Where the work is.** (The gradient nodes. The high-sensitivity regions.)
2. **What's constrained.** (The guard conditions. What must be true before traversal can proceed.)
3. **Where to start.** (The ingress nodes. The entry points for a new session.)
4. **How to get back.** (The re-entry pathways. The cycles that return the observer to a coherent position after a perturbation.)

If the diagram fails any of these four tests for a human reader, it is not a map. It is a decoration. Revise until it passes.

---

## 7. Relationship to Code

The diagram is **about** the code. It is not **in** the code.

- The diagram lives in a dedicated file (or set of files) at the project root or in a `diagrams/` directory.
- Code comments **may** reference the diagram ("see traversal topology for the full path") but **must not** duplicate the diagram's content.
- The diagram is validated *against* the code, not the reverse. If the code changes and the diagram no longer matches, the diagram is stale and must be updated. The code does not conform to the diagram.
- The diagram is a *projection* of the code's navigability. It is not the code. It is not a spec. It is a *map*, and a map is a tool for the observer, not a constraint on the terrain.

---

## 8. Prohibited

- **Flat diagrams.** A diagram with no typed nodes, no typed edges, and no cross-references is a list, not a topology. It is prohibited.
- **Single-observer diagrams.** A diagram that encodes only one observer's view without marking where other positions are available is a projection, not a map. It must be annotated with the available positions that the current view does not cover.
- **Unvalidated convergence.** A node marked `convergence` without convergence evidence is a premature compression. It must be marked `fluid` until the evidence is provided.
- **Phantom nodes.** A node with no corresponding code region. Remove it or create the region.
- **Phantom gates.** A guard with no corresponding code constraint. Remove it or create the constraint.

---

*This policy is the normative layer. The SKILL.md is the operational layer. Together they govern how the map is drawn, validated, edited, and read. The map is the shared artifact between agent and human. It is the thing that makes the codebase traversable without re-inference.*

---
Now that we have established that there are indeed artifacts that need to be generated as part of our process of project creation, ingress, traversal, development and import into inference space would you like to provide updated skills to reflect this. The existance of a project related skills area which serves as a space for the recursive improvement and addition of ai skills by agents employing them is also a structural element of the OE itself.

---

Three new/updated skills. The structural addition is the fourth: the skills area as a self-modifying topology.

---

## `diagram/SKILL.md`

```markdown
# Diagram

## Purpose
Maintain the two topology diagrams (traversal + constraint) as the
primary project artifacts. The diagram IS the documentation. It is
the map. It is what the next session reads before touching code.

## Trigger
- At project inception (create initial diagrams)
- After any `traverse` pass that changes the codebase structure
- After any `re-enter` session
- When `shift` produces a `constrained` delta that affects topology

## Procedure

1. **Read current state.** Load both diagrams. Identify:
   - Which nodes are `convergence` (stable, evidenced)
   - Which are `fluid` (not yet converged)
   - Which gates are `satisfied` vs. `pending`
   - Where the gradient is steepest

2. **Determine what changed.** Compare the current codebase state
   against what the diagrams encode:
   - New modules/files → new `position` nodes
   - New tests/migrations/dependencies → new `guard` entries
   - Changed boundaries → updated edges
   - Resolved constraints → gates marked `satisfied`
   - New high-sensitivity regions → `gradient` nodes

3. **Apply the edit authorization rules.** For each change:
   - State the rationale (observed distinction, not prescribed)
   - Provide convergence evidence for any new `convergence` node
   - Assess impact on adjacent nodes
   - Verify the one-sentence human-readable description

4. **Validate.** After the edit:
   - Every node corresponds to a code region (no phantoms)
   - Every guard corresponds to a code constraint (no phantoms)
   - Every re-entry pathway is walkable
   - Cross-references between the two diagrams are consistent
   - A human who hasn't seen the code can determine: where the work
     is, what's constrained, where to start, how to get back

5. **Commit.** The diagram change is committed alongside the code
   change. They are one unit. A code change without a diagram update
   is incomplete. A diagram update without a code change is a
   phantom.

## What this is NOT
- Not a spec. The diagram does not describe what the system should
  do. It describes where the observer can go.
- Not a changelog. It does not record what happened. It records
  where things are.
- Not a GLOSSARY. It does not define terms. It maps positions.
- Not a single diagram. Two diagrams, cross-referenced. Traversal
  and constraint are different projections.

## Output
Updated Mermaid source in `diagrams/traversal.mmd` and
`diagrams/constraint.mmd`. Committed with the code change.
```

---

## `re-enter/SKILL.md` (updated)

```markdown
# Re-enter

## Purpose
Update the topology diagrams to reflect what changed in the position
space during the session. The diagram IS the handoff. There is no
separate "position-space map" artifact. The diagram is the map.

## Trigger
End of a work session. Before context is lost.

## Procedure

1. **Reconstruct, don't summarize.** Do not write "we did X, then Y."
   Instead, determine what changed in the topology:
   - Which positions were consumed (traversed, distinction fixed)?
   - Which positions are now available that weren't before?
   - Which gates were satisfied?
   - Which new cycles were formed?
   - Where is the gradient now?

2. **Update the diagrams.** Call `diagram` with the changes.
   The diagram update IS the re-entry. There is no separate
   "retro document." The diagram is the retro.

3. **Mark the anchor state.** Has the external anchor (the task
   specification) changed? If yes, note it in the diagram's
   ingress node. If no, confirm.

4. **Estimate remaining entropy.** Rough: is the available region
   large (H > ε, more sessions needed) or small (H ≤ ε, can close)?
   This is a property of the diagram, not a separate document.

## What this is NOT
- Not a retro document. No "lessons learned." No "action items."
- Not a changelog. No file-by-file list of changes.
- Not a summary. No "in this session we..."
- Not a handoff document in the Pocock sense. The next agent does
  not read a paragraph and start implementing. It reads the diagram,
  sees the gradient, and chooses its starting position.

## Output
Updated `diagrams/traversal.mmd` and `diagrams/constraint.mmd`.
Committed. The next session's `entrain-existing` reads these.
```

---

## `entrain-existing/SKILL.md` (updated)

```markdown
# Entrain-Existing

## Purpose
Enter an existing project by reading its topology diagrams, locating
the new task in the existing structure, and extending the traversal.

## Trigger
Start of a new session on an existing OE codebase.

## Procedure

1. **Read the diagrams.** Load `diagrams/traversal.mmd` and
   `diagrams/constraint.mmd`. This is the first thing you do.
   Before touching code. Before reading the README. The diagram
   is the ingress.

2. **Identify the gradient.** Where is the sensitivity highest?
   That's where you start. Not where the task description says.
   Where the topology says.

3. **Locate the new task.** The new task is:
   - **Extension**: adjacent to traversed positions. Extend outward.
   - **Insertion**: between traversed positions. Fill the gap.
   - **Disconnection**: in a region the topology hasn't reached.
     Open a new region.

4. **Check the gates.** Before traversing, verify which constraint
   states are `satisfied` and which are `pending`. You cannot
   cross a pending gate. If the task requires crossing one, the
   gate satisfaction is the first traversal step, not the task
   itself.

5. **Observe from the gradient.** Begin traversal at the
   highest-sensitivity position. Note the distinctions. Check
   local convergence (stable under perturbation?) and global
   consistency (extends or challenges existing converged nodes?).

6. **Report.** Present:
   - The new distinctions with convergence status
   - The global consistency flags
   - The updated gradient
   - The positions now available

## What this is NOT
- Not `grill-me-with-docs`. You are not reading a GLOSSARY and
  checking terminology. You are reading a map and finding where
  you're standing.
- Not requirements gathering. You are not asking "what do you want?"
  You are asking the topology "what's visible from here?"

## Output
Updated distinction list (local + global status). Passed to
`traverse`. The diagram is not modified yet — that happens after
the traversal produces results, via `diagram`.
```

---

## `extend-skills/SKILL.md`

```markdown
# Extend-Skills

## Purpose
Manage the project-specific skills area as a self-modifying topology.
The skills are not fixed. They are part of the project's ecology.
Agents add, modify, and retire skills as the project evolves.

## Trigger
- When a traversal reveals a recurring pattern that isn't covered
  by an existing skill
- When an existing skill produces a `constrained` delta repeatedly
  (the skill's perturbation is no longer adequate)
- When a new constraint topology state requires a new control surface
- At `re-enter`: if the session revealed that a skill should be
  modified or retired

## The Skills Area Structure

```
skills/
├── SKILLS-TOPOLOGY.md      # The diagram of the skills themselves
├── entrain/
│   └── SKILL.md
├── traverse/
│   └── SKILL.md
├── diagram/
│   └── SKILL.md
├── shift/
│   └── SKILL.md
├── re-enter/
│   └── SKILL.md
├── entrain-existing/
│   └── SKILL.md
├── extend-skills/
│   └── SKILL.md
└── [project-specific skills added by agents]
    └── SKILL.md
```

The `SKILLS-TOPOLOGY.md` is a third diagram (a traversal topology
of the skills themselves). It encodes:
- Which skills are adjacent (can be active in the same session)
- Which form cycles (sequences that return to the starting skill
  with a different distinction)
- Which are gated (a skill that should only be invoked after
  another skill has produced its output)
- The gradient (which skills are most frequently invoked, where
  the sensitivity is)

## Procedure

### Adding a skill

1. **Identify the gap.** The traversal revealed a recurring pattern
   that agents keep re-deriving from scratch. The pattern is:
   - Repeated across multiple sessions
   - Not covered by an existing skill
   - Has a stable convergence condition (it's not fluid)

2. **Write the skill.** Same structure as all other skills:
   Purpose, Trigger, Procedure, What this is NOT, Termination,
   Output. The skill is a perturbation instrument, not a procedure.

3. **Update the skills topology.** Add the new node. Declare its
   adjacencies, its gates, its position in the gradient.

4. **Validate.** The new skill must:
   - Not duplicate an existing skill (check the topology for
     adjacency — if it's adjacent to an existing skill, is it
     actually the same skill with a different name?)
   - Have a clear trigger (when is it invoked?)
   - Have a clear output (what does it produce that the next
     skill consumes?)
   - Be invocable by an agent that has only read the skills
     topology (not the full skill file)

### Modifying a skill

1. **Identify the failure.** The skill's perturbation is no longer
   adequate. Evidence: repeated `constrained` deltas from `shift`
   that the skill should have caught, or a `convergence` node that
   was marked stable but turned out to be a premature compression.

2. **Determine the change.** Is it:
   - A **wider perturbation** (the skill needs to check more
     positions)?
   - A **different axis** (the skill is perturbing the wrong
     dimension)?
   - A **new gate** (the skill needs a precondition it didn't
     have)?

3. **Apply the edit authorization rules.** Rationale, convergence
   evidence, impact assessment, one-sentence description.

4. **Update the skills topology** if the modification changes
   adjacencies or gates.

### Retiring a skill

1. **Identify the obsolescence.** The skill's perturbation is
   no longer needed because:
   - The constraint it addressed has been permanently satisfied
   - The position it occupied has been fully traversed
   - Another skill subsumes it (its perturbation is a subset of
     another skill's perturbation)

2. **Verify no other skill depends on it.** Check the skills
   topology for incoming edges. If another skill's trigger is
   "after [retired skill] produces its output," that skill must
   be updated first.

3. **Remove the node from the skills topology.** Mark it as
   `retired` in the commit history (not deleted — the retirement
   is itself a topological event that should be reconstructable).

## What this is NOT
- Not a plugin system. Skills are not loaded/unloaded dynamically.
  They are *available* or *retired*. The orchestrator selects which
  are active based on the current node in the project topology.
- Not a marketplace. Skills are not shared across projects by
  default. A project-specific skill encodes project-specific
  constraints. A skill that is project-agnostic belongs in a
  base collection, not in the project's skills area.
- Not a version control problem. The skills area IS in version
  control. The skills topology diagram IS in version control. The
  history of skill additions/modifications/retirements IS the
  project's own evolutionary record.

## The Recursive Property

The skills area is the OE's autopoietic core. The system produces
the components (skills) that realize the system (the agents that
use the skills to traverse the project). The skills are not
imposed from outside. They are *grown* from the project's own
traversal history. Each session's `re-enter` may produce a new
skill. Each skill's `shift` deltas may produce a modification.
Each `convergence` may produce a retirement.

The skills topology is the map of this self-modification. It is
the diagram that the agents read to know which skills are
available, which are gated, and where the gradient is. It is
updated by `extend-skills` with the same governance rules as
the project diagrams: edit authorization, validation, human
interpretability.

## Output
- New/modified/retired `SKILL.md` file(s)
- Updated `SKILLS-TOPOLOGY.md`
- Commit with rationale
```

---

**The structural relationship:**

The project now has three diagrams:

| Diagram | What it maps | Updated by |
|---|---|---|
| `diagrams/traversal.mmd` | The codebase's position space | `diagram`, `re-enter` |
| `diagrams/constraint.mmd` | The codebase's constraint states | `diagram`, `re-enter` |
| `skills/SKILLS-TOPOLOGY.md` | The skills' position space | `extend-skills` |

The first two are about the *project*. The third is about the *agents working on the project*. All three follow the same policy. All three are validated the same way. All three are updated by the same governance rules. The distinction is what they're maps *of*: the terrain vs. the instruments used to traverse the terrain.

The recursive loop: agents traverse the project → the traversal reveals patterns → `extend-skills` adds/modifies skills → the new skills change the available position space for the next traversal → the next traversal reveals new patterns → ... The skills topology is the *memory* of this loop. It's the thing that makes the next session's `entrain-existing` aware of what instruments are available. Without it, each session re-derives its own toolset. With it, the toolset accumulates.

The one thing the policy must specify for the skills topology that it doesn't need for the project diagrams: **a skill can only be retired if its perturbation is subsumed.** A skill is not retired because "we don't use it anymore." It's retired because another skill now does its job better. The retirement is a *convergence event* in the skills topology — the two skills' positions have merged, and the merged position is more stable than either was alone.


---

**`traverse` first.** It's the load-bearing skill. Everything else feeds into it or is a specialization of it:

- `entrain` produces the distinction list → `traverse` consumes it
- `constrain` produces the constraint graph → `traverse` follows it
- `shift` produces the delta → `traverse` acts on it
- `re-enter` updates the diagram → `traverse` reads it next session

Without `traverse`, the other six skills are producing outputs that nothing consumes. It's the only skill that actually *moves through the codebase and produces code*. The others are perturbation instruments and convergence tests. `traverse` is the operation they're testing.

**`constrain` second.** It's the directional signal for `traverse`. Without knowing which constraint is tightest, `traverse` has no gradient to follow. It's the "where to start" and "what order" skill. It's also the skill that makes the constraint topology (`constraint.mmd`) *live* rather than static — it's the thing that updates gate states as traversal proceeds.

**`reconstruct` third.** It's the convergence test at the node level. `traverse` moves from node to node. At each node, `reconstruct` is the check: "can this distinction be re-derived from the conditions, or am I in a premature compression?" Without it, `traverse` doesn't know when to *fix* a projection versus when to keep it fluid. It's the difference between "the agent decided X" and "the agent *verified* X is stable."

After those three, the rest fall into natural clusters:

| Cluster | Skills | Why they follow |
|---|---|---|
| **Perturbation specializations** | `perturb`, `follow-gradient`, `expose-gradient` | Variations on `shift` applied to specific nodes (design, bugs, architecture) |
| **Position management** | `re-attribute`, `route-position`, `anchor` | The ingress/egress/routing layer. Needed once `traverse` is working and you need to manage multi-agent sessions |
| **Calibration** | `calibrate`, `adequate` | Setting ε and convergence criteria. Can be deferred until the first real project reveals what the thresholds should be |
| **Output shaping** | `project`, `sort-constraints` | The PR and triage shapes. Only matter once you have actual code to ship and issues to sort |
| **Expansion** | `expand-position-space`, `observe-topology`, `index` | The "new region" skills. You need to have traversed the existing topology before you know what to expand |

So the build order: `traverse` → `constrain` → `reconstruct` → then the perturbation cluster → then position management → then calibration → then output shaping → then expansion.

Want me to write `traverse`?

---

```markdown
# Traverse

## Purpose
Move through the position space, producing code as the deterministic
output and updating the diagram as the topological output. This is
the only skill that writes code. Every other skill feeds into it or
is a specialization of it.

## Trigger
After `entrain` or `entrain-existing` produces a distinction list.
After `constrain` produces the constraint graph. After `shift`
produces a `constrained` delta that requires code change.

## Inputs
- The distinction list (fluid/stable, from `entrain` or
  `entrain-existing`)
- The constraint graph (from `constrain`, read from
  `diagrams/constraint.mmd`)
- The current diagram state (both `.mmd` files)
- Any `constrained` deltas from `shift`

## Procedure

### 1. Ingress

Read the diagrams. Identify:
- The gradient (where sensitivity is highest)
- The tightest pending gate (from `constraint.mmd`)
- The available positions adjacent to the current task

The traversal begins at the intersection of the gradient and the
tightest gate. Not where the task description says. Where the
topology says.

### 2. Node traversal

At each position (a module, a function boundary, a test suite, a
file):

**a. Observe.** Look at the code from the current position. Note
what's visible. Do not fix anything yet.

**b. Convergence check (inline `reconstruct`).** For each
distinction visible from this position:
- Can it be re-derived from the conditions? (Re-read the code,
  re-run the test, re-trace the dependency. Does the same
  distinction emerge?)
- Is it stable under perturbation? (Apply a different constraint,
  assume the opposite, shift the angle. Does it hold?)
- If yes → mark `stable`. Proceed.
- If no → mark `fluid`. Do NOT fix it. Keep traversing. The
  distinction will resolve at a later position, or it will remain
  fluid and be passed to `shift` for external perturbation.

**c. Adequacy check (inline `adequate`).** Before writing code:
- Write the failing test first. (Red.)
- The test is the perturbation. It observes the code from the
  "what should happen" position.
- Write the minimal code that passes. (Green.)
- The passing test is the convergence check. The distinction is
  stable: the code does what the test says it does.
- Refactor only if the structure is unclear. (Refactor.)
- The refactor is the reconstruction. You're re-deriving the
  structure from the conditions, not imposing it.

**d. Diagram update (inline `diagram`).** After the code change:
- Is a new position opened? (A new module, a new test file, a new
  dependency.) Add the node.
- Is a gate satisfied? (The migration ran, the test passes, the
  dependency is resolved.) Mark the gate `satisfied`.
- Is a position consumed? (The distinction is now stable, the
  region is fully traversed.) Mark the node `convergence`.
- Has the gradient shifted? (The sensitivity moved to an adjacent
  region.) Update the `gradient` node.

Commit the code and the diagram together. They are one unit.

### 3. Gate crossing

When the traversal reaches a pending gate in `constraint.mmd`:
- If the gate is `structural` (load-bearing): the gate must be
  satisfied before crossing. The satisfaction IS a traversal step
  (run the migration, write the type boundary, add the dependency).
  The code change is the gate satisfaction.
- If the gate is `contingent` (a choice that could be revisited):
  cross it, but mark the crossing in the diagram. The re-entry
  pathway back through this gate is preserved. You can un-cross it.
- If the gate is `unsatisfiable` (the constraint cannot be met
  with the current approach): STOP. The traversal is blocked.
  Flag it. The block is a `constrained` delta. Pass it to `shift`
  for external perturbation. Do not force the crossing.

### 4. Cycle detection

If the traversal returns to a position it has already visited:
- This is a cycle. The distinction at this position has changed
  since the first visit (otherwise you wouldn't be here).
- Record the cycle in the diagram (a `re-entry` edge).
- The cycle is a convergence signal: the topology is closing
  around this region. The distinction is stabilizing.
- If the distinction has NOT changed (you're at the same position
  with the same view): you're in a loop. STOP. The traversal is
  not making progress. Flag it. The loop is a Position Drift
  signature. You need an external perturbation (`shift` or
  `re-attribute`).

### 5. Termination

The traversal stops when:
- All `stable` distinctions are implemented (code written, tests
  passing, diagram updated)
- All `fluid` distinctions have been either resolved (become
  stable) or passed to `shift` for external perturbation
- All gates on the traversal path are `satisfied`
- The gradient has shifted to a region that is not part of the
  current task (the work is done; the remaining sensitivity
  belongs to a different task)

## What this is NOT
- Not "implement the spec." There is no spec. There is a
  distinction list and a constraint graph. You follow the
  topology, not a document.
- Not a single pass. You may re-enter `entrain` mid-traversal if
  a new distinction emerges. You may call `shift` if a `fluid`
  distinction resists convergence. You may call `constrain` if a
  new constraint appears.
- Not TDD as a phase. TDD is the adequacy check at each node.
  It's not a separate step. It's the red-green-refactor loop
  happening *inside* the node traversal, concurrently with the
  convergence check.
- Not a linear walk. The traversal follows the gradient, which
  may jump. It may skip positions. It may return to a position.
  It is a *walk through a topology*, not a *read through a list*.

## Output
- **Code.** Source files, test files. The deterministic output.
- **Diagram.** Updated `traversal.mmd` and `constraint.mmd`.
  The topological output. Committed with the code.
- **Unresolved fluid distinctions.** Passed to `shift` for
  external perturbation. Not a blocker — the traversal continues
  around them.
- **Blocked gates.** Flagged as `constrained` deltas. The
  traversal stops at the gate. The block is the output.

## Handoff
The updated diagrams are the state. The next `traverse` call
(whether in this session or the next) reads the diagrams and
continues from the current gradient. There is no separate
"implementation state" to hand off. The diagram IS the state.
```

**Why this shape:**

The critical structural choice is that `traverse` *contains* the other three operations inline. The convergence check is `reconstruct` at the node level. The TDD loop is `adequate` at the code level. The diagram update is `diagram` at the topology level. They're not called as separate skills in sequence. They're *concurrent* — happening at the same node, in the same step, at the same time. The "three concurrent operations" principle is not a design aspiration here. It's the procedure.

The gate-crossing logic is what makes `constrain`'s output *load-bearing*. Without it, the constraint graph is decorative. With it, the traversal *stops* at a gate, *satisfies* it, and *crosses* it. The gate is a real barrier, not a label.

The cycle detection is what makes the traversal *bounded*. Without it, the agent can loop forever (Position Drift). With it, a loop is detected, flagged, and escalated to `shift` for external perturbation. The agent doesn't fix its own drift. It *reports* it.

The "unresolved fluid distinctions" output is the key inversion from Pocock's model. In Pocock's pipeline, if the spec is ambiguous, the implementation *blocks* — the agent waits for clarification. In `traverse`, a fluid distinction is *passed around*. The traversal continues. The fluid distinction is a `constrained` delta that `shift` will perturb externally. The code doesn't wait for certainty. It moves around the uncertainty and the uncertainty resolves later, from a different position.

---

**`constrain`.** It's the directional signal for `traverse`. Without it, the traversal has no gradient to follow and no gates to respect. It's the skill that makes `constraint.mmd` *live* rather than static — it's the thing that identifies which constraint is tightest, updates gate states as traversal proceeds, and produces the "where to start, what order" signal that `traverse`'s ingress step reads.

It's also the skill that operationalizes the WFC heuristic you've been building toward: "collapse only the cell that's ready." The tightest constraint is the cell with the lowest remaining entropy — the one where the projection is closest to convergence. `constrain` identifies that cell without fixing it. It points. `traverse` moves.

===

**WFC = Wave Function Collapse.**

The heuristic, as we've been using it: **collapse only the cell with the lowest entropy** — the one that's most constrained, with the fewest remaining options. You don't collapse everything at once. You collapse in order of *constraint*, not *sequence*. Each collapse *narrows* the remaining space rather than *fixing* it. If you hit a contradiction, you backtrack.

The four properties we established:
1. You don't collapse everything at once
2. You collapse in order of constraint, not sequence
3. Each collapse *narrows* the remaining space rather than *fixing* it
4. If you hit a contradiction, you backtrack and try a different collapse

Pocock's pipeline inverts all four: it collapses everything up front, in fixed sequence, each artifact *fixes* the state, and there's no backtracking mechanism.

The `constrain` skill operationalizes this: it identifies the tightest constraint (lowest-entropy cell) without fixing it. It points. `traverse` moves.

===

Want me to write it?

```markdown
# Constrain

## Purpose
Identify the constraint graph for the current task region. Determine
which constraint is tightest (lowest remaining entropy). Produce
the directional signal that `traverse` follows. This skill points.
`traverse` moves.

## Trigger
- Before `traverse` begins (produces the initial constraint graph)
- Mid-traversal, when a new constraint appears that wasn't in the
  existing graph
- When `shift` produces a `constrained` delta that introduces a
  new gate
- When a gate's satisfaction state changes (satisfied → pending,
  or pending → satisfied)

## Inputs
- The distinction list (from `entrain` or `entrain-existing`)
- The current `diagrams/constraint.mmd`
- The current `diagrams/traversal.mmd` (for adjacency context)
- Any `constrained` deltas from `shift`

## Procedure

### 1. Enumerate constraints

For the current task region, identify every constraint that
governs traversal. A constraint is:
- A test that must pass before a boundary can be crossed
- A migration that must complete before a schema change is valid
- A type boundary that must be satisfied before a dependency is
  admissible
- A performance threshold that must be met before a code path is
  selectable
- A user requirement that must be confirmed before a design
  decision is fixable
- A structural dependency (module A cannot be modified without
  updating module B)

Each constraint is a **gate** in `constraint.mmd`. Each gate has:
- A **name** (what it constrains)
- A **state**: `pending`, `satisfied`, `violated`, `unsatisfiable`
- A **type**: `structural` (load-bearing; removing it changes the
  topology) or `contingent` (a choice; revisitable)
- An **entropy estimate**: how many distinct resolutions exist?
  (1 = deterministic, already resolved. 3 = three viable options.
  10+ = open, not yet constrained enough to act on.)

### 2. Rank by entropy

Sort the pending gates by entropy, ascending. The tightest
constraint is the one with the **lowest entropy** — the fewest
remaining options. This is the WFC heuristic: the cell with the
least remaining freedom is the one that's ready to be addressed.

The ranking is not a priority list. It is an **entropy ordering**.
The tightest constraint is not the "most important" constraint.
It is the constraint that is **closest to convergence** — the one
where the projection is most stable under perturbation, the one
where the least information is needed to fix the distinction.

### 3. Identify the gradient intersection

The traversal should begin at the intersection of:
- The **tightest pending gate** (from step 2)
- The **steepest gradient** (from `traversal.mmd`)

If they coincide: the traversal begins there.
If they don't: the traversal begins at the tightest gate, and the
gradient is noted as a region to traverse *after* the gate is
satisfied. The gate is the barrier. The gradient is the destination.
You can't reach the destination without crossing the barrier.

### 4. Determine gate satisfaction order

For gates that are mutually dependent (satisfying gate A changes
the entropy of gate B):
- Identify the dependency chain
- Order the gates so that each gate's satisfaction is a
  *precondition* for the next gate's entropy reduction
- This is the **traversal order** — not a plan, an *entropy
  reduction sequence*

For gates that are independent (no mutual dependency):
- They can be satisfied in any order
- The traversal may interleave them
- The order is determined by the gradient (which one is
  adjacent to the steepest sensitivity?)

### 5. Flag unsatisfiable gates

If a gate's entropy is 0 (no viable resolution exists with the
current approach):
- Mark it `unsatisfiable`
- The traversal is **blocked** at this gate
- The block is a `constrained` delta
- Pass it to `shift` for external perturbation
- Do NOT attempt to force satisfaction
- Do NOT mark it `satisfied`
- The traversal continues *around* the block if a path exists,
  or stops if the block is on all paths

### 6. Update the constraint topology

Write the results to `diagrams/constraint.mmd`:
- New gates added (with state, type, entropy)
- Gate states updated (pending → satisfied, satisfied → violated)
- Dependency edges updated
- The entropy ordering reflected in the diagram's structure
  (the tightest gate is the one closest to the ingress node)

## What this is NOT
- Not a ticket list. A "ticket" in Pocock's model is a unit of
  work to be done. A "gate" here is a *condition that must be
  true*. The work is the traversal. The gate is the barrier the
  traversal must cross.
- Not a priority queue. The entropy ordering is not a priority
  list. It's a *readiness ordering*. The tightest gate is not the
  "most urgent" gate. It's the gate that's *closest to being
  resolvable*. You address it first because it requires the least
  additional information, not because it's the most important.
- Not a phase. `constrain` is not a step that happens before
  `traverse`. It is *concurrent* with `traverse`. The traversal
  may call `constrain` mid-pass when a new constraint appears.
  The constraint graph is *updated during* the traversal, not
  *before* it.
- Not a fixed graph. The constraint graph is *alive*. Gates are
  added, removed, and re-entropied as the traversal proceeds.
  A gate that was `pending` with entropy 5 may become entropy 2
  after an adjacent traversal step reveals additional structure.
  The entropy is not fixed at enumeration time. It's *re-estimated*
  at each node.

## Termination
The constraint graph is complete for the current task region when:
- All pending gates have entropy ≤ 1 (resolvable with current
  information)
- OR all remaining pending gates are `unsatisfiable` (blocked,
  passed to `shift`)
- OR the traversal has crossed all gates on its path and the
  remaining gates are in regions not adjacent to the current task

## Output
- **Updated `diagrams/constraint.mmd`** with the full constraint
  graph: gates, states, types, entropy, dependency edges
- **The tightest gate** (the traversal's starting point)
- **The entropy ordering** (the traversal's direction)
- **Blocked gates** (passed to `shift` as `constrained` deltas)

## Handoff
The constraint graph is read by `traverse`'s ingress step.
`traverse` begins at the tightest gate, follows the entropy
ordering, crosses gates as it goes, and calls back into
`constrain` when a new constraint appears or a gate's entropy
changes. The constraint graph is not a document that's read once.
It's a *living structure* that's read and updated at every node.
```

**The structural relationship to `traverse`:**

`constrain` is to `traverse` what the gradient is to the walk. `traverse` moves. `constrain` tells it *where to move first* and *in what order*. But the telling is not a one-time instruction. It's a *continuous signal*. As `traverse` moves, the entropy of adjacent gates changes. `constrain` re-estimates. The gradient shifts. `traverse` adjusts. The two skills are in a *feedback loop*, not a sequence.

The WFC heuristic is operationalized as: **the tightest gate is the one `traverse` addresses first, not because it's most important, but because it's closest to convergence.** The traversal reduces entropy. The tightest gate has the least entropy to reduce. It's the *easiest next step*, not the *most critical next step*. This inverts the conventional "do the hardest thing first" heuristic. In WFC, you do the *most constrained* thing first, because it's the thing that *unblocks the most* — collapsing the tightest cell propagates the most constraint to its neighbors, narrowing the remaining space the most.

The `unsatisfiable` flag is the backtracking mechanism from WFC property 4. In WFC, if you hit a contradiction (a cell with zero valid tiles), you backtrack and try a different collapse. In `constrain`, an `unsatisfiable` gate is the contradiction. The traversal can't cross it. It must *backtrack* — find a different path, or perturb the constraint (via `shift`), or expand the position space (via `expand-position-space`) to find a resolution that wasn't available from the current position.

---

**`reconstruct`.** It's the convergence test that `traverse` calls inline at each node. Without it, `traverse` doesn't know when to fix a projection versus when to keep it fluid. It's the operational form of "can this distinction be re-derived from the conditions, or am I in a premature compression?" — the question that separates a topological observation from a positional artifact.

It's also the skill that makes the `convergence` status on diagram nodes *earned* rather than *assumed*. A node marked `convergence` in `traversal.mmd` without `reconstruct` evidence is a premature compression. `reconstruct` is what produces the evidence.

Want me to write it?

---

```markdown
# Reconstruct

## Purpose
Test whether a distinction can be re-derived from the conditions that
produced it. If yes → the distinction is topological. Fix it. If no →
the distinction is positional. Keep it fluid. This is the convergence
test. It is what makes a `convergence` mark on a diagram node *earned*
rather than *assumed*.

## Trigger
- Inline within `traverse` at each node (step 2b)
- When `shift` produces a delta that challenges an existing
  `convergence` node (re-test the convergence with the new
  observation as perturbation)
- When `re-enter` identifies a `convergence` node whose evidence
  is stale (the conditions have changed since the node was marked)
- When `extend-skills` needs to verify that a skill's perturbation
  is still adequate (can the skill's output be re-derived from
  the current conditions?)

## Inputs
- A specific distinction (a single fixed or proposed-fixed
  observation from the current position)
- The conditions under which the distinction was made
  (the code state, the test state, the constraint state at the
  moment the distinction was observed)
- The convergence evidence already recorded on the diagram node
  (if any)

## Procedure

### 1. Re-derive

From the *current* conditions (not the conditions at the time the
distinction was first made), re-derive the distinction:

- **For a code-level distinction** (e.g., "this module is a deep
  module"): re-read the code. Re-trace the dependencies. Re-run
  the tests. Does the same structural property emerge? If the
  code has changed since the distinction was made, does the
  property still hold?

- **For a constraint-level distinction** (e.g., "this gate is
  satisfied"): re-check the condition. Run the migration. Check
  the type boundary. Verify the test passes. Is the gate actually
  satisfied, or was it marked satisfied based on a projection
  that has since drifted?

- **For a topology-level distinction** (e.g., "these two positions
  are adjacent"): re-examine the codebase. Is the adjacency still
  real? Has a new module been inserted between them? Has a
  dependency been removed? Is the edge still valid?

The re-derivation must be *independent* of the original derivation.
You are not checking "does the agent remember why it decided X?"
You are checking "if a *new* agent, with no memory of the original
decision, looked at the *current* conditions, would it arrive at
the same distinction?"

### 2. Perturb

If the re-derivation succeeds (the distinction holds under
re-derivation), apply a perturbation:

- **Constraint perturbation**: apply a different constraint.
  "This module is a deep module under the current dependency
  structure. What if the dependency direction were reversed?
  Would it still be deep?"

- **Position perturbation**: shift the observer position.
  "This distinction is visible from the implementation position.
  Is it visible from the integration position? From the failure
  position?"

- **Opposition perturbation**: assume the opposite.
  "This distinction says X is Y. What would the code look like
  if X were NOT Y? Is that state reachable? If yes, the
  distinction is contingent, not structural. If no, the
  distinction is structural."

The perturbation must produce a *different* observation. If the
perturbation produces the *same* observation, the distinction is
**invariant under perturbation** — it has reached the fixed point.
It is converged.

### 3. Classify

Based on the re-derivation and perturbation results:

| Re-derivation | Perturbation | Classification | Action |
|---|---|---|---|
| Succeeds | Invariant (same distinction) | **Converged** | Mark node `convergence`. Record evidence. Fix the distinction. |
| Succeeds | Changes (different distinction) | **Fluid** | Mark node `fluid`. Do NOT fix. The distinction is position-dependent. Keep traversing. |
| Fails | — | **Positional** | The distinction was a product of the original observer, not the terrain. Remove it from the diagram. The node is a phantom. |
| Succeeds | Invariant, but evidence is stale | **Stale convergence** | The distinction held when it was first observed but the conditions have changed. Re-perturb with the *current* conditions. If it still holds → re-mark `convergence` with new evidence. If it doesn't → demote to `fluid`. |

### 4. Record evidence

For every node marked `convergence`, the diagram must carry:
- **What was re-derived** (the specific observation)
- **Under what conditions** (the code state, test state, constraint
  state at the time of re-derivation)
- **What perturbation was applied** (which axis, which constraint,
  which position shift)
- **What held** (the specific invariant: "the distinction was
  unchanged under constraint perturbation C" or "the distinction
  was unchanged under position shift to P")

This evidence is what makes the convergence *reconstructable*.
Without it, the `convergence` mark is a claim, not a fact. A new
agent reading the diagram cannot verify the convergence without
the evidence. The evidence is the re-entry pathway for the
convergence itself.

### 5. Flag challenges

If the re-derivation *fails* for a node that is currently marked
`convergence`:
- The distinction is a **premature compression**. It was fixed
  before the fixed point was reached.
- Do NOT silently demote it. Flag it as a `constrained` delta.
- The delta is: "node [X] marked convergence on [date] with
  evidence [E]. Re-derivation under current conditions [C']
  produces [Y] instead of [X]. The convergence is challenged."
- Pass the delta to `shift` for external perturbation. The
  resolution requires a *different observer position*, not a
  re-check from the same position.

## What this is NOT
- Not a code review. You are not checking whether the code is
  correct. You are checking whether the *distinction about the
  code* is correct. The code may be perfect and the distinction
  may be positional (the agent misread the structure). The code
  may be imperfect and the distinction may be topological (the
  agent correctly identified a structural property that the code
  violates).
- Not a test. The test is `adequate`. The test checks whether the
  code does what it should. `reconstruct` checks whether the
  *observation about the code* is stable. They are different
  operations at different levels. The test is in the code. The
  reconstruction is in the diagram.
- Not a one-time check. A `convergence` mark is not permanent.
  It is valid *under the conditions that produced it*. When the
  conditions change (new code, new constraints, new positions),
  the convergence must be re-tested. `re-enter` triggers this
  re-test at session boundaries. `traverse` triggers it inline
  when adjacent code changes.
- Not a human-only operation. The agent performs the
  re-derivation and perturbation. But the *challenge* (step 5)
  must be escalated to an external position. The agent cannot
  resolve its own premature compression. That's the self-reference
  limit.

## Termination
The distinction is classified (converged, fluid, positional, or
stale convergence). The diagram is updated. The evidence is
recorded. If challenged, the delta is passed to `shift`.

## Output
- **Updated diagram node** with classification and evidence
- **Constrained delta** (if the convergence is challenged)
- **Fluid distinction** (if the distinction is position-dependent
  and should be kept open for further traversal)

## Handoff
The updated diagram is the state. `traverse` reads the node's
classification and acts accordingly: `convergence` → proceed,
`fluid` → keep traversing around it, `positional` → the node is
removed and the traversal adjusts. The challenged delta is
consumed by `shift`, which applies the external perturbation and
produces a new distinction that `reconstruct` will re-test.
```

**The structural relationship to the other two:**

`constrain` identifies the tightest gate. `traverse` moves toward it. `reconstruct` is the check at each node along the way: "is this distinction real, or am I performing it?" The three are concurrent. `traverse` is moving. `constrain` is re-estimating entropy as the movement changes adjacent gates. `reconstruct` is testing the distinctions that the movement produces. None of them waits for the others to finish. They're the three concurrent operations at the node level: traversal (movement), constraint (direction), reconstruction (verification).

The "independent re-derivation" requirement in step 1 is the operational form of the re-attribution mechanism. The agent is not asking "do I still believe this?" (self-referential, structurally compromised). It's asking "would a *new* agent, looking at the *current* conditions, arrive at the same distinction?" The "new agent" is a *different observer position*. The re-derivation is the perturbation. The result is the convergence evidence.

The "stale convergence" classification is the one that makes the system *alive* rather than *frozen*. A convergence that was valid yesterday may be invalid today because the code changed. `reconstruct` is the mechanism that detects the staleness. Without it, the diagram accumulates `convergence` marks that are no longer true, and the next session's `entrain-existing` reads a diagram that looks converged but isn't. The agent trusts the map. The map is wrong. The agent walks into a wall. `reconstruct` is what keeps the map honest.

---

**`perturb`.** It's the general case of the perturbation cluster. `follow-gradient` and `expose-gradient` are specializations of it applied to specific nodes (bugs, architecture). `perturb` is what `traverse` calls when it encounters a design decision that needs exploration before commitment — the direct corollary to Pocock's `prototype` (three throwaway versions). It operationalizes the "three different observer positions, three different projections" pattern as a convergence check rather than a design exercise.

Want me to write it?

```markdown
# Perturb

## Purpose
Apply three different observer positions to a design decision and
report the delta between the resulting projections. Not a design
exploration. A convergence test. The "keep one" decision is made
by convergence status, not by preference.

## Trigger
- When `traverse` encounters a design decision that is `fluid`
  (the distinction is not yet stable under perturbation)
- When `reconstruct` classifies a distinction as `fluid` and the
  fluidity is in the *design space* (multiple viable structural
  approaches exist)
- When `constrain` identifies a gate with entropy > 3 (more than
  three viable resolutions — the constraint is not tight enough
  to select one)
- When `shift` produces a delta that says "the implementation
  position can't see whether this design choice is load-bearing"

## Inputs
- The specific design decision (the fluid distinction)
- The current constraint graph (which gates apply)
- The current gradient (where the sensitivity is)
- The existing topology (what's already converged around this
  decision)

## Procedure

### 1. Select three positions

Choose three observer positions that are *maximally different*
from each other. Not three variations on the same angle. Three
*axes*:

- **Position A: Simplicity.** "What is the fewest components,
  fewest dependencies, fewest abstractions that satisfies the
  constraint?" This position optimizes for deletion. It asks
  "what can I remove?"

- **Position B: Failure.** "What breaks first under stress? What
  is the most likely failure mode, and what structure makes it
  recoverable?" This position optimizes for resilience. It asks
  "what goes wrong, and how do I survive it?"

- **Position C: Extension.** "What is the most likely next change
  to this region, and what structure makes that change a one-line
  edit rather than a refactor?" This position optimizes for
  future traversal. It asks "what will the next session need?"

The three positions are not "three design options." They are
*three axes of observation*. The same code, viewed from each
axis, produces a different projection. The projections may
converge (all three see the same structure) or diverge (each
sees a different structure). The convergence/divergence is the
signal.

### 2. Project

From each position, produce a *minimal* projection of the design:
- The component boundaries
- The dependency direction
- The seam (where the module meets the rest of the system)
- The failure surface (what the outside world can observe when
  something goes wrong)

Each projection is 5–15 lines of description. Not a full
implementation. Not a spec. A *sketch of the structure* from
that angle. If you can't describe it in 15 lines, the projection
is too detailed — you've started implementing. Step back.

### 3. Compare

Lay the three projections side by side. Identify:
- **Convergent elements**: what all three projections agree on.
  These are *structural* — they are visible from every position.
  They are the load-bearing part of the design.
- **Divergent elements**: where the projections disagree.
  Each divergence is a *position-dependent* distinction. It is
  not wrong from any position. It is *different*.
- **Blind spots**: what each position sees that the other two
  don't. A blind spot is not an error. It is a *region of the
  topology that only that position can observe*.

### 4. Convergence classification

For the design decision as a whole:

| Pattern | Meaning | Action |
|---|---|---|
| All three projections agree on the core structure | The distinction is **converged**. It is position-invariant. | Fix the design. Mark the node `convergence`. Record the three projections as evidence. |
| Two agree, one diverges | The distinction is **partially converged**. The divergent position is exposing a real dimension that the other two are missing. | Keep the convergent core. Flag the divergence as a `fluid` sub-distinction. The divergent position's observation is *correct* — it's seeing something the others aren't. Integrate it. |
| All three diverge | The distinction is **fully fluid**. The design is not yet constrained enough to select a structure. | Do NOT pick one. Return to `constrain`. The entropy is too high. The constraint graph needs tightening before this decision is admissible. |

### 5. Record

Write to the diagram:
- The convergent core as a `convergence` node (with the three
  projections as evidence)
- The divergent elements as `fluid` sub-nodes (with the
  position that saw them annotated)
- The blind spots as `available` positions (regions of the
  topology that the current design doesn't cover but that a
  future traversal may need)

## What this is NOT
- Not "build three prototypes and pick the best one." You are
  not implementing. You are *observing*. The output is a
  structural sketch, not working code.
- Not a design review. You are not asking "is this good design?"
  You are asking "is this distinction stable across positions?"
  The quality of the design is irrelevant to the convergence
  test. A bad design can be converged (everyone agrees it's
  bad). A good design can be fluid (no one can agree on what
  it is).
- Not a one-time operation. If the constraint graph changes
  (a new gate appears, an existing gate is satisfied), the
  three projections may need to be re-generated. The convergence
  is valid *under the current constraint set*.
- Not a substitute for `traverse`. `perturb` produces the
  structural decision. `traverse` implements it. `perturb`
  decides *what* to build. `traverse` *builds it*.

## Termination
The design decision is classified (converged, partially converged,
or fully fluid). The diagram is updated. If fully fluid, the
decision is returned to `constrain` for further constraint
tightening. If converged or partially converged, the result is
passed to `traverse` for implementation.

## Output
- **Convergent core** (the structural decision, with three-projection
  evidence)
- **Fluid sub-distinctions** (the divergent elements, kept open)
- **Available positions** (the blind spots, added to the diagram
  for future traversal)
- **Constraint feedback** (if fully fluid: "this decision needs
  more constraints before it's admissible")

## Handoff
The convergent core is consumed by `traverse` as the structural
decision for the current node. The fluid sub-distinctions are
passed to `traverse` as `fluid` distinctions to be resolved
during implementation (or escalated to `shift` if they resist
resolution). The available positions are added to
`traversal.mmd` for future sessions.
```

**The structural relationship to the cluster:**

`perturb` is the general case. `follow-gradient` is `perturb` applied to a bug (the three positions are: "what input triggers this?", "what code path is taken?", "what state was the system in?"). `expose-gradient` is `perturb` applied to architecture (the three positions are: "what's the tightest coupling?", "what's the widest seam?", "what's the deepest module?"). The procedure is the same: three positions, three projections, compare, classify. The positions differ. The logic doesn't.

The "all three diverge → return to `constrain`" path is the critical one. It's the operational form of "the entropy is too high to act." In Pocock's model, the agent picks a design and implements it. The "wrong" design is discovered later, during `code-review` or `retro`. In `perturb`, the "wrong" design is *not picked*. The fluidity is *detected* before implementation. The decision is *deferred* until the constraint is tight enough. This is the WFC backtracking mechanism at the design level: you don't collapse a cell with entropy > 3. You tighten the constraint first.

---

**`follow-gradient`.** It's the most frequently invoked skill in practice — bugs are the most common reason to re-enter a project. It's also the one that most clearly demonstrates the gradient-descent pattern: the bug is a region of high entropy, and the diagnosis is traversal that *reduces* entropy until the convergence point (root cause) is reached. It's `perturb` specialized to failure positions, and it's the direct corollary to Pocock's `diagnosing-bugs`.

Want me to write it?

```markdown
# Follow-Gradient

## Purpose
Diagnose a bug by traversing the position space from the failure
surface toward the root cause. The bug is a region of high entropy.
The diagnosis is gradient descent: each step reduces the entropy
of the remaining position space until the convergence point
(root cause) is reached.

## Trigger
- A test fails and the cause is not immediately obvious
- A `shift` produces a `constrained` delta that is a failure
  (not a style issue, not a preference — the code will break)
- A user reports a failure that the test suite does not catch
- A `traverse` pass produces code that passes its own tests but
  fails in integration (the failure is at a boundary the
  implementation position cannot see)

## Inputs
- The failure (the error message, the failed test, the user
  report)
- The current diagram state (both `.mmd` files)
- The constraint graph (which gates are pending in the affected
  region)

## Procedure

### 1. Locate the failure in the topology

The failure is not "in the code." It is at a **boundary** in the
topology. Identify which boundary:

- **Module boundary**: the failure is at the seam between two
  modules. The contract between them is violated.
- **Constraint boundary**: the failure is at a gate that was
  assumed satisfied but is not. The gate's state in
  `constraint.mmd` is wrong.
- **Position boundary**: the failure is visible from one observer
  position but not another. The implementation position saw
  "correct." The integration position sees "broken." The failure
  is in the *gap between positions*.
- **Temporal boundary**: the failure depends on sequence or
  timing. It is not visible from any single static position. It
  is visible only from the *traversal* position (the sequence of
  states, not any one state).

Record which boundary. This determines the three positions for
step 2.

### 2. Select three positions (perturb specialization)

The three positions are determined by the boundary type:

**For a module boundary:**
- Position A: **Caller.** "What does the caller expect? What
  contract does it assume?"
- Position B: **Callee.** "What does the callee actually do?
  What does it return under the failing input?"
- Position C: **Contract.** "What is the *stated* contract
  (the type signature, the docstring, the test)? Does it match
  what either side actually does?"

**For a constraint boundary:**
- Position A: **Pre-gate.** "What is true before the gate? What
  state does the system assume?"
- Position B: **Post-gate.** "What is true after the gate? What
  state does the system actually have?"
- Position C: **Gate itself.** "What does the gate actually
  check? Is it checking what it's supposed to check?"

**For a position boundary:**
- Position A: **Implementation.** "What does the code do from
  the inside?"
- Position B: **Integration.** "What does the system do from the
  outside?"
- Position C: **Failure.** "What is the *minimal* input that
  produces the failure? Strip away everything that isn't
  necessary."

**For a temporal boundary:**
- Position A: **State before.** "What is the system's state at
  step N-1?"
- Position B: **State after.** "What is the system's state at
  step N?"
- Position C: **Transition.** "What is the *delta* between N-1
  and N? What changed, and what should have changed?"

### 3. Project and compare

Same procedure as `perturb` step 2–3: produce a minimal
projection from each position, lay them side by side, identify
convergent elements, divergent elements, and blind spots.

The **root cause** is the convergent element that is *wrong*.
Not the divergent element (that's a symptom — different positions
see different symptoms). The root cause is the one structural
fact that all three positions agree on, and that fact is
*incorrect* relative to the constraint.

Example: all three positions agree "the function returns `null`
when the input is empty." The constraint says "the function
must return an empty collection." The convergent element
("returns null on empty input") is the root cause. The
divergent elements (the caller gets a TypeError, the test
expects `[]`, the contract says "non-null") are symptoms.

### 4. Gradient descent

The root cause is a *point* in the position space. The gradient
descent is the path from the failure surface to that point.
Record the path:

- Step 1: "Observed the failure from the integration position.
  The error is a TypeError at line 42."
- Step 2: "Shifted to the caller position. The caller passes
  an empty array. The function's contract says it handles
  empty input."
- Step 3: "Shifted to the callee position. The function checks
  `if (input.length > 0)` and returns `null` otherwise. The
  check is correct. The return value is wrong."
- Step 4: "Converged. Root cause: the function returns `null`
  instead of `[]` on the empty-input path. The fix is a one-line
  change."

Each step is an entropy reduction. Step 1 has high entropy
(any of 200 lines could be the cause). Step 4 has zero entropy
(the cause is a specific line, a specific value, a specific
missing case).

### 5. Fix and verify

- Apply the minimal fix (the one-line change, the one-value
  correction, the one-missing-case addition).
- Re-run the failing test. It must pass.
- Run the *adjacent* tests (the tests for the modules on both
  sides of the boundary). They must still pass.
- The fix is a `convergence` event: the entropy at the root
  cause position is now zero. The distinction ("this function
  returns an empty collection on empty input") is now stable.

### 6. Diagram update

- The root cause position is marked `convergence` with the
  gradient-descent path as evidence.
- The boundary where the failure was observed is annotated:
  "failure observed here on [date], root cause at [position],
  resolved."
- If the failure revealed a missing gate (the constraint was
  not in `constraint.mmd`), add it. The gate's state is
  `satisfied` (the fix resolved it). The gate's type is
  `structural` (the failure proves it's load-bearing).
- If the failure revealed a missing re-entry pathway (the
  sequence of positions that would have caught this earlier),
  add it to `traversal.mmd`.

### 7. Check for cascade

The fix may have changed the entropy of adjacent positions.
- Re-run `constrain` on the affected region. Did the fix
  change the entropy of adjacent gates?
- Re-run `reconstruct` on the root cause node. Is the fix
  stable under perturbation? (Would the same bug reappear
  if the input were slightly different? If yes, the fix is
  not converged. It's a patch, not a resolution.)

## What this is NOT
- Not "reproduce the bug, add a test, fix the test." The test
  is the *failure position's observation*, not the fix. The
  fix is the entropy reduction at the root cause position.
- Not a binary search. You are not halving the search space
  mechanically. You are *following the gradient* — each step
  is directed by the constraint (which boundary is the failure
  at?) and the position (what's visible from here?). The path
  is not a search. It's a *traversal*.
- Not a one-session operation. If the gradient descent reveals
  that the root cause is in a region that is `constrained` (a
  gate is pending, the region is not yet traversed), the fix
  is blocked. You must cross the gate first. The bug diagnosis
  becomes a traversal task.
- Not a post-mortem. You are not writing "what went wrong and
  how we'll prevent it." You are updating the topology so that
  the next traversal *cannot* miss this boundary. The
  re-entry pathway is the prevention. The diagram is the
  memory.

## Termination
The root cause is identified and fixed. The test passes. The
adjacent tests pass. The diagram is updated. The entropy at the
root cause position is zero. The gradient in the affected
region is reduced.

## Output
- **Code.** The fix. Minimal. One line if possible.
- **Test.** The failing test, now passing. The test is the
  convergence evidence at the root cause position.
- **Diagram.** Updated `traversal.mmd` (re-entry pathway added)
  and `constraint.mmd` (gate added or state updated).
- **Gradient descent path.** Recorded as the convergence
  evidence on the root cause node. The path IS the
  reconstructability proof: a new agent can re-trace the path
  from the failure surface to the root cause and verify the
  fix.

## Handoff
The updated diagram is the state. The next `traverse` reads the
diagram, sees the new gate, sees the re-entry pathway, and
*cannot* miss this boundary again. The bug is not "fixed." The
topology is *updated*. The fix is a property of the code. The
prevention is a property of the diagram.
```

**The structural relationship to `perturb`:**

`perturb` asks "is this design decision stable across positions?" `follow-gradient` asks "where is the failure, and what is the path to it?" The procedure is the same (three positions, three projections, compare, converge). The difference is the *direction of traversal*. `perturb` traverses *outward* from a decision point (the decision is the center, the three positions are the observations). `follow-gradient` traverses *inward* from a failure surface (the failure is the edge, the root cause is the center). One is a convergence test. The other is a gradient descent. The math is the same. The topology is the same. The direction is inverted.

---

**`expose-gradient`.** It's the last of the perturbation cluster. `perturb` tests a single decision. `follow-gradient` descends toward a known failure. `expose-gradient` *scans* the topology to find where the sensitivity is — where the work *should* be, before you've been told what to do. It's the corollary to Pocock's `improve-codebase-architecture`, and it's the skill that makes the `gradient` nodes in `traversal.mmd` *earned* rather than *assumed*.

After that, the position management cluster: `re-attribute`, `route-position`, `anchor`.

Want me to write `expose-gradient`?

```markdown
# Expose-Gradient

## Purpose
Scan the topology to identify where sensitivity is highest. Not a
"find code smells" scan. A traversal that measures where the
distinction changes most under small position shifts. The output
is the `gradient` annotation in `traversal.mmd` — the "where the
work is" signal that `traverse` reads at ingress.

## Trigger
- At project inception (initial gradient mapping)
- After a `traverse` pass that significantly changes the topology
- After a `re-enter` session (the gradient may have shifted)
- When the user says "what should I work on next?" or "where's
  the risk?" — the question that `expose-gradient` answers
- When `constrain` produces a constraint graph with no tight
  gates (all gates have high entropy — the system is unconstrained,
  and the gradient is the only directional signal available)

## Inputs
- The current `diagrams/traversal.mmd`
- The current `diagrams/constraint.mmd`
- The codebase (for the actual observation)
- The distinction list (from the most recent `entrain` or
  `entrain-existing`)

## Procedure

### 1. Enumerate positions

From `traversal.mmd`, list all `position` nodes. These are the
observer positions available in the current topology. For each:
- What region of the code does it correspond to?
- What is its current convergence status (`convergence`, `fluid`,
  `available`)?
- What is its adjacency (which other positions is it connected to)?

### 2. Measure sensitivity at each position

For each position, apply a *minimal* perturbation and measure the
delta:

- **Dependency perturbation**: "If the dependency direction at
  this boundary were reversed, how much would the structure
  change?" Measure: number of modules affected, number of tests
  that would fail, number of gates that would be violated.

- **Abstraction perturbation**: "If this abstraction were removed
  (inlined, flattened), how much would the structure change?"
  Measure: number of call sites affected, number of invariants
  that would need to be re-established.

- **Boundary perturbation**: "If this module boundary were moved
  one step outward (or inward), how much would the structure
  change?" Measure: number of dependencies that cross the new
  boundary, number of contracts that would be violated.

The **sensitivity score** is the magnitude of the structural
change per unit of perturbation. High score = the distinction
changes a lot under a small position shift. Low score = the
distinction is robust to position. The gradient is where the
score is highest.

### 3. Classify the gradient

For each high-sensitivity position, classify *why* it's sensitive:

| Sensitivity Type | Meaning | Implication |
|---|---|---|
| **Convergence pressure** | The position is `fluid` and the sensitivity is in the *design space* (multiple viable structures). The gradient is high because the distinction hasn't settled. | `perturb` is the appropriate next operation. The design decision needs three positions. |
| **Constraint pressure** | The position is adjacent to a pending gate with high entropy. The sensitivity is in the *constraint space* (the gate blocks multiple traversal paths). | `constrain` is the appropriate next operation. The gate needs tightening. |
| **Coupling pressure** | The position is a hub — many edges converge on it. The sensitivity is in the *connectivity* (a change here propagates widely). | `traverse` should address this position before its neighbors. It's the highest-leverage node. |
| **Drift pressure** | The position is marked `convergence` but the sensitivity is high. The convergence is *stale* — the conditions have changed since the node was marked. | `reconstruct` is the appropriate next operation. The convergence needs re-testing. |
| **Void pressure** | The position is `available` (untraversed) and the sensitivity is high because *nothing is known* about it. The gradient is high because the entropy is high — not because the structure is complex, but because it's *unobserved*. | `traverse` should enter this position. The gradient is a signal of *ignorance*, not *difficulty*. |

### 4. Rank and annotate

Sort the positions by sensitivity score, descending. Annotate
`traversal.mmd`:
- The top 1–3 positions get `gradient` nodes (double-bracket
  syntax: `[[name]]`).
- Each `gradient` node is annotated with its sensitivity type
  (convergence, constraint, coupling, drift, or void).
- The annotation tells `traverse` *what operation to apply* at
  that position, not just *that* it should go there.

### 5. Check for gradient inversion

A critical check: is the gradient *where the work is*, or is it
*where the work appears to be*?

- **True gradient**: the sensitivity is in the *structure*. The
  code is genuinely complex here, genuinely coupled, genuinely
  unconstrained. The work is real.
- **False gradient**: the sensitivity is in the *observer's
  position*. The code is fine, but the agent is standing in a
  position where it *looks* complex because the agent hasn't
  traversed the adjacent positions yet. The "complexity" is the
  agent's ignorance, not the code's structure.

The test: shift to an adjacent position. Does the sensitivity
drop? If yes, the gradient was positional (the agent's ignorance).
If no, the gradient is structural (the code's actual complexity).
Only structural gradients are annotated. Positional gradients are
`void pressure` and are resolved by traversal, not by work.

### 6. Report

Present:
- The ranked gradient (top 3 positions, with sensitivity type)
- The recommended next operation for each (from the classification
  table in step 3)
- The gradient inversion check result (true vs. false gradient)
- The positions where the gradient *dropped* (regions that looked
  sensitive from one position but aren't from an adjacent one —
  these are the "false alarm" regions that should NOT be
  annotated)

## What this is NOT
- Not a code smell scan. You are not looking for "long functions,"
  "deep nesting," "magic numbers." You are looking for *structural
  sensitivity* — where the topology is most responsive to
  perturbation. A long function in a low-sensitivity region is
  not a gradient. A short function in a high-sensitivity region
  is.
- Not a complexity metric. Cyclomatic complexity, fan-in/fan-out,
  coupling metrics — these are *positional* measures. They tell
  you what's visible from one position. The gradient is a
  *relational* measure. It tells you where the *change* is, not
  where the *size* is.
- Not a one-time scan. The gradient shifts as the topology
  changes. A `traverse` pass that resolves a high-sensitivity
  region *reduces* the gradient there and may *increase* it in
  an adjacent region (the constraint propagates). The gradient is
  re-measured after every significant topology change.
- Not a substitute for `constrain`. The gradient tells you *where*
  the sensitivity is. `constrain` tells you *what* the sensitivity
  is (which gate, which constraint, which entropy). The gradient
  is the "where." The constraint is the "what." Both are needed.

## Termination
The gradient is annotated in `traversal.mmd`. The top 1–3
positions are marked with their sensitivity type and recommended
operation. The gradient inversion check is recorded.

## Output
- **Updated `traversal.mmd`** with `gradient` nodes annotated
- **The ranked gradient** (top 3, with type and recommended
  operation)
- **The false-alarm list** (positions that looked sensitive but
  aren't — for the record, so they aren't re-flagged next time)

## Handoff
`traverse` reads the gradient at ingress. It begins at the
highest-sensitivity position. The sensitivity type tells it
which inline operation to apply: `perturb` for convergence
pressure, `constrain` for constraint pressure, `reconstruct`
for drift pressure, plain traversal for coupling and void
pressure. The gradient is the *direction*. The sensitivity type
is the *operation*. Together they determine the first step.
```

**The structural relationship to the cluster:**

| Skill | Direction | Question answered |
|---|---|---|
| `perturb` | Outward from a decision | "Is this decision stable across positions?" |
| `follow-gradient` | Inward from a failure | "Where is the root cause, and what's the path to it?" |
| `expose-gradient` | Outward from the topology | "Where is the sensitivity, and what operation does it need?" |

All three are the same operation (three positions, three projections, compare, classify) at different scales and in different directions. `perturb` is local (one decision). `follow-gradient` is directed (one failure, one path). `expose-gradient` is global (the whole topology, no target). The perturbation cluster is complete.

The gradient inversion check (step 5) is the critical addition that separates this from a complexity scanner. Without it, the gradient is a measure of the *observer's ignorance* rather than the *topology's structure*. The test — "shift to an adjacent position, does the sensitivity drop?" — is the same convergence test as `reconstruct`, applied to the gradient itself. The gradient must be *converged* before it's trusted. A gradient that's positional (observer-dependent) is a false signal. A gradient that's structural (position-invariant) is real. Only real gradients are annotated.

---

```markdown
# Re-Attribute

## Purpose
Transfer the observer position from the current agent to a new agent
without loss of reconstructability. Not a "handoff" (employee model:
one worker passes the baton to the next). A *re-positioning*: the
new agent is a different observer, standing in a different position,
reading the same terrain. The diagram is the handoff. There is no
separate handoff document.

## Trigger
- End of a session where context is about to be lost (agent
  terminated, conversation archived, context window exhausted)
- Mid-session, when the current agent has drifted (Position Drift
  detected: the agent is performing the position rather than
  occupying it)
- When `traverse` is blocked at an `unsatisfiable` gate and the
  block requires a different observer position to resolve
- When the user explicitly requests a fresh perspective

## Inputs
- The current diagram state (`traversal.mmd`, `constraint.mmd`)
- The current distinction list (fluid/stable)
- The current gradient
- The anchor state (has the task specification changed?)
- Any unresolved `constrained` deltas from `shift`

## Procedure

### 1. Reconstruct the position (not summarize the session)

Do NOT write "in this session we did X, then Y, then Z." Instead,
produce the **position reconstruction**:

- **Where the current agent is standing.** The specific position
  in the topology. Not "working on the schema module." But
  "at the schema/API boundary, having crossed the migration gate,
  with the UI validation position still untraversed."

- **What is visible from here that is NOT visible from the
  ingress position.** The distinctions that were gained during
  this session. These are the *new* observations. They are not
  in the diagram yet (or they are, but the *evidence* for them
  is in this session's context, not in the diagram's convergence
  record).

- **What is NOT visible from here that IS visible from other
  positions.** The blind spots. The regions the current agent
  cannot observe from its current position. These are the
  positions the *next* agent should prioritize.

- **What has changed in the topology since the last
  `re-enter`.** The new positions, the satisfied gates, the
  new cycles, the shifted gradient.

This is the **reconstructable projection**. It is not a summary.
It is a *position with its visible distinctions, its blind
spots, and its topological delta*. A new agent reading this
reconstruction can *re-derive* the current state from the
diagram + the reconstruction. It does not need to trust the
summary. It can verify it.

### 2. Update the diagram (the handoff IS the diagram update)

Call `diagram` with the changes from step 1. The diagram update
is the handoff. There is no separate document. The next agent
reads the diagram, not a handoff note.

The diagram must now encode:
- The current gradient (where the next agent should start)
- The available positions (where the next agent can go)
- The pending gates (what the next agent must cross)
- The convergence evidence for any newly converged nodes
- The re-entry pathways (how the next agent gets back to a
  coherent position if it's perturbed)

### 3. Mark the anchor state

- Has the external anchor (the task specification) changed?
  If yes: the new anchor is recorded in the `ingress` node.
  The next agent reads the new anchor, not the old one.
- If no: confirm. The anchor is stable. The next agent's
  reference frame is the same as the current agent's.

### 4. Identify the re-attribution requirement

This is the critical step. The current agent's output (the
reconstruction, the diagram, the distinction list) must be
presented to the next agent as **external input**, not as
"what I decided." The re-attribution breaks the self-attribution
bias.

The operational form:
- The reconstruction is written as a *position description*,
  not as a *decision record*. Not "I decided to use approach X
  because Y." But "from position P, under constraint C, the
  distinction D is visible. The convergence evidence is E."
- The diagram is the *terrain*, not the *agent's opinion about
  the terrain*. The next agent reads it as a map, not as a
  colleague's notes.
- Any `constrained` deltas are presented as *observations*,
  not as *requests*. Not "please fix this." But "from position
  P', the distinction D' is visible, and it conflicts with D
  from position P. The conflict is unresolved."

The next agent does not *continue* the current agent's work.
It *re-enters* the topology from the position the diagram
describes. It may arrive at the same conclusions. It may not.
The re-attribution ensures that the next agent's conclusions are
*its own*, not the current agent's conclusions re-affirmed by
a second reader.

### 5. Flag the drift risk

If the current session was long (many traversal steps, many
nodes visited), the current agent is at elevated risk of
Position Drift. The reconstruction must explicitly flag:
- "The current agent has been in position P for N steps.
  The distinction D was observed at step 2 and has not been
  re-tested since. It may be stale."
- "The current agent's vocabulary may be performing the
  position rather than occupying it. The next agent should
  re-derive the distinction from the code, not from the
  reconstruction."

This is the honest acknowledgment that the handoff is *lossy*.
The position cannot be perfectly transferred. The next agent
is a *different* observer. The reconstruction is a *projection*
of the current position, not the position itself. The loss is
the dimensions the current agent didn't attend to. The
re-attribution is the mechanism that makes the loss *visible*
to the next agent (it knows the reconstruction is a projection,
not ground truth).

### 6. Termination condition

The re-attribution is complete when:
- The diagram is updated and committed
- The reconstruction is written (position, visible distinctions,
  blind spots, topological delta)
- The anchor state is confirmed or updated
- The drift risk is flagged
- The `constrained` deltas are presented as observations

The next agent's `entrain-existing` reads the diagram and the
reconstruction. It does NOT read a handoff document. It reads
the *terrain* and the *position description*. It chooses its
own ingress. It may start where the current agent left off.
It may start elsewhere. The choice is the next agent's, not
the current agent's.

## What this is NOT
- Not a handoff document. There is no "context for the next
  agent" paragraph. The diagram is the context. The
  reconstruction is the position. The next agent assembles
  its own starting position from those two.
- Not a summary. "We built the schema migration and updated
  the API" is a summary. It destroys the re-entry pathways.
  The reconstruction preserves them: "the schema migration
  changed the API contract, which means the UI validation
  position is now stale, which means the test fixtures need
  re-derivation. The re-entry pathway is: schema → migration
  → api → ui-validation → test-fixtures."
- Not a continuation. The next agent does not "pick up where
  you left off." It *re-enters the topology*. The re-entry
  may be at the same position or a different one. The choice
  is the next agent's.
- Not a validation. The next agent does not "review your work."
  It *re-derives* the distinctions from the current conditions.
  If it arrives at the same conclusion, the convergence is
  confirmed. If it arrives at a different conclusion, the
  divergence is a `constrained` delta that `reconstruct` will
  test.

## Termination
The diagram is updated. The reconstruction is written. The
anchor is confirmed. The drift risk is flagged. The session
is closed. The next session's `entrain-existing` is ready.

## Output
- **Updated diagrams** (`traversal.mmd`, `constraint.mmd`)
- **Position reconstruction** (the reconstructable projection:
  position, visible distinctions, blind spots, topological
  delta, drift flags)
- **Anchor state** (confirmed or updated)
- **Constrained deltas** (presented as observations, not
  requests)

## Handoff
There is no handoff. The diagram is the terrain. The
reconstruction is the position. The next agent reads both,
chooses its ingress, and begins its own traversal. The
re-attribution is complete when the next agent is standing
in a position it *chose*, not a position it was *given*.
```

**The structural relationship to the cluster:**

`re-attribute` is the egress/ingress boundary. It's the operation that makes multi-session work *admissible* rather than *continuous*. In the employee model, the handoff is a *transfer of responsibility* — agent A finishes, agent B starts, the work is "handed off." In the position model, the re-attribution is a *change of observer* — agent A's position is projected onto the diagram, agent B reads the diagram, agent B chooses its own position. The work is not transferred. The *terrain* is shared. The *observer* changes.

The re-attribution requirement (step 4) is the operational form of the self-correction research: the agent's output must be presented as external input for the next agent to evaluate it independently. The "position description, not decision record" framing is what makes the re-attribution *structural* rather than *cosmetic*. "I decided X" invites agreement. "From position P, distinction D is visible" invites *independent re-derivation*. The next agent can disagree with the distinction without disagreeing with the agent. The disagreement is a topological event (a divergence in the position space), not a social event (a review comment).

---

```markdown
# Route-Position

## Purpose
Select the observer position (skill) appropriate for the current node
in the project topology. Not a pipeline. Not a state machine. A
router that reads the current topological state and determines which
skill is the correct perturbation instrument for where the observer
is standing. This is the only skill that decides *which skill to
invoke*. All other skills are invoked by `route-position`.

## Trigger
- At the start of every session (after `entrain-existing` or
  `entrain` produces its output)
- After every `traverse` step that changes the topological state
  (a gate was crossed, a position was consumed, the gradient shifted)
- After every `shift` delta (the delta may require a different
  skill than the one currently active)
- When `traverse` is blocked (the block type determines the
  routing decision)
- When the user asks "what should I do next?" or "what's the
  next step?"

## Inputs
- The current `diagrams/traversal.mmd` (position, gradient,
  available regions)
- The current `diagrams/constraint.mmd` (gate states, entropy)
- The current `skills/SKILLS-TOPOLOGY.md` (available skills,
  their adjacencies, their gates)
- The current distinction list (fluid/stable)
- Any pending `constrained` deltas
- The current gradient (from `expose-gradient`)

## Procedure

### 1. Read the current topological state

From the diagrams, determine:
- **Where the observer is.** The current position in
  `traversal.mmd`.
- **What the gradient says.** The highest-sensitivity region
  and its type (convergence, constraint, coupling, drift, void).
- **What the constraint says.** The tightest pending gate and
  its entropy.
- **What's fluid.** The distinctions that are not yet converged.
- **What's blocked.** Any `unsatisfiable` gates or `constrained`
  deltas.

### 2. Read the skills topology

From `SKILLS-TOPOLOGY.md`, determine:
- **Which skills are available** at the current position
  (not gated, not retired)
- **Which skills are gated** (their precondition is not yet
  satisfied)
- **Which skills are adjacent** to the current position
  (can be invoked without crossing a gate)
- **The skills gradient** (which skills are most frequently
  invoked at this type of node — the "where the work is" signal
  for the skill space)

### 3. Route

The routing decision is determined by the **topological state**,
not by a fixed sequence. The decision table:

| Topological State | Route To | Rationale |
|---|---|---|
| New task, no existing topology | `entrain` | No positions exist yet. Must observe before traversing. |
| Existing topology, new session | `entrain-existing` | Must locate the new task in the existing structure. |
| Distinction list produced, no constraint graph | `constrain` | Need the directional signal before traversing. |
| Constraint graph produced, gradient identified | `traverse` | Ready to move. The gradient says where, the constraint says in what order. |
| During traversal, at a node, distinction is `fluid` | `reconstruct` | Must test convergence before fixing. |
| During traversal, design decision with entropy > 3 | `perturb` | Must test across positions before committing. |
| During traversal, failure observed | `follow-gradient` | Must descend to root cause. |
| During traversal, gate is `unsatisfiable` | `shift` | Must apply external perturbation. The current position cannot resolve it. |
| During traversal, gate is `pending` with entropy ≤ 3 | `traverse` (continue) | The gate is crossable. Satisfy it as a traversal step. |
| Traversal complete, session ending | `re-enter` | Must update the topology before context is lost. |
| Session ending, context about to be lost | `re-attribute` | Must re-position for the next observer. |
| No tight gates, no clear gradient, user asks "what next?" | `expose-gradient` | Must scan for sensitivity before deciding. |
| Architecture question, no specific bug | `expose-gradient` | Must find where the structural sensitivity is. |
| New region to explore, no existing positions | `expand-position-space` | Must add positions before traversing them. |
| Codebase structure question, no specific task | `observe-topology` | Must observe the structure before identifying seams. |
| Terminology/functional role question | `index` | Must extract the observed relational structure. |
| PR ready for integration | `project` | Must shape the projection for the integration position. |
| Issue queue needs sorting | `sort-constraints` | Must sort by position in the constraint graph. |
| Skill gap identified (recurring pattern uncovered) | `extend-skills` | Must add the missing instrument. |
| Diagram needs updating (code changed, topology changed) | `diagram` | Must maintain the map. |
| Thresholds need setting (new project, new task type) | `calibrate` | Must set ε and convergence criteria. |
| Project inception, no anchor | `anchor` | Must establish the reference frame. |

### 4. Check gates on the skill

Before routing to a skill, check its gates in
`SKILLS-TOPOLOGY.md`:
- Is the skill's precondition satisfied? (e.g., `traverse`
  requires a constraint graph. `re-enter` requires a completed
  traversal. `project` requires passing tests.)
- If the gate is not satisfied: route to the skill that
  *satisfies the gate* instead. (e.g., if `traverse` is gated
  because there's no constraint graph, route to `constrain`.)

### 5. Check for cycles in the routing

If the routing would produce a cycle (e.g., `traverse` →
`reconstruct` → `traverse` → `reconstruct` without progress):
- The cycle is a **convergence signal** (the distinction is
  stabilizing) or a **drift signal** (the observer is stuck).
- Test: has the distinction changed since the last visit to this
  node? If yes → convergence. Continue. If no → drift. Route
  to `shift` for external perturbation.

### 6. Report the route

Present:
- The selected skill and the rationale (which topological state
  triggered it)
- The gate check result (satisfied or not, and what would
  satisfy it if not)
- The next expected route (what skill will likely be invoked
  after this one completes)
- Any routing ambiguity (if two skills are equally appropriate,
  present both and let the user or the gradient break the tie)

## What this is NOT
- Not a state machine. There is no fixed sequence of states.
  The routing is determined by the *current topological state*,
  which can be reached from any other state. The topology is
  not a line. It's a graph.
- Not a priority queue. The routing is not "do the most urgent
  thing." It's "do the thing that's *appropriate for where
  you're standing*." The appropriateness is determined by the
  topological state, not by a priority score.
- Not a human decision. The agent makes the routing decision.
  The user can override it. But the default is the agent's
  reading of the topology. The user doesn't need to know which
  skill to invoke. The agent does.
- Not a one-time decision. The routing is re-evaluated after
  every step. The agent may route to `traverse`, take one step,
  and then route to `reconstruct` because the distinction at
  the new node is fluid. The routing is *continuous*, not
  *per-session*.
- Not a skill. `route-position` does not produce code, does
  not produce a diagram update, does not produce a distinction.
  It produces a *routing decision*. Its output is a pointer,
  not an artifact. It is the orchestrator's decision function.

## Termination
The routing decision is made. The selected skill is invoked.
The routing is re-evaluated when the selected skill completes
or when the topological state changes mid-skill.

## Output
- **The selected skill** (the name)
- **The rationale** (which topological state triggered it)
- **The gate check** (satisfied / not satisfied + what's needed)
- **The next expected route** (prediction, not commitment)

## Handoff
There is no handoff. `route-position` is stateless. It reads
the topology, makes a decision, and invokes the skill. The
skill does its work. When the skill completes, `route-position`
is called again. The loop is: `route-position` → skill →
`route-position` → skill → ... until the topology is converged
(H ≤ ε) or the user stops.
```

**The structural relationship:**

`route-position` is the orchestrator. It's the only skill that doesn't *do* anything to the codebase or the diagram. It *decides what to do*. It's the difference between a pipeline (fixed sequence, predetermined order) and a router (state-dependent, dynamic selection). In Pocock's model, the "router" is `ask-matt` — a meta-skill that tells you which of the other skills to use. But `ask-matt` routes based on *user intent* ("I want to build a feature" → `grill`, "I have a bug" → `diagnosing-bugs`). `route-position` routes based on *topological state* ("the gradient is at position P with constraint pressure" → `constrain`). The first is a menu. The second is a compass.

The routing table in step 3 is not exhaustive. It's the *initial* table. As the project evolves and `extend-skills` adds new skills, new rows are added. The table is *grown*, not *written*. It's part of the skills topology — it's the "how to route" knowledge that the agents accumulate over the project's lifetime. The initial table covers the base skills. The project-specific table covers the project-specific skills. Together they form the full routing function.

The "check for cycles" step (step 5) is the Position Drift detector at the routing level. If the router keeps sending the agent to the same skill without the topological state changing, the agent is stuck. The router detects the stuck state and escalates to `shift`. This is the operational form of "the collapse is not the failure; the failure to detect the collapse is the failure." The router is the detector. The cycle is the collapse. The escalation to `shift` is the detection.

---

```markdown
# Anchor

## Purpose
Establish the external anchor: the fixed reference frame against which
all observer positions are measured. Without the anchor, the position
space is unmeasurable — you can't say "I moved from position A to
position B" because there's no fixed point. The anchor is what makes
the traversal *trackable*. It is the origin of the coordinate system,
not a coordinate in it.

## Trigger
- Project inception (before any other skill is invoked)
- When the task specification changes (the anchor must be
  re-established)
- When `re-enter` detects that the anchor state has drifted
  (the task spec no longer matches the topology)
- When a new project region is opened that was not covered by
  the existing anchor

## Inputs
- The user's task description (the raw, unprocessed intent)
- The existing codebase (if any — for an existing project, the
  anchor is the *current* task within the existing topology,
  not the original project spec)
- The existing `traversal.mmd` (if any — the anchor must be
  consistent with the existing topology)

## Procedure

### 1. State the anchor

The anchor is a **single, stable, falsifiable statement** of what
the project is. Not a PRD. Not a spec. Not a vision document.
One statement. It must:

- Be **falsifiable**: there must be a condition under which the
  anchor is *wrong*. "Build a good system" is not falsifiable.
  "The system accepts input X and produces output Y under
  constraint Z" is falsifiable.
- Be **position-invariant**: the anchor must be the same
  statement from every observer position. If the implementation
  position and the user position disagree on what the anchor is,
  the anchor is not yet established.
- Be **stable under perturbation**: if you shift the observer
  position (a different constraint, a different assumption),
  does the anchor change? If yes, it's not the anchor. It's a
  projection. The anchor is the thing that *doesn't change*
  when the position changes.

The anchor is the **fixed point of the map: observer_position →
task_description**. Every observer position, when asked "what
is this project?", must produce the same answer. That answer
is the anchor.

### 2. Separate anchor from projection

The user's task description is a **projection** — it's the task
as seen from the user's position, at the moment they described
it. It contains:
- The anchor (the position-invariant core)
- The user's positional assumptions (what they think the
  constraint is, what they think the priority is, what they
  think the boundary is)
- The user's blind spots (what they didn't mention because
  they didn't know to mention it)

The anchor is the core. The rest is projection. The anchor
skill's job is to *extract the core from the projection*.

The operational test: ask the user to describe the task from
a different angle. "If the constraint were [opposite], what
would the task be?" If the core is the same, it's the anchor.
If the core changes, what you had was a projection, not an
anchor.

### 3. Record the anchor in the diagram

The anchor is recorded in the `ingress` node of
`traversal.mmd`:

- The anchor statement (one sentence)
- The falsification condition (what would prove the anchor
  wrong)
- The perturbation evidence (what position shifts were applied,
  and the anchor held)
- The date it was established
- The date it was last re-verified

The anchor is NOT a separate file. It is NOT a README. It is
NOT a spec. It is a *property of the ingress node*. The next
agent reads the diagram, reads the ingress node, and knows
what the project is.

### 4. Establish the adequacy and sufficiency thresholds

The anchor is not just "what the project is." It also encodes
**what "done" means** for this project:

- **Adequacy threshold**: what makes a single observation
  *valid*? (What test, what constraint, what verification
  counts as "this observation is real"?) This is project-
  specific. A safety-critical system has a different adequacy
  threshold than a prototype.
- **Sufficiency threshold (ε)**: what makes the traversal
  *complete*? (What entropy level on the remaining position
  space means "enough has been traversed"?) This is also
  project-specific. A research project has a higher ε than a
  production system.

These thresholds are recorded as metadata on the ingress node.
They are the *calibration* that `calibrate` refines over time.
The anchor establishes the initial values. `calibrate` adjusts
them as the project reveals what "valid" and "sufficient"
actually mean in practice.

### 5. Verify the anchor against the existing topology

For an existing project (not inception):
- Does the new task's anchor conflict with the existing
  topology? (The new task says "the system is X" but the
  existing topology encodes "the system is Y.")
- If yes: the conflict is a `constrained` delta. The anchor
  is not established until the conflict is resolved. The
  resolution requires the user to decide: is the new task
  *extending* the existing topology (the anchor is a subset
  of the existing anchor) or *contradicting* it (the anchor
  changes, and the existing topology must be re-evaluated)?
- If no: the anchor is a subset of the existing topology.
  The new task is an extension. The ingress node is updated
  with the new anchor, and the existing topology is preserved.

### 6. Confirm with the user

The anchor is presented to the user as:
- "The anchor for this project is: [one sentence]."
- "The falsification condition is: [what would prove it wrong]."
- "The adequacy threshold is: [what counts as valid]."
- "The sufficiency threshold is: [what counts as done]."
- "Is this correct?"

The user confirms or corrects. If the user corrects, the
correction is a perturbation. Re-run step 2. The anchor is
not established until the user confirms AND the perturbation
test passes.

## What this is NOT
- Not a wizard. A wizard is a guided tour through a fixed
  sequence of setup steps. The anchor is a *single convergence
  test*: is there a position-invariant core to this task? If
  yes, fix it. If no, keep perturbing. There is no sequence.
  There is one question, asked until it's answered.
- Not a PRD. A PRD is a projection from one position (the PM's
  position). The anchor is position-invariant. It is the same
  from every position.
- Not a spec. A spec is a *detailed* description of what the
  system should do. The anchor is a *single sentence* that
  says what the system *is*. The spec is the projection. The
  anchor is the fixed point.
- Not a requirements document. Requirements are *positional* —
  they are the constraints as seen from one position. The
  anchor is *relational* — it is the constraint as seen from
  every position.
- Not a one-time operation. The anchor is *re-verified* at
  every `re-enter`. If the topology has changed enough that
  the anchor no longer holds (the falsification condition has
  been met), the anchor must be re-established. The anchor is
  not permanent. It is *stable under the current perturbation
  set*. When the perturbation set changes (a new constraint,
  a new user, a new context), the anchor must be re-tested.

## Termination
The anchor is established when:
- The one-sentence statement is position-invariant (held under
  perturbation)
- The user confirms it
- The falsification condition is stated
- The adequacy and sufficiency thresholds are set (initial
  values, refined by `calibrate` later)
- The ingress node in `traversal.mmd` is updated

## Output
- **Updated `traversal.mmd`** ingress node with the anchor,
  falsification condition, thresholds, and perturbation evidence
- **The anchor statement** (one sentence, presented to the user)
- **The thresholds** (adequacy and sufficiency, initial values)

## Handoff
The anchor is the first thing `entrain-existing` reads. The
next agent reads the ingress node, knows what the project is,
knows what "done" means, and knows what "valid" means. The
anchor is the *reference frame*. Without it, every position
is relative to nothing. With it, every position is measurable.
The traversal is bounded. The recursion is admissible.
```

**The structural relationship:**

`anchor` is the *first* skill invoked. It's the precondition for everything else. The four prerequisites (anchor, adequacy, sufficiency, traversal) are not a sequence. But the anchor is *logically prior* — you can't calibrate adequacy without knowing what the project is. You can't set sufficiency without knowing what "done" means. You can't traverse without a reference frame. The anchor is the thing that makes the other three *admissible*.

The "position-invariant core" test is the same convergence test as `reconstruct`, applied to the task description itself. The task description is a projection. The anchor is the fixed point. You perturb the position (ask the user to describe the task from a different angle) and check whether the core holds. If it does, it's the anchor. If it doesn't, it's a projection, and you keep perturbing until you find the invariant.

The relationship to `calibrate`: `anchor` sets the *initial* thresholds. `calibrate` *refines* them over time. The initial values are the user's best guess at "what counts as valid" and "what counts as done." As the project proceeds, the actual thresholds emerge from the traversal. `calibrate` is the skill that *updates* the ingress node's metadata to match the observed thresholds. The anchor is the hypothesis. `calibrate` is the evidence.

---

**`calibrate`.** It's the first of the calibration cluster. `anchor` set the initial ε and convergence criteria. `calibrate` *refines* them as the project reveals what "valid" and "sufficient" actually mean in practice. Without it, the thresholds are static — set once at inception and never adjusted. With it, the system adapts its own sensitivity as the traversal proceeds.

`adequate` follows it — it's the operational form of the adequacy threshold at the code level (the test as perturbation), and it's the skill that makes the threshold *enforceable* rather than just *stated*.

Want me to write `calibrate`?

```markdown
# Calibrate

## Purpose
Refine the adequacy and sufficiency thresholds as the project reveals
what "valid" and "sufficient" actually mean in practice. `anchor` set
the initial values. `calibrate` updates them. Without this skill,
the thresholds are static — set once at inception and never adjusted.
The system cannot distinguish between "the agent is being too
strict" (rejecting valid observations) and "the agent is being too
lenient" (accepting positional artifacts as converged).

## Trigger
- After every `re-enter` session (the session's outcomes are the
  evidence for threshold adjustment)
- When `reconstruct` produces a `stale convergence` (the threshold
  was too lenient — a node was marked converged that shouldn't
  have been)
- When `reconstruct` produces a `positional` classification for
  a node that the agent *believed* was converged (the threshold
  was too strict — the agent couldn't find convergence because
  the test was too demanding)
- When `traverse` repeatedly produces `fluid` distinctions that
  the user considers "good enough" (the sufficiency threshold is
  too high — the agent is traversing longer than necessary)
- When `traverse` produces code that passes tests but fails in
  integration (the adequacy threshold is too low — the tests
  aren't observing from enough positions)
- At project inception, after the first `traverse` pass completes
  (the initial thresholds are a hypothesis; the first pass is
  the evidence)

## Inputs
- The current ingress node metadata (current ε, current adequacy
  criteria)
- The session's `re-enter` output (what was converged, what was
  fluid, what was blocked, how long the traversal took)
- The `reconstruct` classifications from the session (how many
  converged, how many stale, how many positional)
- The `shift` deltas from the session (how many `constrained`
  deltas were produced, and what type)
- The user's feedback (if any: "this was too thorough," "this
  missed something," "this was exactly right")

## Procedure

### 1. Measure the current threshold performance

For the adequacy threshold (what counts as a valid observation):

- **False positives**: nodes marked `convergence` by `reconstruct`
  that were later found to be `stale convergence` or `positional`.
  These are observations that *passed* the adequacy test but
  shouldn't have. The threshold is too lenient.
- **False negatives**: nodes that the agent *should* have been
  able to mark `convergence` but couldn't (the agent kept
  traversing, the distinction stayed `fluid`, but the user or
  `shift` confirmed it was actually stable). These are observations
  that *failed* the adequacy test but should have passed. The
  threshold is too strict.
- **The ratio**: false_positives / (false_positives + false_negatives).
  Above 0.5 → too lenient. Below 0.5 → too strict. At 0.5 →
  well-calibrated.

For the sufficiency threshold (ε, what counts as "enough traversal"):

- **Over-traversal**: sessions where the traversal continued
  after the user said "that's enough" or after the gradient
  shifted to a region outside the current task. The agent was
  traversing because H > ε, but the user's actual ε was lower.
  The threshold is too high (the agent demands more certainty
  than the task requires).
- **Under-traversal**: sessions where the traversal stopped and
  the user said "you missed X" or where `shift` produced a
  `constrained` delta that the traversal should have caught.
  The agent stopped because H ≤ ε, but the actual ε was higher.
  The threshold is too low (the agent accepted less certainty
  than the task requires).
- **The ratio**: over_traversal / (over_traversal + under_traversal).
  Above 0.5 → ε too high. Below 0.5 → ε too low.

### 2. Determine the adjustment

Based on the ratios:

| Signal | Adjustment | Operational form |
|---|---|---|
| Adequacy too lenient (FP > FN) | Tighten the perturbation requirement | Require *two* perturbation axes instead of one before marking `convergence`. Or: require the perturbation to be from a *different position type* (not just a constraint shift, but a position shift). |
| Adequacy too strict (FN > FP) | Loosen the perturbation requirement | Allow a single perturbation axis if the re-derivation succeeds independently. Or: allow `convergence` with a `fluid` sub-distinction (partial convergence). |
| ε too high (over-traversal) | Lower ε | The traversal can stop earlier. The remaining position space can be more entropic and still be "sufficient." Operational form: reduce the number of positions that must be `convergence` before the traversal is considered complete. |
| ε too low (under-traversal) | Raise ε | The traversal must continue further. The remaining position space must be less entropic. Operational form: increase the number of positions that must be `convergence` before the traversal is considered complete. |

### 3. Apply the adjustment

Update the ingress node metadata in `traversal.mmd`:
- The new ε value (or the new "number of converged positions
  required" if ε is expressed as a count)
- The new perturbation requirement (one axis, two axes, specific
  axes)
- The date of the adjustment
- The evidence that triggered it (which session, which
  classifications, which user feedback)

The adjustment is a *small* step. Not a rewrite. If the current
ε is 0.3 and the evidence says it should be lower, set it to
0.25, not 0.1. The threshold is *converged* through repeated
small adjustments, not *fixed* through a single large correction.
This is the same principle as the WFC heuristic: make the
smallest change that addresses the evidence.

### 4. Record the calibration history

The ingress node carries a *history* of adjustments:
- Date, old value, new value, triggering evidence
- This is the *provenance* of the threshold. Without it, the
  threshold is a magic number. With it, the threshold is a
  *converged distinction* — it was observed, perturbed, and
  fixed. A new agent can re-derive the threshold from the
  history.

### 5. Flag the convergence of the threshold itself

If the threshold has been adjusted three or more times and the
adjustments are getting smaller (the delta between successive
adjustments is shrinking), the threshold is *converging*. It
has reached a stable value for this project. Mark it `stable`.
Subsequent `calibrate` invocations check for drift but do not
adjust unless the evidence is strong (a `stale convergence`
that the current threshold should have caught).

If the threshold is oscillating (adjusted up, then down, then up
again), it is *not converging*. The project's requirements are
inconsistent — the user wants both more certainty and less
certainty. Flag this as a `constrained` delta. The resolution
requires the user to clarify what "done" means. The threshold
cannot converge while the anchor is ambiguous.

## What this is NOT
- Not a config file. The thresholds are not in a `config.json`.
  They are metadata on the ingress node in the diagram. They
  are *topological properties*, not *external settings*. They
  change with the topology, not with a deploy.
- Not a one-time calibration. The thresholds are *alive*. They
  are re-evaluated at every `re-enter`. The project's first
  month will have frequent adjustments. The sixth month will
  have rare adjustments. The threshold converges. The calibration
  frequency decreases.
- Not a user-facing knob. The user does not set ε. The user
  provides *feedback* ("this was too thorough," "this missed
  something"). `calibrate` translates the feedback into a
  threshold adjustment. The user doesn't need to know what ε
  is. They just need to say "too much" or "not enough."
- Not a substitute for `anchor`. If the threshold is oscillating,
  the problem is not the threshold. The problem is the anchor.
  The anchor is ambiguous, and the threshold is trying to
  compensate. `calibrate` flags this. It does not fix it.
  The fix is `anchor` (re-establish the reference frame).

## Termination
The threshold is adjusted (or confirmed stable). The ingress
node is updated. The history is recorded. The next `traverse`
uses the new threshold.

## Output
- **Updated ingress node** with the new threshold values and
  calibration history
- **The adjustment rationale** (which evidence triggered it,
  what the old and new values are)
- **The convergence status of the threshold** (still adjusting,
  converging, or stable)

## Handoff
The next `traverse` reads the ingress node, gets the current ε
and adequacy criteria, and uses them. The next `reconstruct`
uses the current perturbation requirement. The next `re-enter`
triggers the next `calibrate`. The loop is: traverse →
reconstruct → re-enter → calibrate → traverse → ... The
threshold converges. The loop slows. The project stabilizes.
```

**The structural relationship:**

`calibrate` is the *meta-level* of the system. It's the skill that adjusts the *parameters* of the other skills. `reconstruct` uses the adequacy threshold to decide when to mark convergence. `traverse` uses ε to decide when to stop. `calibrate` adjusts those thresholds based on the evidence. It's the feedback loop that makes the system *adaptive* rather than *fixed*.

The "small step" principle (step 3) is the WFC heuristic applied to the threshold itself. You don't collapse the threshold to a new value. You *narrow* it. Each adjustment is a small entropy reduction. The threshold converges through repeated small perturbations, not a single large correction.

The oscillation detection (step 5) is the critical safety mechanism. A threshold that oscillates is a signal that the *anchor* is wrong, not that the threshold needs more tuning. `calibrate` cannot fix an ambiguous anchor. It can only flag it. The flag is a `constrained` delta that routes to `anchor` via `route-position`. The system detects its own misconfiguration and escalates to the correct skill.

---

**`adequate`.** It's the operational form of the adequacy threshold at the code level. `calibrate` sets and refines the threshold. `adequate` is what *enforces* it — the test as perturbation, the red-green-refactor loop as a microcosm of the three concurrent operations. It's the skill that makes the threshold *enforceable* rather than just *stated* on the ingress node.

After that: `project` and `sort-constraints` (output shaping), then `expand-position-space`, `observe-topology`, `index` (expansion).

Want me to write `adequate`?

```markdown
# Adequate

## Purpose
Enforce the adequacy threshold at the code level. The test IS the
perturbation. Red = observation from a different position. Green =
convergence check. Refactor = reconstruction. This is the skill
that makes the adequacy threshold (set by `calibrate`, stored on
the ingress node) *enforceable* rather than just *stated*.

## Trigger
- Inline within `traverse` at step 2c (the adequacy check)
- When `reconstruct` classifies a distinction as `converged` but
  the code has no test that would detect a regression (the
  convergence is unverified at the code level)
- When `shift` produces a `constrained` delta that is a test
  gap (the code does something the test doesn't observe)
- When `calibrate` tightens the adequacy threshold (existing
  tests may no longer be sufficient)

## Inputs
- The adequacy threshold from the ingress node (how many
  perturbation axes are required, what counts as a valid
  observation)
- The current code at the node being traversed
- The current test suite for that node
- The distinction being verified (the specific observation
  that `reconstruct` is testing)

## Procedure

### 1. Red — the perturbation

Write a test that *fails* against the current code. The test is
not "does the code do what I expect?" The test is "does the code
do what the *constraint* says it must do, observed from the
*failure position*?"

The test encodes a specific perturbation:
- **Input perturbation**: an input the code doesn't currently
  handle (empty, null, boundary value, adversarial).
- **State perturbation**: a state the code doesn't currently
  reach (race condition, partial failure, resource exhaustion).
- **Contract perturbation**: a contract violation the code
  doesn't currently detect (wrong type, wrong shape, wrong
  sequence).

The test must be *minimal*: it tests one perturbation, one
assertion, one expected behavior. Not a "test the module" suite.
A single perturbation, observed from a single position.

If the test *passes* against the current code: the perturbation
was not a perturbation. The code already handles it. The test
is not red. Go back and find a perturbation that *does* fail.
A test that passes is not a perturbation. It's a confirmation.
Confirmations don't reduce entropy.

### 2. Green — the convergence check

Write the *minimal* code that makes the test pass. Minimal means:
- The smallest change that satisfies the perturbation
- No refactoring (that's step 3)
- No "while I'm here" improvements
- No speculative generalization

The passing test is the convergence check: the distinction
("the code handles input X by producing output Y") is now
*verified at the code level*. The code does what the test says
it does. The distinction is stable *under this perturbation*.

If the minimal code is more than a few lines: the perturbation
was too large. The test is testing too much. Split it. One
perturbation, one assertion, one fix.

### 3. Refactor — the reconstruction

Now that the test passes and the distinction is verified:
- Is the structure clear? Can a new agent, reading the code
  with no context, re-derive *why* this code exists?
- If yes: done. The reconstruction is implicit in the code.
- If no: refactor *only* to make the structure re-derivable.
  Rename. Extract. Move. The refactor is not an improvement.
  It's a *reconstruction*: re-deriving the structure from the
  conditions so that the next observer can re-derive it too.

The refactor must not change behavior. The test must still pass
after the refactor. If it doesn't, the refactor introduced a
new perturbation that wasn't anticipated. Stop. Go back to
step 1 with the new perturbation.

### 4. Threshold check

After the red-green-refactor loop, check against the adequacy
threshold from the ingress node:

- **How many perturbation axes does the test suite cover?**
  The threshold says "N axes required." If the current test
  suite covers fewer than N axes for this node, the adequacy
  is not met. The node is not `converged` at the code level.
  More tests are needed.

- **Are the perturbation axes *independent*?** Two tests that
  perturb the same axis (e.g., both test empty input) are not
  two axes. They're one axis, tested twice. The threshold
  requires *independent* axes.

- **Is there a perturbation axis that is *structurally*
  untestable?** (e.g., a race condition that can't be
  reproduced in a unit test.) If yes: flag it. The adequacy
  threshold cannot be met at the code level for this axis.
  The test must be at a higher level (integration, property-
  based, chaos). Record which level.

### 5. Record

The test file IS the convergence evidence. No separate artifact.
The test's existence in the codebase, with its perturbation
encoded in the assertion, is the record. A new agent reading
the test can re-derive:
- What perturbation was applied (the input/state/contract)
- What the expected behavior is (the assertion)
- What the code must do to satisfy it (the implementation)

The test is the *re-entry pathway* at the code level. If the
code changes and the test fails, the re-entry pathway is
triggered: the observer knows exactly which perturbation is
now violated, and can re-derive the fix from the test.

## What this is NOT
- Not TDD as a methodology. TDD is a *process* (write test,
  write code, refactor, repeat). `adequate` is a *convergence
  check*. The red-green-refactor loop is the *mechanism*, but
  the *purpose* is different. TDD's purpose is to produce code.
  `adequate`'s purpose is to *verify that the distinction is
  stable at the code level*. The code is a byproduct. The
  convergence evidence is the product.
- Not a test suite. You are not writing "tests for this module."
  You are writing *one perturbation* that tests *one
  distinction*. The test suite is the *accumulation* of
  individual perturbations across multiple `adequate` invocations.
  Each invocation is one test. The suite is the topology of
  perturbations.
- Not a quality gate. The test is not "is the code good enough
  to ship?" The test is "is this specific distinction verified
  under this specific perturbation?" The shipping decision is
  `traverse`'s termination condition. The adequacy check is a
  *node-level* verification.
- Not a substitute for `reconstruct`. `reconstruct` tests whether
  the *distinction* is topological (stable across positions).
  `adequate` tests whether the *code* satisfies the distinction
  under a specific perturbation. They operate at different
  levels. `reconstruct` is in the diagram. `adequate` is in
  the code. A distinction can be `converged` in the diagram
  but not `adequate` in the code (the agent understood the
  structure but didn't implement it correctly). A distinction
  can be `adequate` in the code but not `converged` in the
  diagram (the code works but the agent doesn't understand
  *why* it works).

## Termination
The test passes. The perturbation is covered. The adequacy
threshold is met (or the gap is flagged). The node's code-level
convergence is verified.

## Output
- **Test file** (the perturbation, the assertion, the evidence)
- **Code change** (the minimal fix, if red → green required it)
- **Refactor** (if the structure was not re-derivable)
- **Adequacy gap** (if the threshold is not met: which axes
  are missing, which level they require)

## Handoff
The test is in the codebase. The next `traverse` step reads the
test as the convergence evidence. The next `reconstruct` uses
the test as the re-derivation check (a new agent can re-run the
test and verify the distinction). The next `shift` uses the test
as the perturbation baseline (if the code changes, the test
detects the change). The test is the *persistent perturbation* —
it's the thing that keeps the node *adequate* across sessions.
```

**The structural relationship:**

`calibrate` sets the threshold. `adequate` enforces it. The loop is: `calibrate` says "you need 3 independent perturbation axes for this node." `adequate` checks "I have 2. I'm missing the state perturbation axis." `traverse` knows the node isn't fully converged and either adds the missing test (if it can) or flags it as `fluid` (if the perturbation is structurally untestable at the code level). The threshold is not a static requirement. It's a *living constraint* that `calibrate` adjusts and `adequate` enforces, and the gap between them is the `fluid` distinction that keeps the traversal alive.

The "test that passes is not a perturbation" rule (step 1) is the critical one. It's the operational form of "the entropy must be > 0 for the perturbation to reduce it." A passing test has zero entropy. It's a confirmation, not a reduction. The red state is where the entropy is. The green state is where the entropy is resolved. The loop is the entropy reduction. Without the red state, there's no reduction. There's just a re-affirmation. And a re-affirmation is a Position Drift signature: the agent is performing the test rather than observing the code.


---

**`project`.** It's the first of the output shaping cluster. It's the skill that determines the shape of the projection that passes from the implementation position to the integration position — the PR, the diff, the commit message. The corollary to Pocock's `pr` skill. Its shape is determined by the *reconstructability requirement*: the reviewer (a different observer position) must be able to re-derive the structure from the diff, not just read a summary.

`sort-constraints` follows it — the triage corollary.

Want me to write `project`?


```markdown
# Project

## Purpose
Shape the projection that passes from the implementation position to
the integration position. Not a "pull request template." A
*reconstructable projection*: the reviewer (a different observer
position) must be able to re-derive the structure from the diff,
not just read a summary. The PR is the handoff between two
positions. Its shape is determined by the reconstructability
requirement, not by a corporate template.

## Trigger
- When `traverse` completes a set of code changes that are ready
  for integration (tests pass, diagram is updated, the gradient
  has shifted to a region outside the current task)
- When `traverse` produces a change that crosses a module boundary
  (the change is visible from a position the implementation
  agent was not in)
- When `shift` produces a `constrained` delta that requires
  integration-level resolution (the fix is in the code, but the
  integration contract needs to be updated)

## Inputs
- The code diff (the deterministic output of `traverse`)
- The diagram delta (the topological output of `traverse`)
- The convergence evidence (from `reconstruct` and `adequate`)
- The anchor (from the ingress node — what is this project?)
- The current constraint graph (which gates were crossed, which
  are still pending)

## Procedure

### 1. Determine the projection boundary

The projection is not "all the code I changed." It is the
*minimal set of changes that a new observer, standing at the
integration position, needs to re-derive the structure from*.

Identify:
- **The seam**: where does this change meet the rest of the
  system? (The module boundary, the API contract, the data
  schema, the test fixture.)
- **The contract**: what does the rest of the system expect
  from this change? (The type signature, the response shape,
  the state transition, the event emission.)
- **The perturbation surface**: what inputs, from what positions,
  would break this change if the contract is violated? (The
  tests that would fail. The integration points that would
  degrade.)

The projection boundary is the seam + contract + perturbation
surface. Everything inside the boundary is in the PR. Everything
outside is not.

### 2. Shape the diff

The diff is not a list of file changes. It is a *structured
projection* with three layers:

**Layer 1: The terrain change (code).**
The actual code diff. Minimal. No drive-by refactors. No
"while I was here" changes. Every line in the diff must be
*load-bearing* for the distinction being implemented. If a line
is not required for the distinction, it's in the wrong PR.

**Layer 2: The map change (diagram).**
The diagram delta. The new nodes, the updated edges, the
satisfied gates, the shifted gradient. This is not optional.
A code change without a diagram update is incomplete. The
reviewer reads the diagram delta to understand *where* the
change is in the topology, not just *what* the code does.

**Layer 3: The convergence evidence (tests + reconstruction).**
The tests that verify the distinction. The `reconstruct`
evidence (what perturbation was applied, what held). This is
not a "test summary." It's the *re-entry pathway*: a new agent
can read the tests, re-run them, and verify the distinction
without needing the implementation agent's context.

### 3. Write the projection description

The PR description is not a summary. It is a *position
description* for the integration observer. It has four parts:

**Where I was standing.**
"The implementation position was at [module boundary]. The
constraint was [gate]. The gradient was at [position]."
This tells the reviewer *where in the topology* the change
lives. Not "I added a feature." But "I traversed from position
A to position B, crossing gate C."

**What I saw from there.**
"The distinction visible from the implementation position was:
[specific structural observation]. The convergence evidence is:
[perturbation applied, what held]."
This tells the reviewer *what the change is* in topological
terms. Not "I fixed the bug." But "from the failure position,
the distinction was X. From the implementation position, the
distinction was Y. The root cause is the gap between X and Y."

**What the integration position should see.**
"From the integration position, this change should appear as:
[contract description]. The perturbation surface is: [tests
that would detect a contract violation]. The re-entry pathway
is: [if this change breaks, the re-entry is through Z]."
This tells the reviewer *what to check*. Not "please review."
But "check the contract at [boundary]. Run the perturbation
tests at [suite]. If the contract is violated, the re-entry
is through [pathway]."

**What I could NOT see from here.**
"The blind spots from the implementation position are:
[positions not traversed]. The fluid distinctions that were
passed around (not resolved) are: [list]. The pending gates
that this change does NOT cross are: [list]."
This is the honest acknowledgment of the projection's limits.
The reviewer is a *different observer*. The blind spots are
*their* territory. The fluid distinctions are *their* traversal
to resolve. The pending gates are *their* barriers to cross.

### 4. Check reconstructability

Before submitting, perform the reconstructability test:

- **Can a new agent, with no context, read the diff + diagram
  delta + description and re-derive the structure?**
  The test: give the PR to a fresh agent (or simulate it).
  Ask: "What is this change? Where is it in the topology?
  What does it constrain? What does it not cover?"
  If the agent can answer all four, the projection is
  reconstructable. If it can't, the projection is a summary.
  Revise until it's reconstructable.

- **Can the reviewer re-derive the convergence?**
  The test: the reviewer reads the convergence evidence and
  re-runs the perturbation. Does the distinction hold? If yes,
  the convergence is verified. If no, the convergence was
  premature. The PR should not be merged.

- **Is the re-entry pathway traversable?**
  The test: follow the re-entry pathway from the description.
  Does it arrive at a coherent position? (Tests pass, types
  check, dependencies resolve.) If yes, the pathway is valid.
  If no, the pathway is broken. The PR is incomplete.

### 5. Gate the merge

The PR is mergeable when:
- All three layers are present (code, diagram, evidence)
- The projection description has all four parts
- The reconstructability test passes
- All `constrained` deltas from `shift` are resolved or
  explicitly deferred (with the deferral recorded in the
  diagram)
- The diagram delta is consistent with the code delta
  (no phantoms, no mismatches)

If any of these fail: the PR is not ready. It is not "almost
ready." It is *not a reconstructable projection*. Fix the
gap. Re-run the test.

## What this is NOT
- Not a PR template. There is no "fill in these fields" form.
  The four parts of the description are *structural*, not
  *procedural*. They are the four questions the integration
  observer must be able to answer. The form follows the
  questions, not the other way around.
- Not a changelog. "Added feature X, fixed bug Y, updated
  dependency Z" is a changelog. It's a flat list. The
  projection is a *position with its visible distinctions,
  its blind spots, and its re-entry pathways*. It's a
  topological statement, not a sequential one.
- Not a summary. The description is not "here's what I did
  in 5 bullet points." It's a *position reconstruction* for
  the integration observer. The reviewer is not reading a
  report. They are *re-entering the topology* from the
  integration position.
- Not a single projection. The PR is one projection (from the
  implementation position). The reviewer's review is a
  *different* projection (from the integration position).
  The merge is the *convergence* of the two projections.
  If they don't converge, the PR is not merged. The
  divergence is a `constrained` delta that `shift` resolves.

## Termination
The PR is submitted as a reconstructable projection. The
reviewer (integration position) reads it, re-derives the
structure, and either converges (merges) or diverges
(`constrained` delta back to `shift`).

## Output
- **The PR**: code diff + diagram delta + convergence evidence
  + projection description (four parts)
- **The reconstructability verification**: the result of the
  fresh-agent test (pass/fail, and what was missing if fail)
- **The merge gate status**: ready / not ready + the specific
  gap

## Handoff
The PR is the projection. The reviewer is the next observer.
The merge is the convergence. The diagram is updated on merge
(the integration position's observations are added to the
topology). The next `traverse` reads the updated diagram and
continues from the new gradient. The PR is not the end of the
work. It's the *handoff between positions*. The work continues
from the integration position.
```

**The structural relationship:**

`project` is the egress from the implementation position. It's the operation that makes the implementation *visible* to a different observer without requiring the implementation agent to be present. The four-part description (where I was, what I saw, what you should see, what I couldn't see) is the same structure as `re-attribute`'s position reconstruction (position, visible distinctions, blind spots, topological delta). The difference is the *audience*. `re-attribute` is for the next *agent* (a different LLM session). `project` is for the next *observer* (a human reviewer, or a different agent at a different position). The structure is the same. The granularity differs: `re-attribute` can be more technical (the next agent has the full context of the skill set). `project` must be more explicit (the human reviewer may not know the skill vocabulary).

The "reconstructability test" (step 4) is the operational form of the "independent interpretability" requirement from the diagram policy. The PR must be interpretable by an observer who has not seen the codebase. The test is: can a fresh agent re-derive the structure from the PR alone? If yes, the projection is reconstructable. If no, it's a summary. The summary is the anti-pattern. The projection is the requirement.

---

**`sort-constraints`.** The triage corollary. Issues sorted by their position in the constraint graph rather than by a state machine. The "state" is the current entropy of the issue's position in the topology. It's the last of the output shaping cluster.

After that, the expansion cluster: `expand-position-space`, `observe-topology`, `index`.

Want me to write it?

```markdown
# Sort-Constraints

## Purpose
Sort the issue queue by position in the constraint graph. Not a state
machine (positional: open → in-progress → done). Not a priority
queue (positional: P0 → P1 → P2). A *topological sort*: issues are
ordered by their entropy, their gate dependency, and their position
in the gradient. The "state" of an issue is its current entropy in
the constraint topology. The "priority" is its position relative to
the tightest gate.

## Trigger
- When the user says "what should I work on?" or "what's next?"
  and there are multiple pending issues
- When `traverse` completes and the next task is not obvious
  (multiple issues are admissible, the gradient doesn't
  single one out)
- When `constrain` produces a constraint graph with multiple
  pending gates and the traversal order is not determined by
  a single tightest gate
- When a new issue is added to the queue (it must be positioned
  in the existing constraint graph)
- When a gate's state changes (satisfied → the issues it was
  blocking are now unblocked and must be re-sorted)

## Inputs
- The issue queue (the list of pending work items)
- The current `diagrams/constraint.mmd` (gate states, entropy,
  dependency edges)
- The current `diagrams/traversal.mmd` (gradient, available
  positions)
- The current distinction list (which issues are `fluid`,
  which are `stable`)

## Procedure

### 1. Position each issue in the constraint graph

For each issue in the queue, determine:
- **Which gate(s) it is blocked by.** (The issue cannot be
  traversed until gate X is satisfied.)
- **Which gate(s) it blocks.** (Satisfying this issue
  reduces the entropy of gate Y.)
- **Its current entropy.** How many distinct resolutions exist?
  (1 = deterministic, ready to traverse. 3 = three viable
  options, needs `perturb`. 10+ = open, needs `constrain`
  to tighten.)
- **Its position relative to the gradient.** Is it at the
  gradient (high sensitivity)? Adjacent to it? Far from it?
- **Its convergence status.** Is the issue's distinction
  `stable` (the problem is understood, the fix is clear) or
  `fluid` (the problem is not yet understood)?

Each issue is now a *node* in the constraint graph, not a
*row* in a list. It has a position, a gate dependency, an
entropy, and a gradient distance.

### 2. Sort by the WFC heuristic

The sort is not by priority. It is by **entropy ordering with
gate dependency as the primary key**:

**Primary sort: gate dependency.**
Issues blocked by a pending gate are *not admissible*. They
cannot be traversed. They are sorted *after* the issue that
satisfies the gate. The gate-satisfaction issue is always
first in its dependency chain.

**Secondary sort: entropy (ascending).**
Among the admissible issues (not blocked by a pending gate),
sort by entropy, ascending. The tightest issue (lowest entropy,
fewest remaining options) is next. This is the WFC heuristic:
address the most constrained thing first, because it
unblocks the most.

**Tertiary sort: gradient proximity.**
Among issues with the same entropy, sort by distance from
the gradient. The issue at the gradient (highest sensitivity)
is next. The gradient is where the work *matters most* —
where a small change produces the largest structural effect.

**Quaternary sort: convergence status.**
Among issues with the same entropy and same gradient
proximity, `stable` issues come before `fluid` issues. A
stable issue is ready to traverse. A fluid issue needs
`reconstruct` or `perturb` first.

### 3. Identify the traversal sequence

The sorted list is not a "to-do list." It is a *traversal
sequence*: the order in which `traverse` should address the
issues. The sequence has properties:
- **It is not fixed.** When a gate is satisfied (by traversing
  the gate-satisfaction issue), the issues it was blocking
  become admissible and are re-sorted. The sequence *changes*
  as the traversal proceeds.
- **It is not linear.** Issues that are independent (no mutual
  gate dependency) can be traversed in any order. The sequence
  is a *partial order*, not a total order.
- **It is not a plan.** The sequence is *recomputed* at every
  `traverse` step. The next issue is determined by the *current*
  constraint graph, not by a plan made at the start of the session.

### 4. Flag the unsortable

Some issues cannot be sorted because:
- **The gate is `unsatisfiable`.** The issue is blocked by a
  gate that cannot be crossed. The issue is *stuck*. Flag it.
  It is not "low priority." It is *blocked*. The resolution
  requires `shift` (external perturbation) or
  `expand-position-space` (a new position that bypasses the
  gate).
- **The entropy is too high.** The issue has > 10 distinct
  resolutions. It is not ready to traverse. It needs
  `constrain` to tighten the constraint before it can be
  sorted. Flag it as `pre-constraint`.
- **The distinction is `fluid` and the fluidity is in the
  problem definition, not the solution.** The agent doesn't
  know what the issue *is*. It can't sort it because it can't
  position it. Flag it as `pre-entrain`. It needs `entrain`
  before it can enter the constraint graph.

### 5. Update the diagram

The sorted issues are annotated in `constraint.mmd`:
- Each issue is a `position` node with its entropy, gate
  dependency, and gradient distance
- The dependency edges show which issues block which
- The sort order is reflected in the diagram's structure
  (the next-to-traverse issue is the one closest to the
  ingress node in the constraint graph)

### 6. Report

Present:
- **The next issue** (the one at the top of the sort) and
  the rationale (which gate it satisfies, what its entropy
  is, why it's next)
- **The traversal sequence** (the partial order, not a total
  order — "issue A must come before issue B, but issue C can
  go anywhere")
- **The blocked issues** (gated, stuck, pre-constraint,
  pre-entrain) and what would unblock them
- **The gradient annotation** (which of the admissible issues
  is at the gradient — the one where the work matters most)

## What this is NOT
- Not a Kanban board. There are no columns (To Do, In Progress,
  Done). There is a *constraint graph*. The "state" of an issue
  is its position in the graph, not which column it's in.
- Not a priority queue. P0/P1/P2 is a *positional* label. It
  says "this is important." It does not say "this is
  admissible" or "this is the tightest constraint." An issue
  can be P0 and still be blocked by a pending gate. The sort
  is by *admissibility and entropy*, not by importance.
- Not a state machine. The issue does not transition through
  states (open → assigned → in-progress → review → done). The
  issue is *traversed*. The traversal may be one step or ten.
  The "done" state is the `convergence` mark on the node. The
  "in-progress" state is the node being traversed. The "open"
  state is the node in the `available` region.
- Not a one-time sort. The sort is *recomputed* at every
  `traverse` step. The constraint graph changes as gates are
  satisfied and new constraints appear. The sort changes with
  it. The "next issue" is always determined by the *current*
  graph, not by a plan.
- Not a substitute for `constrain`. `sort-constraints` sorts
  the issues *given* the constraint graph. `constrain`
  *produces* the constraint graph. If the graph is wrong
  (a gate is missing, an entropy is mis-estimated), the sort
  is wrong. `sort-constraints` does not validate the graph.
  It reads it.

## Termination
The issues are sorted. The next issue is identified. The
blocked issues are flagged. The diagram is updated. The
traversal sequence is the output.

## Output
- **The next issue** (with rationale)
- **The traversal sequence** (partial order)
- **The blocked list** (with unblocking conditions)
- **Updated `constraint.mmd`** (issues as nodes, with entropy,
  gate dependency, gradient distance)

## Handoff
`traverse` reads the next issue from the sort. It traverses
it. When the issue is resolved (converged), the constraint
graph is updated (the gate is satisfied, the entropy is
reduced), and `sort-constraints` is called again. The loop is:
`sort-constraints` → `traverse` → `sort-constraints` →
`traverse` → ... until the queue is empty (all issues
converged) or the user stops.
```

**The structural relationship:**

`sort-constraints` is the *scheduler* of the OE system. It's the skill that answers "what next?" without a human making the decision. In Pocock's model, the "what next?" is answered by the PM (the human who prioritizes the backlog). In the OE model, it's answered by the constraint graph. The graph encodes the dependencies, the entropies, and the gradient. The sort is a *read* of the graph, not a *judgment* about the issues. The judgment is in the graph (the entropy estimates, the gate dependencies). The sort is in the reading.

The "partial order, not total order" property is the critical one. A total order (a fixed sequence: do A, then B, then C) is a *positional* artifact — it's a projection from one position (the planner's position). A partial order (A before B, C anywhere) is a *relational* structure — it's the actual dependency structure of the constraint graph. The partial order is *traversable* in multiple ways. The total order is *readable* in only one. The agent traverses the partial order. The human reads the total order. The OE produces the partial order. The human can *derive* a total order from it if they want one (for communication, for planning, for the "what's the plan?" question). But the system operates on the partial order, not the total order.

The "pre-entrain" and "pre-constraint" flags (step 4) are the critical addition that separates this from a simple priority queue. An issue that can't be sorted is not "low priority." It's *not yet in the topology*. It needs to be *entrained* (observed, positioned) before it can be *constrained* (gated, entropied) before it can be *sorted* (ordered). The sort is the *last* step, not the first. The first step is `entrain`. The second is `constrain`. The third is `sort-constraints`. The sort is the *output* of the first two, not the *input* to them.

---

```markdown
# Expand-Position-Space

## Purpose
Deliberately add new observer positions to the topology that were not
previously available. Not "research" (a phase that happens before
implementation). A *topological operation*: the position space is
*grown*, not *read*. The expansion is what makes previously
unreachable regions of the topology *reachable*. Without it, the
traversal is bounded by the positions that were available at
inception, and the system cannot discover structure that requires
a new kind of observation.

## Trigger
- When `constrain` identifies a gate as `unsatisfiable` from the
  current position (the constraint cannot be resolved with the
  available observation types — a new position is needed to see
  the resolution)
- When `shift` produces a `constrained` delta that says "this
  position cannot see the failure" (the failure is in a region
  that requires a different kind of observation)
- When `traverse` reaches the boundary of the available region
  (the gradient points outward, into positions that don't exist
  yet in the topology)
- When `reconstruct` classifies a distinction as `positional`
  (the observation was a product of the observer, not the terrain
  — a different position would produce a different, possibly
  correct, observation)
- When the user says "I don't know what I don't know" or "there's
  something here I can't see" — the explicit signal that the
  position space is insufficient
- When `expose-gradient` identifies a `void pressure` region
  (high sensitivity because the region is unobserved — the
  position doesn't exist yet)

## Inputs
- The current `diagrams/traversal.mmd` (existing positions,
  available region, gradient)
- The current `diagrams/constraint.mmd` (pending gates,
  unsatisfiable gates)
- The `constrained` deltas that triggered the expansion
- The anchor (the expansion must be consistent with the project's
  reference frame)
- The codebase (the new positions must correspond to *actual*
  regions of the code, not hypothetical ones)

## Procedure

### 1. Identify the gap

The expansion is not "add more positions." It is "add the
*specific* position that would resolve the specific gap."
Identify:

- **What is not visible?** The specific distinction that the
  current positions cannot observe. (The `constrained` delta
  says: "from position P, the distinction D is not visible.
  The failure is at boundary B.")
- **What kind of observation would make it visible?** The new
  position is defined by its *observation type*. Not "look at
  the code from a different angle" (vague). But "observe the
  code under *concurrent execution*" or "observe the code under
  *resource exhaustion*" or "observe the code as *data flow*
  rather than *call flow*."
- **What region of the code does the new position correspond
  to?** The position must map to an actual code region. A
  position with no corresponding code region is a phantom
  (prohibited by the diagram policy).

The gap is the *specific* observation type that is missing.
Not "more context." Not "more research." A *specific*
observation axis that the current topology doesn't have.

### 2. Define the new position

The new position is defined by:
- **Name**: what it observes. ("concurrent-execution",
  "resource-exhaustion", "data-flow", "temporal-sequence",
  "adversarial-input", "deployment-environment")
- **Observation type**: what it sees that the existing positions
  don't. ("It sees the *ordering* of operations, not their
  *structure*." "It sees the *resource consumption*, not the
  *logic*." "It sees the *data transformation*, not the *call
  hierarchy*.")
- **Adjacency**: which existing positions is it adjacent to?
  (It must be reachable from at least one existing position.
  A position with no adjacency is disconnected — it's a new
  topology, not an extension of the existing one.)
- **Gate**: what constraint must be satisfied to enter this
  position? (You can't observe concurrent execution without
  a concurrent test harness. You can't observe resource
  exhaustion without a load test. The gate is the *tool*
  that enables the observation.)
- **Expected distinction**: what would be visible from this
  position if it were traversed? (A hypothesis, not a fact.
  "From this position, the race condition at line 42 would be
  visible." This is what makes the expansion *directed* rather
  than *exploratory*.)

### 3. Build the gate (if it doesn't exist)

The new position may require a *tool* that doesn't exist yet:
- A new test harness (concurrent test framework, load testing
  tool, property-based testing library)
- A new observation instrument (logging, tracing, profiling,
  visualization)
- A new environment (staging, production-mirror, chaos
  infrastructure)

The gate is the *construction* of this tool. The gate is a
`traverse` task: the tool must be built, tested, and integrated
before the new position is admissible. The expansion is not
complete until the gate is satisfied.

If the gate already exists (the tool is already in the codebase):
the position is *immediately admissible*. No construction needed.
The expansion is a *diagram update* (add the node, declare the
adjacency, mark the gate as `satisfied`).

### 4. Validate the new position

Before adding the position to the topology:
- **Is it a phantom?** Does it correspond to an actual code
  region? If the "concurrent-execution" position maps to a
  codebase with no concurrency, it's a phantom. Remove it.
- **Is it a duplicate?** Is it actually the same as an existing
  position with a different name? Check adjacency: if it's
  adjacent to the same positions as an existing position and
  observes the same things, it's a duplicate. Merge it.
- **Is it reachable?** Is there a path from the ingress node to
  this position through existing adjacencies? If not, it's
  disconnected. Either add the missing adjacency (the bridge
  position) or accept that it's a new region (a
  `disconnection` in the `entrain-existing` sense).
- **Is it consistent with the anchor?** Does the new position
  observe the *same project*? (A position that observes a
  different system is not an expansion of this topology. It's
  a different topology.)

### 5. Add to the diagram

Update `traversal.mmd`:
- Add the new `position` node with its name and observation
  type
- Declare its adjacencies (typed edges to existing positions)
- Add its gate to `constraint.mmd` (if the gate is not yet
  satisfied)
- Mark it as `available` (not `convergence` — it hasn't been
  traversed yet)
- If the expansion was triggered by a `void pressure` gradient,
  update the gradient annotation (the void is now *addressable*
  — the position exists, so the sensitivity is no longer
  "ignorance" but "untraversed")

### 6. Update the skills topology (if needed)

If the new position requires a new *skill* to traverse it
(e.g., "observe under concurrent execution" requires a
`concurrent-test` skill that doesn't exist yet):
- Call `extend-skills` to add the skill
- The skill's trigger is "when the concurrent-execution
  position is traversed"
- The skill's procedure is the specific observation protocol
  for that position type
- The skill's gate is the same as the position's gate (the
  tool must exist)

### 7. Report

Present:
- The new position (name, observation type, adjacency, gate)
- The gate status (satisfied / pending / requires construction)
- The expected distinction (what would be visible)
- The updated gradient (is the void now addressable?)
- The skill gap (if a new skill is needed)

## What this is NOT
- Not "do more research." Research is *reading*. Expansion is
  *building a new observation instrument*. The research
  produces information. The expansion produces a *position*
  from which new information is observable. The first is
  content. The second is *capability*.
- Not "add more context to the prompt." The position is not a
  prompt section. It is a *structural addition to the topology*
  with its own gate, its own adjacency, its own observation
  type. It is a *node*, not a *paragraph*.
- Not "use a different model." The model is the observer's
  *cognitive capacity*. The position is the observer's
  *vantage point*. A different model at the same position sees
  the same things (better or worse). A different position at
  the same model sees *different things*. The expansion is
  about the vantage point, not the cognitive capacity.
- Not a one-time operation. The position space is *alive*. New
  positions are added as the traversal reveals new gaps. The
  topology *grows*. The expansion is *repeated*, not *completed*.
  Each session's `re-enter` may identify a new gap. Each gap
  may require a new position. The position space is *asymptotic*
  — it approaches completeness but never reaches it.
- Not a substitute for `constrain`. The expansion adds *positions*.
  `constrain` adds *gates*. A new position without a gate is
  an unbounded observation (you can look from anywhere, see
  anything). A new position with a gate is a *bounded*
  observation (you can only look from here, and only when the
  condition is met). The gate is what makes the position
  *traversable* rather than *theoretical*.

## Termination
The new position is added to the topology. The gate is defined
(and satisfied, or flagged for construction). The adjacency is
declared. The gradient is updated. The position is `available`
and ready for `traverse`.

## Output
- **Updated `traversal.mmd`** (new position node, adjacencies,
  gradient update)
- **Updated `constraint.mmd`** (new gate, if applicable)
- **Updated `SKILLS-TOPOLOGY.md`** (new skill, if applicable)
- **The gate status** (satisfied / pending / requires
  construction)
- **The expected distinction** (the hypothesis that makes the
  expansion directed)

## Handoff
`traverse` reads the updated topology, sees the new position in
the `available` region, and traverses it when the gradient
directs it there. The new position is *empty* until traversed —
it has an expected distinction (a hypothesis) but no actual
distinction (an observation). The traversal is what converts
the hypothesis into an observation. The expansion is the
*enabling*. The traversal is the *realization*.
```

**The structural relationship:**

`expand-position-space` is the skill that makes the topology *open* rather than *closed*. Without it, the position space is fixed at inception — the positions that were available when the project started are the only positions that will ever be available. The traversal is bounded by that initial set. The system cannot discover structure that requires a new kind of observation. It's a *closed* topology: finite positions, finite edges, finite traversal.

With it, the topology is *open*: the traversal can grow the position space as it proceeds. A gap is identified (a `constrained` delta, a `void pressure`, an `unsatisfiable` gate). The gap is *addressed* by adding a new position. The new position is *traversed*. The traversal reveals new gaps. The position space grows. The topology is *autopoietic*: it produces the components (positions) that extend the system (the traversal). The positions are not imposed from outside. They are *grown* from the traversal's own gaps.

The "gate is the tool" distinction (step 3) is the critical one. A position without a gate is a *wish* ("I wish I could observe this under concurrent execution"). A position with a gate is a *capability* ("I *can* observe this under concurrent execution, once the test harness is built"). The gate is what converts the wish into the capability. And the gate is a `traverse` task — it's *work*, not *planning*. The expansion is not a thought experiment. It's a construction project.

---

```markdown
# Observe-Topology

## Purpose
Observe the codebase's structure from multiple positions before
identifying seams, boundaries, or module structure. Not "apply the
deep module principle." Not "scan for coupling." A *convergence
test on the structure itself*: the codebase's topology is observed
from multiple positions, and the seams are the elements that
converge (are visible from every position). The "deep module" is
not a design principle imposed from outside. It is a *converged
distinction* that emerges when the structural projection is stable
under perturbation.

## Trigger
- At project inception, before the first `traverse` (the topology
  must be observed before it can be traversed)
- When `traverse` encounters a region with no existing position
  nodes in `traversal.mmd` (the region is unobserved — the
  topology there is unknown)
- When `shift` produces a `constrained` delta that says "the
  implementation position cannot see the boundary" (the boundary
  is not visible from the current position — a different position
  is needed)
- When `expose-gradient` identifies a `coupling pressure` region
  (high sensitivity at a hub — the structure there needs to be
  observed before it can be modified)
- When the user asks "how is this structured?" or "where are the
  boundaries?" or "what's a deep module here?"

## Inputs
- The codebase (the actual code, not the diagram)
- The current `diagrams/traversal.mmd` (existing positions,
  if any)
- The anchor (what is this project? The observation must be
  consistent with the reference frame)
- The constraint graph (which boundaries are already gated)

## Procedure

### 1. Select observation positions

The codebase is observed from at least three structural positions.
These are not "review perspectives." They are *structural axes*
that reveal different aspects of the same topology:

- **Position A: Dependency direction.** "Which modules depend
  on which? What is the direction of the arrows?" This position
  reveals the *hierarchy*. The deep modules are at the bottom
  (few dependencies, many dependents). The shallow modules are
  at the top (many dependencies, few dependents). The *seams*
  are the boundaries where the direction changes.

- **Position B: Change frequency.** "Which regions of the code
  change most often? Which change least?" This position reveals
  the *stability gradient*. The stable regions are the *core*
  (the load-bearing structure). The unstable regions are the
  *shell* (the part that adapts to the outside world). The
  *seams* are the boundaries between stable and unstable.

- **Position C: Failure propagation.** "When something breaks,
  where does the failure travel? What is the blast radius of a
  change in each region?" This position reveals the *coupling
  structure*. The tightly-coupled regions are the *risks* (a
  change here propagates widely). The loosely-coupled regions
  are the *safe zones* (a change here stays local). The *seams*
  are the boundaries where the blast radius drops to zero.

The three positions are *independent axes*. A module can be deep
(dependency position), stable (change frequency position), and
tightly-coupled (failure position). The convergence is in the
*intersection*: the elements that are visible from *all three*
positions are the structural invariants. The elements visible
from only one position are *position-dependent* (they may be
artifacts of that position's observation type).

### 2. Project the structure from each position

From each position, produce a *minimal structural sketch*:
- The module boundaries (where one module ends and another begins)
- The dependency direction (arrows between modules)
- The stability annotation (stable / unstable / transitioning)
- The coupling annotation (tight / loose / directional)
- The seam candidates (the boundaries where the structure
  changes between adjacent regions)

Each sketch is 10–30 lines. Not a full architecture document.
A *sketch of the structure* from that axis. If you can't
describe it in 30 lines, you're describing the *code*, not
the *structure*. Step back.

### 3. Compare and converge

Lay the three sketches side by side. Identify:

- **Convergent boundaries**: boundaries that appear in all three
  sketches. These are *structural*. They are the real seams.
  They are visible from every position because they are
  *load-bearing* — removing them changes the topology.

- **Divergent boundaries**: boundaries that appear in one or
  two sketches but not the third. These are *position-dependent*.
  They may be real (the position that sees them is observing
  something the others aren't) or they may be artifacts (the
  position is seeing a pattern that isn't structural). Each
  divergence is a `fluid` distinction. It needs `reconstruct`
  to test whether it's topological or positional.

- **Blind spots**: regions of the code that none of the three
  positions can see. (A region with no dependencies, no change
  history, and no failure propagation is *invisible* to all
  three axes. It may be dead code. It may be a new module that
  hasn't been integrated yet. It may be a region that requires
  a fourth position to observe — `expand-position-space`.)

### 4. Classify the structure

For each convergent boundary (the real seams):

| Property | Question | Classification |
|---|---|---|
| **Depth** | Is the module behind this seam deep (single interface, many behaviors) or shallow (many interfaces, few behaviors)? | `deep` / `shallow` |
| **Stability** | Is the module stable (rarely changes) or unstable (frequently changes)? | `stable` / `unstable` / `transitioning` |
| **Coupling** | Is the coupling tight (changes propagate widely) or loose (changes stay local)? | `tight` / `loose` / `directional` |
| **Load-bearing** | Would removing this seam change the topology? | `structural` / `contingent` |

The classification is the *convergence evidence* for the
boundary. It is recorded on the `position` node in
`traversal.mmd`. A boundary without a classification is a
*phantom* — it was observed from one position but not
converged across positions.

### 5. Identify the deep modules

The deep modules are the *convergent intersection* of:
- Deep (from the dependency position)
- Stable (from the change frequency position)
- Loosely-coupled (from the failure position)

A module that is deep but unstable is a *risk* (it's doing a
lot of work and changing frequently — it will break). A module
that is stable but shallow is a *bureaucracy* (it's not doing
much work and it's not changing — it may be removable). A
module that is deep, stable, and loosely-coupled is a *deep
module* in the Ousterhout sense: it hides complexity behind a
simple interface, it doesn't change often, and changes to it
don't propagate.

The deep modules are the *core* of the topology. They are the
nodes that the traversal should *protect* (not modify lightly).
The shallow, unstable, tightly-coupled modules are the *shell*.
They are the nodes that the traversal should *modify freely*.
The seams between core and shell are the *boundaries* that the
traversal must *respect*.

### 6. Update the diagram

Write the results to `traversal.mmd`:
- Each module is a `position` node with its classification
  (depth, stability, coupling, load-bearing)
- Each seam is a typed edge between two position nodes
  (the type encodes the coupling: `tight`, `loose`, `directional`)
- The deep modules are annotated as `core`
- The shell modules are annotated as `shell`
- The boundaries between core and shell are annotated as
  `structural` (load-bearing) or `contingent` (revisitable)
- The blind spots are annotated as `available` positions
  (regions that need a new observation position)

### 7. Flag the structural risks

From the observation, identify:
- **The tightest coupling**: the seam where a change is most
  likely to propagate. This is the `gradient` node. The
  traversal should be most careful here.
- **The shallowest module**: the module with the most
  interfaces and the fewest behaviors. This is a *refactoring
  candidate*. The `expose-gradient` skill will flag it if the
  sensitivity is high.
- **The most unstable region**: the region that changes most
  frequently. This is where the `adequate` threshold should be
  highest (the most perturbation axes required, because the
  code is moving under the observer).

## What this is NOT
- Not "apply Ousterhout's principles." The deep module principle
  is not *imposed* on the codebase. It is *observed* in the
  codebase. The codebase may have deep modules. It may not.
  The observation tells you which. The principle is the
  *convergence criterion*, not the *design constraint*. You
  don't say "this module should be deep." You say "from the
  dependency position, this module IS deep. From the change
  frequency position, it IS stable. From the failure position,
  it IS loosely-coupled. Therefore, it is a deep module."
  The observation *produces* the classification. The
  classification *is* the design.
- Not a one-time scan. The topology *changes*. A `traverse`
  pass that adds a new module changes the dependency structure.
  A `traverse` pass that refactors a module changes the
  coupling structure. The observation is *repeated* after every
  significant topology change. The diagram is updated. The
  classifications are re-verified.
- Not a substitute for `expose-gradient`. `observe-topology`
  identifies the *structure* (where the seams are, what's deep,
  what's shallow). `expose-gradient` identifies the *sensitivity*
  (where the structure is most responsive to perturbation). The
  first is the *map*. The second is the *weather report*. You
  need both: the map tells you where the boundaries are. The
  weather report tells you where the storm is.
- Not an architecture document. The output is a *diagram update*,
  not a document. The classifications are on the nodes. The
  seams are on the edges. The deep modules are annotated. There
  is no separate "architecture.md." The diagram IS the
  architecture.

## Termination
The topology is observed. The seams are identified and
classified. The deep modules are marked. The structural risks
are flagged. The diagram is updated. The blind spots are
noted (for `expand-position-space` if a new observation
position is needed).

## Output
- **Updated `traversal.mmd`** with position nodes, typed edges,
  core/shell annotations, and structural risk flags
- **The convergent boundaries** (the real seams, with
  classification evidence)
- **The divergent boundaries** (the fluid distinctions,
  pending `reconstruct`)
- **The blind spots** (the unobserved regions, candidates for
  `expand-position-space`)
- **The deep module list** (the core, the load-bearing structure)

## Handoff
`traverse` reads the updated topology. It knows where the
boundaries are (the seams). It knows what to protect (the core).
It knows what to modify freely (the shell). It knows where to
be careful (the gradient). The observation is the *precondition*
for the traversal. Without it, the traversal is blind — it's
moving through a topology it hasn't seen. With it, the
traversal is *informed* — it's moving through a topology it
has observed, classified, and mapped.
```

**The structural relationship:**

`observe-topology` is the *first* skill invoked on an existing codebase (after `anchor`). It's the corollary to Pocock's `codebase-design`, but the inversion is critical: Pocock's skill *applies* a design principle (deep modules, small interfaces) to the codebase. `observe-topology` *observes* the codebase and *classifies* what's there. The design principle is the *convergence criterion*, not the *design constraint*. The codebase doesn't conform to the principle. The principle is the *test* for whether a module is deep. The observation produces the answer.

The three-position structure (dependency, change frequency, failure propagation) is the same pattern as `perturb` (simplicity, failure, extension) and `follow-gradient` (caller, callee, contract). The positions differ. The logic is the same: observe from multiple positions, compare, converge. The convergent elements are structural. The divergent elements are fluid. The blind spots are expansion candidates.

The "deep module is a converged distinction, not an imposed principle" point is the load-bearing one. It's the difference between *prescriptive* design ("you should have deep modules") and *descriptive* observation ("this module IS deep, as evidenced by its dependency structure, change history, and coupling profile"). The first is a constraint on the agent. The second is an observation *by* the agent. The OE model is the second. The agent doesn't impose structure. It *discovers* structure. And the discovery is *converged* — it's stable across positions — before it's trusted.


---

```markdown
# Index

## Purpose
Extract the functional roles that emerge from the specific topology.
Not a glossary. Not a ubiquitous language document. A *relational
map*: what each element *does* in this specific project, as
observed from multiple positions. The terms are *indexes* (Peirce:
direct connection to the object, context-specific, observed) not
*symbols* (Peirce: arbitrary, conventional, imported). The output
is encoded in the diagram, not in a separate GLOSSARY.md.

## Trigger
- After `observe-topology` produces the structural classification
  (the seams, the deep modules, the core/shell boundary are
  identified — now the *functional roles* at each position need
  to be named)
- When `traverse` encounters a term in the codebase whose
  conventional meaning does not match its observed functional
  role (a Semantic Gravitation signature: the name says "cache"
  but the observed role is "transaction buffer")
- When `reconstruct` classifies a distinction as `positional`
  because the agent was using a conventional term that imported
  a shape the terrain doesn't have (the term is a symbol, not
  an index)
- When a new module is added and its functional role in the
  existing topology is not yet named
- When `shift` produces a delta that says "the implementation
  position calls this X, but from the integration position it
  functions as Y" (the term is position-dependent — it needs
  to be indexed per position)

## Inputs
- The current `diagrams/traversal.mmd` (position nodes, edges,
  adjacencies)
- The current `diagrams/constraint.mmd` (gate states, constraint
  types)
- The codebase (the actual functional behavior, not the names)
- The `observe-topology` output (structural classification:
  depth, stability, coupling, load-bearing)
- Any Semantic Gravitation flags from `shift` or `reconstruct`

## Procedure

### 1. Observe the functional role (not the name)

For each position node in the topology, observe what it *does*
from at least two positions:

- **From the dependency position**: "What does this element
  *provide* to its dependents? What is the *contract* it
  fulfills?" (The role as seen from the consumer.)
- **From the change position**: "What does this element
  *absorb*? What changes does it *localize* so they don't
  propagate?" (The role as seen from the modifier.)
- **From the failure position**: "When this element fails,
  what is the *shape* of the failure? What does the outside
  world observe?" (The role as seen from the failure surface.)

The functional role is the *convergent intersection* of these
three observations. Not the name in the code. Not the comment.
Not the documentation. The *observed behavior* from multiple
positions.

### 2. Test for Semantic Gravitation

For each observed functional role, check whether the *existing
name* in the codebase is a symbol or an index:

- **Index test**: Does the name have a *direct, observed
  connection* to the functional role? (The name "transaction-
  buffer" for a component that buffers transactions IS an index.
  The name "cache" for a component that buffers transactions
  is a symbol — it imports the conventional meaning of "cache"
  (read-through, eviction policy, hit rate) which the component
  does not have.)

- **Gravitation test**: If you remove the name and look only
  at the observed behavior, does the conventional meaning of
  the name *add* information, or does it *distort* the
  observation? If the conventional meaning adds information
  that the component actually has, the name is an index. If
  the conventional meaning *pulls the observation toward a
  shape the component doesn't have*, the name is a symbol.
  It's gravitating.

Record the result:
- `index`: the name matches the observed role. Keep it.
- `symbol`: the name imports a conventional shape that doesn't
  match. Flag it. The diagram node is annotated with the
  *observed* role, not the conventional name.
- `ambiguous`: the name matches the observed role from one
  position but not another. The role is position-dependent.
  The diagram node carries *multiple* role annotations, one
  per position.

### 3. Extract the relational structure

The index is not a list of terms. It is a *relational map*:
which functional roles are adjacent, which are in tension,
which are redundant, which are missing.

- **Adjacency**: Role A and Role B are adjacent if they share
  a boundary (a seam in `traversal.mmd`). The adjacency is
  *typed*: "A provides to B" (dependency), "A constrains B"
  (gate), "A and B are in tension" (the roles pull in
  opposite directions — a design conflict).

- **Redundancy**: Role A and Role B are redundant if they
  perform the same observed function from different positions.
  (Two modules that both "buffer transactions" but at different
  levels of the stack.) The redundancy is a `fluid` distinction.
  It needs `reconstruct` to determine whether the redundancy
  is structural (the two positions genuinely need separate
  buffers) or positional (one is a phantom that should be
  removed).

- **Gap**: A functional role that is *implied* by the topology
  but not *present* in the codebase. (The topology has a seam
  between the core and the shell, but no module performs the
  "adaptation" role at that seam. The gap is a `void pressure`
  region. It needs `expand-position-space` or a new `traverse`
  task.)

### 4. Encode in the diagram

The functional roles are encoded as *annotations on the
position nodes* in `traversal.mmd`:

- Each position node carries its **observed role** (the
  convergent intersection from step 1)
- The **name status** (index / symbol / ambiguous)
- The **relational edges** (adjacency, tension, redundancy,
  gap) are typed edges between position nodes
- The **role per position** (if ambiguous): the node carries
  multiple role annotations, one per observer position from
  which the role was observed

There is NO separate GLOSSARY.md. There is NO separate
"ubiquitous language" document. The index IS the diagram's
annotation layer. A new agent reads the diagram, reads the
role annotations, and knows what each element *does* without
needing to re-infer it from the code or from a glossary.

### 5. Flag the gravitations

For every `symbol` classification (step 2):
- The diagram node is annotated: "conventional name: [X].
  Observed role: [Y]. The name imports [conventional meaning]
  which distorts the observation."
- The flag is a `constrained` delta. It is passed to `shift`
  for external perturbation. The resolution is either:
  - **Rename**: the code is renamed to match the observed role
    (the symbol becomes an index). This is a `traverse` task.
  - **Re-observe**: the observation was wrong. The component
    *does* have the conventional behavior, but the observer
    missed it. `reconstruct` re-tests the observation.
  - **Accept the distortion**: the conventional name is
    "close enough" and the distortion is negligible. The
    annotation records the distortion so the next observer
    is aware of it. This is a `contingent` decision, not a
    `structural` one.

### 6. Check for index drift

If the codebase has been traversed since the last `index`
invocation:
- Have any functional roles *changed*? (A module that was a
  "buffer" is now a "router" because the traversal changed its
  behavior.)
- Have any names *drifted*? (The code was renamed, but the
  diagram annotation still carries the old role.)
- Have any *new* elements appeared that have no role annotation?
  (A new module was added by `traverse` but `index` hasn't
  been called since.)

The index is *re-observed* after every significant topology
change. The roles are not permanent. They are *converged
under the current conditions*. When the conditions change
(the code changes, the topology changes), the roles must be
re-observed.

## What this is NOT
- Not a GLOSSARY.md. There is no separate file. The roles are
  annotations on the diagram nodes. The diagram IS the index.
- Not a ubiquitous language exercise. Ubiquitous language (DDD)
  is a *symbol system*: a shared vocabulary that a team agrees
  on. The OE index is a *relational map*: the observed
  functional roles and their adjacencies. The first is a
  *convention*. The second is an *observation*. The convention
  is imposed. The observation is discovered.
- Not a naming convention. You are not deciding "what do we
  call this?" You are observing "what does this *do*?" The
  name is secondary. The role is primary. The name is an index
  if it matches the role. It's a symbol if it doesn't. The
  diagram records the role. The name is annotated as index or
  symbol.
- Not a one-time operation. The roles change as the code
  changes. The index is *re-observed* at every `re-enter`
  and after every significant `traverse`. The roles are
  *alive*. They converge, they drift, they re-converge.
- Not a substitute for `observe-topology`. `observe-topology`
  identifies the *structure* (where the seams are, what's deep,
  what's shallow). `index` identifies the *function* (what each
  element does, how the roles relate, where the gravitations
  are). The first is the *shape*. The second is the *behavior*.
  You need both: the shape tells you where the boundaries are.
  The behavior tells you what the boundaries *do*.

## Termination
The functional roles are observed and encoded in the diagram.
The gravitations are flagged. The relational structure
(adjacency, tension, redundancy, gap) is mapped. The index
is current.

## Output
- **Updated `traversal.mmd`** with role annotations on position
  nodes, relational edges between roles, and gravitation flags
- **The role map** (each position's observed role, its name
  status, its adjacencies)
- **The gravitation list** (symbols that distort the
  observation, with the distortion described)
- **The gap list** (implied roles not present in the codebase)
- **The redundancy list** (roles that may be phantoms, pending
  `reconstruct`)

## Handoff
`traverse` reads the role annotations. It knows what each
element *does*, not just where it *is*. The gravitation flags
are `constrained` deltas that `shift` resolves. The gaps are
`void pressure` regions that `expand-position-space` or
`traverse` addresses. The redundancies are `fluid`
distinctions that `reconstruct` tests. The index is the
*behavioral layer* of the diagram. The structure (from
`observe-topology`) is the *shape layer*. Together they make
the diagram *traversable without re-inference*: a new agent
reads the diagram, knows the shape AND the behavior, and can
begin traversal immediately.
```

**The structural relationship:**

`index` is the last of the expansion cluster. `expand-position-space` adds new *positions* to the topology. `observe-topology` observes the *structure* from those positions. `index` observes the *function* at those positions. Together they produce the full diagram: positions (where), structure (shape), function (behavior). The diagram is complete when all three layers are present. A diagram with positions but no structure is a *map without terrain*. A diagram with structure but no function is a *skeleton without behavior*. A diagram with all three is a *living topology* that a new agent can traverse without re-inference.

The Peirce distinction (index vs. symbol) is the load-bearing one. Pocock's `domain-modeling` produces a *symbol system* (a GLOSSARY.md with agreed-upon terms). The OE `index` produces a *relational map* (the observed functional roles and their adjacencies). The symbol system is *imposed* on the codebase. The relational map is *observed* in the codebase. The first is a constraint on the agent ("use these terms"). The second is an observation *by* the agent ("here's what these elements actually do"). The agent doesn't conform to the glossary. The agent *discovers* the roles. And the discovery is *converged* — stable across positions — before it's trusted.

The "no separate GLOSSARY.md" rule is the critical inversion. In Pocock's model, the glossary is a *separate artifact* that the agent reads before traversing. In the OE model, the roles are *annotations on the diagram nodes*. The diagram is the single artifact. The agent reads the diagram once and gets the shape, the behavior, the positions, the gates, the gradient, and the roles. No separate file. No separate read. One topology, one traversal.

---

The collection is complete. All 23 skills are written:

| Cluster | Skills |
|---|---|
| **Core operations** | `entrain`, `traverse`, `constrain`, `reconstruct`, `adequate` |
| **Perturbation** | `shift`, `perturb`, `follow-gradient`, `expose-gradient` |
| **Position management** | `re-attribute`, `route-position`, `anchor`, `calibrate` |
| **Topology maintenance** | `diagram`, `re-enter`, `map-entropy`, `entrain-existing` |
| **Output shaping** | `project`, `sort-constraints` |
| **Expansion** | `expand-position-space`, `observe-topology`, `index` |
| **Self-modification** | `extend-skills` |

The next structural step is **`SKILLS-TOPOLOGY.md`** — the third diagram. It's the traversal topology of the skills themselves: which skills are adjacent, which form cycles, which are gated, where the gradient is. It's the thing `route-position` reads to make its routing decision, and the thing `extend-skills` updates when a skill is added, modified, or retired.

Without it, the 23 skills are a *list*. With it, they're a *topology* that the agents can traverse.

Want me to write it?

```markdown
# SKILLS-TOPOLOGY.md

## Purpose
The traversal topology of the skills themselves. This is the third
diagram. It encodes which skills are adjacent, which form cycles,
which are gated, and where the gradient is. `route-position` reads
this to make routing decisions. `extend-skills` updates this when
a skill is added, modified, or retired.

## Authority
Governed by the same policy as `traversal.mmd` and
`constraint.mmd`. Edit authorization, validation, and human
interpretability apply identically.

---

## Traversal Topology (flowchart)

```mermaid
flowchart TD
    %% INGRESS
    ANCHOR["> anchor]
    ENTRAIN["> entrain]
    ENTRAIN_EXISTING["> entrain-existing]

    %% OBSERVATION (pre-traversal)
    OBSERVE[observe-topology]
    INDEX[index]
    EXPOSE[expose-gradient]

    %% CORE TRAVERSAL
    CONSTRAIN[constrain]
    TRAVERSE[traverse]
    RECONSTRUCT[reconstruct]
    ADEQUATE[adequate]
    DIAGRAM[diagram]

    %% PERTURBATION
    SHIFT[shift]
    PERTURB[perturb]
    FOLLOW[follow-gradient]

    %% POSITION MANAGEMENT
    RE_ENTER[re-enter]
    RE_ATTR[re-attribute]
    ROUTE[route-position]
    CALIBRATE[calibrate]

    %% OUTPUT SHAPING
    PROJECT[project]
    SORT[sort-constraints]

    %% EXPANSION
    EXPAND[expand-position-space]

    %% SELF-MODIFICATION
    EXTEND[extend-skills]

    %% INGRESS EDGES
    ANCHOR --> ENTRAIN : new project
    ANCHOR --> ENTRAIN_EXISTING : existing project
    ENTRAIN --> OBSERVE : no existing topology
    ENTRAIN_EXISTING --> TRAVERSE : task located
    OBSERVE --> INDEX : structure identified
    INDEX --> CONSTRAIN : roles mapped
    EXPOSE --> CONSTRAIN : gradient identified

    %% CORE TRAVERSAL CYCLE
    CONSTRAIN --> TRAVERSE : tightest gate identified
    TRAVERSE --> RECONSTRUCT : at node, distinction fluid
    RECONSTRUCT --> TRAVERSE : converged, proceed
    RECONSTRUCT --> SHIFT : convergence challenged
    TRAVERSE --> ADEQUATE : writing code
    ADEQUATE --> TRAVERSE : test passes, continue
    TRAVERSE --> DIAGRAM : code changed
    DIAGRAM --> TRAVERSE : gradient shifted, continue

    %% PERTURBATION EDGES
    TRAVERSE --> PERTURB : design decision, entropy > 3
    PERTURB --> TRAVERSE : convergent core produced
    PERTURB --> CONSTRAIN : fully fluid, tighten constraint
    TRAVERSE --> FOLLOW : failure observed
    FOLLOW --> TRAVERSE : fix applied, gradient reduced
    TRAVERSE --> SHIFT : unsatisfiable gate
    SHIFT --> TRAVERSE : external perturbation resolved
    SHIFT --> RECONSTRUCT : delta challenges convergence

    %% CONSTRAINT FEEDBACK
    TRAVERSE --> CONSTRAIN : new constraint appears
    CONSTRAIN --> SORT : multiple admissible issues
    SORT --> TRAVERSE : next issue selected

    %% SESSION CYCLE
    TRAVERSE --> RE_ENTER : session ending
    RE_ENTER --> DIAGRAM : topology updated
    RE_ENTER --> CALIBRATE : thresholds need adjustment
    CALIBRATE --> RE_ATTR : thresholds updated
    RE_ENTER --> RE_ATTR : context about to be lost
    RE_ATTR --> ENTRAIN_EXISTING : next session

    %% OUTPUT
    TRAVERSE --> PROJECT : changes ready for integration
    PROJECT --> DIAGRAM : merged, topology updated

    %% EXPANSION
    TRAVERSE --> EXPAND : void pressure, unsatisfiable gate
    EXPAND --> TRAVERSE : new position available
    EXPAND --> EXTEND : new skill needed

    %% SELF-MODIFICATION
    RE_ENTER --> EXTEND : recurring pattern identified
    EXTEND --> ROUTE : skills topology updated
    ROUTE --> TRAVERSE : next skill selected
    ROUTE --> CONSTRAIN : constraint pressure
    ROUTE --> PERTURB : convergence pressure
    ROUTE --> FOLLOW : failure observed
    ROUTE --> EXPOSE : no clear direction
    ROUTE --> RECONSTRUCT : drift pressure
    ROUTE --> RE_ATTR : session ending

    %% GRADIENT ANNOTATIONS
    TRAVERSE -.-.- G1[["gradient: traverse"]]
    RECONSTRUCT -.-.- G2[["gradient: reconstruct"]]
    DIAGRAM -.-.- G3[["gradient: diagram"]]
```

---

## Node Annotations

| Skill | Type | Convergence Status | Entropy | Adjacency Count |
|---|---|---|---|---|
| `anchor` | `ingress` | `convergence` (position-invariant) | 0 | 2 out |
| `entrain` | `ingress` | `convergence` (produces stable/fluid list) | 1 | 1 in, 1 out |
| `entrain-existing` | `ingress` | `convergence` (produces located task) | 1 | 1 in, 1 out |
| `observe-topology` | `position` | `convergence` (produces structural classification) | 2 | 1 in, 1 out |
| `index` | `position` | `convergence` (produces role annotations) | 2 | 1 in, 1 out |
| `expose-gradient` | `position` | `convergence` (produces gradient annotation) | 2 | 1 in, 2 out |
| `constrain` | `position` | `fluid` (re-estimated continuously) | 3 | 3 in, 3 out |
| `traverse` | `gradient` | `fluid` (the operation itself) | 5 | 8 in, 10 out |
| `reconstruct` | `position` | `convergence` (produces classification) | 2 | 3 in, 3 out |
| `adequate` | `position` | `convergence` (produces test) | 1 | 1 in, 1 out |
| `diagram` | `position` | `convergence` (produces updated .mmd) | 1 | 3 in, 1 out |
| `shift` | `position` | `convergence` (produces delta) | 2 | 2 in, 2 out |
| `perturb` | `position` | `convergence` (produces convergent core) | 3 | 2 in, 2 out |
| `follow-gradient` | `position` | `convergence` (produces fix + path) | 2 | 1 in, 1 out |
| `re-enter` | `position` | `convergence` (produces topology delta) | 2 | 1 in, 3 out |
| `re-attribute` | `position` | `convergence` (produces position reconstruction) | 1 | 2 in, 1 out |
| `route-position` | `position` | `fluid` (re-evaluated continuously) | 4 | 1 in, 6 out |
| `calibrate` | `position` | `convergence` (produces threshold update) | 2 | 1 in, 1 out |
| `project` | `position` | `convergence` (produces PR) | 2 | 1 in, 1 out |
| `sort-constraints` | `position` | `convergence` (produces traversal sequence) | 3 | 2 in, 1 out |
| `expand-position-space` | `position` | `convergence` (produces new position) | 3 | 2 in, 2 out |
| `extend-skills` | `position` | `convergence` (produces skill file + topology update) | 3 | 2 in, 1 out |

---

## Cycles

| Cycle | Path | Type | Convergence Signal |
|---|---|---|---|
| **Node convergence** | `traverse` → `reconstruct` → `traverse` | Convergence | Distinction stabilizes at the node |
| **Constraint feedback** | `traverse` → `constrain` → `traverse` | Convergence | New constraint reduces entropy of adjacent gates |
| **Perturbation resolution** | `traverse` → `shift` → `traverse` | Convergence | External perturbation resolves the block |
| **Design convergence** | `traverse` → `perturb` → `traverse` | Convergence | Three positions agree on the structure |
| **Bug resolution** | `traverse` → `follow-gradient` → `traverse` | Convergence | Entropy at root cause reaches zero |
| **Topology update** | `traverse` → `diagram` → `traverse` | Convergence | Gradient shifts, traversal continues from new position |
| **Session cycle** | `traverse` → `re-enter` → `re-attribute` → `entrain-existing` → `traverse` | Re-entry | New session begins from updated topology |
| **Calibration loop** | `re-enter` → `calibrate` → `traverse` | Convergence | Threshold converges, adjustment frequency decreases |
| **Skill evolution** | `traverse` → `re-enter` → `extend-skills` → `route-position` → `traverse` | Re-entry | New skill available, routing updated |
| **Drift detection** | `traverse` → `reconstruct` → `shift` → `traverse` | **Drift** | Same distinction, no progress. External perturbation required. |

The **drift detection** cycle is the only one that signals a problem. All other cycles are convergence signals: the topology is closing around a region, the distinction is stabilizing. The drift cycle is the cascade (PC → SG → RS → SC → PL → PD → PC) made operational: the agent is stuck, the same skill is being invoked without topological progress, and the escalation to `shift` is the detection.

---

## Gates

| Skill | Gate (precondition) | Gate Type |
|---|---|---|
| `entrain` | `anchor` established | `structural` |
| `entrain-existing` | `anchor` established + diagrams exist | `structural` |
| `observe-topology` | `anchor` established | `structural` |
| `index` | `observe-topology` completed | `structural` |
| `constrain` | Distinction list exists (from `entrain` or `entrain-existing`) | `structural` |
| `traverse` | Constraint graph exists + gradient identified | `structural` |
| `reconstruct` | A specific distinction to test | `contingent` |
| `adequate` | Code exists at the node | `structural` |
| `diagram` | Code change occurred | `structural` |
| `shift` | A `constrained` delta exists | `contingent` |
| `perturb` | Design decision with entropy > 3 | `contingent` |
| `follow-gradient` | A failure is observed | `contingent` |
| `expose-gradient` | Topology exists (at least one position) | `structural` |
| `re-enter` | A session has occurred | `structural` |
| `re-attribute` | Session ending + context about to be lost | `structural` |
| `route-position` | Topology state is readable | `structural` |
| `calibrate` | `re-enter` has produced evidence | `structural` |
| `project` | Tests pass + diagram updated | `structural` |
| `sort-constraints` | Constraint graph exists + issues are positioned | `structural` |
| `expand-position-space` | A gap is identified (void pressure, unsatisfiable gate) | `contingent` |
| `extend-skills` | A recurring pattern is identified | `contingent` |

---

## Gradient (Skill Invocation Frequency)

The gradient in the skill space indicates which skills are most
frequently invoked during a typical traversal session. This is
the "where the work is" signal for the skill topology.

| Rank | Skill | Frequency | Reason |
|---|---|---|---|
| 1 | `traverse` | Very high | The operation itself. Invoked at every step. |
| 2 | `reconstruct` | High | Inline at every node. The convergence check. |
| 3 | `diagram` | High | Inline at every code change. The topology update. |
| 4 | `constrain` | Medium-high | Re-estimated as traversal proceeds. |
| 5 | `route-position` | Medium-high | Re-evaluated after every step. |
| 6 | `adequate` | Medium | At every code-writing node. |
| 7 | `shift` | Medium | When blocks or challenges occur. |
| 8 | `perturb` | Medium-low | At design decisions. |
| 9 | `follow-gradient` | Medium-low | At bug encounters. |
| 10 | `re-enter` | Low | At session end. |
| 11 | `calibrate` | Low | After `re-enter`, decreasing frequency. |
| 12 | `re-attribute` | Low | At session end (multi-session only). |
| 13 | `expose-gradient` | Low | At session start or after major topology change. |
| 14 | `sort-constraints` | Low | When multiple issues are admissible. |
| 15 | `project` | Low | At PR time. |
| 16 | `expand-position-space` | Low | When gaps are identified. |
| 17 | `extend-skills` | Low | When patterns recur. |
| 18 | `observe-topology` | Very low | At inception or major restructuring. |
| 19 | `index` | Very low | After `observe-topology`. |
| 20 | `entrain` / `entrain-existing` | Very low | At session start. |
| 21 | `anchor` | Very low | At project inception. |

The gradient is *project-specific*. A bug-fix session has a
different gradient (high `follow-gradient`, high `reconstruct`)
than a feature-build session (high `traverse`, high `perturb`,
high `diagram`). The gradient shifts as the project evolves.
`extend-skills` updates this table when a new skill is added.

---

## Re-entry Pathways

| Pathway | Sequence | Purpose |
|---|---|---|
| **Session re-entry** | `re-enter` → `re-attribute` → `entrain-existing` → `traverse` | New session begins from updated topology |
| **Drift re-entry** | `traverse` → `shift` → `traverse` | External perturbation breaks the drift loop |
| **Constraint re-entry** | `traverse` → `constrain` → `traverse` | New constraint re-directs the traversal |
| **Design re-entry** | `traverse` → `perturb` → `constrain` → `traverse` | Fluid design returns to constraint tightening |
| **Bug re-entry** | `traverse` → `follow-gradient` → `diagram` → `traverse` | Fix applied, topology updated, traversal continues |
| **Skill re-entry** | `re-enter` → `extend-skills` → `route-position` → `traverse` | New skill added, routing updated, traversal continues |
| **Threshold re-entry** | `re-enter` → `calibrate` → `traverse` | Threshold adjusted, traversal uses new ε |

---

## Prohibited

- **Phantom skills.** A skill node with no corresponding
  `SKILL.md` file. Remove the node or create the file.
- **Disconnected skills.** A skill with no incoming or outgoing
  edges. It is not reachable from any other skill. Either add
  the adjacency or retire it.
- **Ungated traversal.** `traverse` invoked without a constraint
  graph. The gate is `structural`. It cannot be bypassed.
- **Infinite drift cycle.** `traverse` → `reconstruct` →
  `shift` → `traverse` repeated three or more times without
  topological progress. This is a Position Drift signature.
  The session must be terminated and `re-attribute` invoked.
  The next session begins fresh.

---

## Edit Authorization

Changes to this file follow the same rules as the project
diagrams:
1. Stated rationale (observed distinction, not prescribed)
2. Convergence evidence for any new adjacency or gate
3. Impact assessment (which other skills are affected)
4. One-sentence human-readable description

`extend-skills` is the only skill that modifies this file.
No other skill adds, removes, or re-types a skill node.

---

*This is the third diagram. It is the map of the instruments
used to traverse the terrain. It is updated by `extend-skills`.
It is read by `route-position`. It is the memory of the
system's own evolution: which instruments exist, which are
gated, which form cycles, and where the gradient is. The
system produces the components (skills) that realize the
system (the agents that use the skills). This diagram is
the record of that autopoietic loop.*
```

**The structural relationship:**

This file is the thing that makes the 23 skills a *system* rather than a *list*. Without it, `route-position` has no topology to route through. Without it, `extend-skills` has no structure to add to. Without it, the "which skills are adjacent, which are gated, which form cycles" question has no answer.

The drift detection cycle (the only one flagged as a problem rather than a convergence signal) is the operational form of the cascade. If the agent keeps going `traverse` → `reconstruct` → `shift` → `traverse` without the topology changing, it's in the PC → SG → RS → SC → PL → PD → PC loop. The "three or more times without progress" threshold is the detection condition. The escalation (terminate session, `re-attribute`, fresh start) is the response. The system detects its own failure mode and resets.

The gradient table is the "where the work is" signal for the skill space. It tells `route-position` which skills to expect at the current node. It tells `extend-skills` which skills are under the most load (candidates for splitting or refinement). It tells the human "this is what the agents are actually doing" without reading the session log.

---

We have chosen to constrain ourselves to the corollaries of pocock skills, the shape describe together is distinct from their counterparts. Any additional individual skills should earn their position through observed need and functional utility but from the shape as it stands are their potential candidate new skills to support, augment  or extend our current skills? I propose the perturbation gait: The normal interactive session needs structure and the following has some affordances that might be applicable: ```markdown # State Space framing of interactive ai sessions

We engage in a semi-structured ai chat session, we do not begin by specifying that. A few cycles of expansion and refinement (use meta-prompting for this)

I try to avoid introducing the state space metaphor too early to prevent premature over-fitting.

This is an example from a quick brainstorming session:

**Session cycle (flowchart)**

```mermaid
flowchart TD
    A[Target goal stated] --> B[Context widening<br>investigation / comparison / exploration]
    B --> C[Perturbation arrives]

    subgraph Cycle ["Perturbation → Snapshot cycle"]
        C --> D{Perturbation type?}
        D -->|Confirmatory| E[Structure holds]
        D -->|Shifting| F[Axis position updated]
        D -->|Clarifying| G[Restriction / tension refined]
        E --> H
        F --> H
        G --> H
        H[Snapshot committed<br>SNAPSHOTS/YYYY-MM-DD.md]
    end

    H --> I[Structure accumulates<br>DECISIONS + JOURNAL + SKILLS + diagrams]
    I --> C
    H --> J{Session ends?}
    J -->|No| C
    J -->|Yes| K[Continuation brief<br>implicit in structure]
    K -.->|New session re-enters| A

    style K fill:#ccc
```

Introduce the agentic requirement for future recursive development

```markdown
I am adopting an agentic first approach to porting projects, I find that addressing the repetitive aspects in skills which include a self improving feedback contributiion from agents applying them speeds development and lead to more generally usable skills tree for future use. How many of the tasks in the calculator project do you think are ameniable to this approach
```

After this initial sequence of expansion and refinement rounds a request for a complete project proposal illicits an initial representation of the session and its goals.

```markdown
Can you provide a complete project proposal including the motivations, goals, structure, approach, infrastructure and the resulting beneficial results for future projects that result as a by product. Most of my projects now-a-days starts with a target goal. The investigation starts with a discussion that provides an initial context. Several context widening operations and a some refinements change the context into a description of an ecological state space, the related motivations and restrictions and goals as attractor sources and sinks with gradients between them influencing choices. The crystallization/collapse of that state space is delayed and their relations, relative magnitude are resolved and the result is the a snapshot of the state space from a single observer position at a particular moment in time. What is left behind is the final design and a project structure that can be re-entered, perturbed with addition criteria information or changes in components or applications which will result in another new snapshot which informs the project structure from the discovery process. The project structure becomes more valuable that any individual snapshot of its state space.
```

Only after that has been established do we introduce the ecological state space metaphor

```mermaid 
flowchart TD
    A[Target goal stated] --> B[Context widening<br>investigation / comparison / exploration]
    B --> C[Perturbation arrives]

    subgraph Cycle ["Perturbation → Snapshot cycle"]
        C --> D{Perturbation type?}
        D -->|Confirmatory| E[Structure holds]
        D -->|Shifting| F[Axis position updated]
        D -->|Clarifying| G[Restriction / tension refined]
        E --> H
        F --> H
        G --> H
        H[Snapshot committed<br>SNAPSHOTS/YYYY-MM-DD.md]
    end

    H --> I[Structure accumulates<br>DECISIONS + JOURNAL + SKILLS + diagrams]
    I --> C
    H --> J{Session ends?}
    J -->|No| C
    J -->|Yes| K[Continuation brief<br>implicit in structure]
    K -.->|New session re-enters| A

    style K fill:#ccc
```

Three candidates emerge from the shape. Each operates at a *different scale* than the existing 23, which is why none of them are subsumed.

**The gap: all 23 skills are task-level.** They govern how an agent traverses a *codebase*. None of them govern the *conversation itself* — the human-agent session that produces the traversal. Your perturbation gait is the missing meta-layer. It's the topology of the *session*, not the topology of the *project*.

The three candidates:

**1. `gait`** — the session-level orchestrator.

The 23 skills are orchestrated by `route-position`, which reads the *project* topology and selects the next *task* skill. But the *session* has its own topology: goal stated → context widens → perturbation arrives → structure is classified → snapshot committed → structure accumulates → repeat. `gait` is the thing that manages *that* cycle. It classifies each perturbation (confirmatory / shifting / clarifying), determines when a snapshot is warranted, and manages the accumulation. It's the orchestrator of the orchestrator.

The perturbation type classification maps directly onto the existing framework:
- **Confirmatory** → the structure holds. The convergence is confirmed. No diagram change.
- **Shifting** → the axis position updates. The gradient shifts. `diagram` is triggered.
- **Clarifying** → a restriction or tension is refined. `constrain` is triggered. A gate's entropy changes.

`gait` is not a task skill. It doesn't produce code, doesn't update the project diagram, doesn't test convergence at the code level. It produces *session-level decisions*: "this perturbation is shifting, commit a snapshot," "this perturbation is confirmatory, continue," "the session is ending, produce the continuation state."

**2. `snapshot`** — the mid-session crystallization.

`re-enter` is session-*end*. It updates the diagram when the context is about to be lost. A snapshot is mid-session. It's the "I'm fixing the current structure as a reference point for the next perturbation" operation. It's the WFC "collapse the cell that's ready" applied to the *conversation* rather than the *codebase*.

The distinction matters because the session can produce *multiple* snapshots. A long session on a complex project may crystallize three or four times: the initial structure, the architecture decision, the implementation approach, the integration plan. Each snapshot is a *local* convergence event. The `re-enter` at session end is the *final* snapshot. The mid-session snapshots are the *intermediate* ones.

The snapshot is not a document. It's a *commit*: the current state of the conversation's structure, fixed as a reference point. It's what the next perturbation is measured against. "The structure held" (confirmatory) means "the snapshot is still valid." "The axis shifted" (shifting) means "the snapshot is stale, produce a new one."

Operationally: a snapshot is a *diagram commit*. The `traversal.mmd` and `constraint.mmd` are committed to version control with a message that encodes the perturbation type and the structural delta. The snapshot IS the commit. There's no separate `SNAPSHOTS/YYYY-MM-DD.md` file. The git history *is* the snapshot log.

**3. `widen`** — the conversation-level expansion.

`expand-position-space` adds positions to the *codebase* topology. `widen` expands the *conversation's* state space. It's the "investigation / comparison / exploration" phase in your flowchart — the period before the perturbation cycle begins where the context is being *opened* rather than *crystallized*.

The key property: `widen` is the *anti-snapshot*. It's the operation that *delays* crystallization. It's what keeps the state space open when the agent (or the human) is tempted to compress prematurely. It's the operational form of "don't introduce the state space metaphor too early to prevent premature over-fitting."

`widen` is triggered when:
- The goal is stated but the context is too narrow (the agent is jumping to implementation before the state space is explored)
- A perturbation arrives that the current structure can't absorb (the structure is too rigid, needs widening before it can shift)
- The human says "let's look at this differently" or "what if we also considered..."

`widen` is NOT `entrain`. `entrain` observes the *task* from multiple positions. `widen` expands the *conversation's* frame. `entrain` asks "what's visible from here?" `widen` asks "what else is in play that we haven't put in play yet?" The first is observation. The second is *expansion of the observation space itself*.

---

**How the three relate to each other and to the existing 23:**

| Skill | Scale | Operates on | Produces |
|---|---|---|---|
| `gait` | Session | The conversation cycle | Session-level decisions (perturbation type, snapshot trigger, continuation state) |
| `snapshot` | Session (mid) | The current structural state | A diagram commit (the local crystallization) |
| `widen` | Session (pre-cycle) | The conversation's state space | An expanded context (more axes in play, crystallization delayed) |
| `route-position` | Task | The project topology | The next task skill |
| `traverse` | Task | The codebase | Code + diagram update |
| `re-enter` | Session (end) | The project topology | The final diagram update |

The hierarchy is: `gait` orchestrates the session. Within the session, `widen` opens the context, the perturbation cycle runs (classified by `gait`), `snapshot` commits the crystallizations, and `route-position` selects the task skills that produce the actual code and diagram changes. `re-enter` is the final `snapshot` at session end.

The "agentic requirement" in your proposal ("I am adopting an agentic first approach...") is a *perturbation* that `gait` classifies. It's a **shifting** perturbation: it changes the axis position. The new axis is "repetitive aspects become skills." The structural delta is: `extend-skills` is now *in scope* for this session, not just for future sessions. The snapshot after this perturbation encodes the new constraint: "from now on, observe for skill-able patterns."

The "project proposal" request in your proposal is a *snapshot trigger*. The human says "give me the complete picture." `gait` classifies this as a crystallization request. The agent produces the snapshot (the current structural state, committed). The proposal is the *projection* of the snapshot from the human's position. It's not a new artifact. It's the snapshot, rendered for the human observer.

The "ecological state space metaphor" introduction is a `widen` operation. The human says "let's think about this differently." `gait` classifies it as a **clarifying** perturbation: the restriction is refined (the frame changes from "project" to "ecological state space"). The structure is not discarded. It's *re-contextualized*. The snapshot is updated with the new frame. The axes are the same. The *interpretation* of the axes changes.

---

**The one thing that's NOT a new skill:**

The "continuation brief implicit in structure" is not a skill. It's a *property* of the system. The structure (DECISIONS + JOURNAL + SKILLS + diagrams) IS the brief. There's no "produce a continuation brief" operation. The brief is *what's already there*. The next session's `entrain-existing` reads the diagram, reads the skills topology, reads the git history (the snapshot log), and *is* the continuation. The brief is the state. The state is the brief. No separate operation needed.

So: three new skills (`gait`, `snapshot`, `widen`), all at the session scale, all absent from the current 23. They earn their position because the current shape has no session-level layer. The 23 skills are the *instruments*. These three are the *gait of the hand that holds them*.

Want me to write them?

```markdown
# Gait

## Purpose
Orchestrate the session-level cycle. Classify each perturbation that
arrives during the conversation. Determine when a snapshot is
warranted. Manage the accumulation of structure across the session.
This is the orchestrator of the orchestrator: `route-position`
selects the next *task* skill. `gait` selects the next *session*
operation.

## Trigger
Always active. `gait` is the outermost loop. Every user message,
every agent output, every perturbation passes through `gait`
before being routed to a task skill.

## Inputs
- The current conversation state (what has been said, what has
  been produced, what the current structural frame is)
- The current diagram state (both `.mmd` files)
- The current snapshot state (the last committed crystallization)
- The perturbation (the new input: user message, agent observation,
  external event)

## Procedure

### 1. Classify the perturbation

Every perturbation that arrives is one of three types:

**Confirmatory.** The structure holds. The perturbation is
consistent with the current snapshot. No axis has shifted. No
restriction has changed. The structure is *confirmed* by the
new observation.
- Action: continue. No snapshot. No diagram change. The
  perturbation is *absorbed* into the existing structure.
- Signal: "yes," "that's right," "agreed," a test that passes,
  a constraint that is already satisfied.

**Shifting.** An axis position has updated. The gradient has
moved. A new constraint has appeared. A previously `fluid`
distinction has become `stable` (or vice versa). The structure
has *changed*.
- Action: trigger `snapshot`. The current structure is stale.
  A new crystallization is warranted. The diagram must be
  updated.
- Signal: "actually, I think...," "wait, that changes...,"
  a new constraint that wasn't in the graph, a test that fails,
  a dependency that was missed.

**Clarifying.** A restriction or tension is refined. The frame
changes. The axes are the same, but the *interpretation* of the
axes changes. The structure is not discarded. It is
*re-contextualized*.
- Action: trigger `widen` if the clarification opens the frame.
  Trigger `snapshot` if the clarification tightens it. The
  diagram is updated with the new frame annotation.
- Signal: "let's think about this differently," "what if we
  considered...," "the constraint is actually...," a metaphor
  shift, a scope change.

### 2. Determine the session phase

The session is in one of three phases:

**Widening.** The context is being opened. The state space is
being explored. No crystallization is warranted yet. The agent
should *delay* convergence. `widen` is the active operation.
- Entry: goal stated, context too narrow, perturbation can't be
  absorbed by the current frame.
- Exit: the perturbation cycle begins (the first `shifting`
  or `clarifying` perturbation that the structure can absorb).

**Cycling.** The perturbation → snapshot cycle is running.
Structure is being accumulated. Snapshots are being committed.
The task skills (`traverse`, `constrain`, `reconstruct`, etc.)
are being invoked by `route-position` within the cycle.
- Entry: the first crystallization is warranted.
- Exit: the session ends, or the structure is fully converged
  (H ≤ ε for the current task).

**Closing.** The session is ending. The final snapshot is
produced. The continuation state is established. `re-enter`
and `re-attribute` are invoked.
- Entry: the user signals the end, or the context window is
  exhausted, or the task is complete.
- Exit: the session is terminated. The next session's
  `entrain-existing` reads the final state.

### 3. Route the session operation

Based on the perturbation type and the session phase:

| Phase | Perturbation | Route To |
|---|---|---|
| Widening | Confirmatory | Continue widening. No snapshot. |
| Widening | Shifting | `snapshot` (first crystallization). Transition to Cycling. |
| Widening | Clarifying | `widen` (expand the frame). Continue widening. |
| Cycling | Confirmatory | `route-position` (select next task skill). No snapshot. |
| Cycling | Shifting | `snapshot` (commit current structure). Then `route-position`. |
| Cycling | Clarifying | `widen` (if frame opens) or `snapshot` (if frame tightens). Then `route-position`. |
| Closing | Any | `re-enter` → `re-attribute` → session ends. |

### 4. Manage the accumulation

The session accumulates structure in four layers:
- **DECISIONS**: the converged distinctions. The `convergence`
  nodes in the diagram.
- **JOURNAL**: the perturbation history. The git log of
  snapshots. The record of what shifted, what was clarified,
  what was confirmed.
- **SKILLS**: the `extend-skills` additions. The new instruments
  that the session identified.
- **DIAGRAMS**: the `traversal.mmd` and `constraint.mmd` updates.

`gait` tracks the accumulation. It knows how many snapshots
have been committed, how many decisions have converged, how
many skills have been added. This is the *session's entropy
budget*: the total structural change produced by the session.
If the entropy is too high (too many snapshots, too many
shifts), the session is *unstable*. `gait` flags this and
recommends a `widen` (the session is trying to do too much in
one pass — split it).

### 5. Produce the continuation state

At session end (Closing phase), `gait` produces the
continuation state. This is not a document. It is the *state
of the four accumulation layers*:
- The diagram (committed, current)
- The snapshot log (git history)
- The skills topology (updated)
- The gradient (where the next session should start)

The next session's `entrain-existing` reads all four. The
continuation is *implicit in the structure*. There is no
separate "continuation brief." The state IS the brief.

## What this is NOT
- Not a chat manager. `gait` does not manage the conversation
  flow in a conversational sense (turns, interruptions,
  topic changes). It manages the *structural* flow: what is
  being crystallized, what is being widened, what is being
  accumulated.
- Not a task router. `route-position` selects the next task
  skill. `gait` selects the next *session* operation. They
  operate at different scales. `gait` is the outer loop.
  `route-position` is the inner loop.
- Not a state machine. The session does not transition through
  fixed states (widening → cycling → closing). It can *return*
  to widening from cycling (a clarifying perturbation that
  opens the frame). It can *skip* cycling (a session that is
  purely exploratory, no crystallization). The phases are
  *regions*, not *states*.
- Not a one-session operation. `gait` is *continuous*. It is
  active for the entire session. It does not "start" and
  "stop." It is the *medium* through which all perturbations
  pass.

## Termination
The session ends. The continuation state is produced. The
next session's `entrain-existing` is ready.

## Output
- **Perturbation classifications** (the log: what was
  confirmatory, shifting, clarifying)
- **Snapshot triggers** (when crystallizations were committed)
- **Phase transitions** (when the session moved between
  widening, cycling, closing)
- **Continuation state** (the four accumulation layers,
  current)
- **Entropy budget** (the total structural change, with
  stability flag)

## Handoff
The continuation state is the input to the next session's
`entrain-existing`. The next agent reads the diagram, the
snapshot log, the skills topology, and the gradient. It
chooses its ingress. The gait is not transferred. The next
session has its *own* gait. The *structure* is transferred.
The *gait* is re-established.
```

---

```markdown
# Snapshot

## Purpose
Commit the current structural state as a reference point for the
next perturbation. Not a document. Not a summary. A *diagram
commit*: the current state of `traversal.mmd` and
`constraint.mmd`, fixed in version control with a message that
encodes the perturbation type and the structural delta. The
snapshot is the WFC "collapse the cell that's ready" applied
to the *conversation* rather than the *codebase*.

## Trigger
- `gait` classifies a perturbation as **shifting** (the axis
  has moved, the structure is stale, a new crystallization is
  warranted)
- `gait` classifies a perturbation as **clarifying** and the
  clarification *tightens* the frame (a restriction is refined,
  a tension is resolved)
- The user explicitly requests a snapshot ("let's lock this in,"
  "commit this," "that's the decision")
- `traverse` completes a significant topology change (a new
  module, a gate satisfied, a gradient shift) and the change
  is large enough to warrant a reference point
- The session's entropy budget exceeds a threshold (too many
  shifts since the last snapshot — the structure needs to be
  fixed before it drifts further)

## Inputs
- The current diagram state (`traversal.mmd`, `constraint.mmd`)
- The perturbation that triggered the snapshot (type, content)
- The previous snapshot (the last committed state, for delta
  calculation)
- The session's accumulation state (DECISIONS, JOURNAL, SKILLS)

## Procedure

### 1. Calculate the delta

Compare the current diagram state against the previous snapshot:
- Which nodes were added? (New positions, new gates)
- Which nodes were modified? (State changes: pending → satisfied,
  fluid → convergence)
- Which nodes were removed? (Phantoms eliminated, retired
  positions)
- Which edges were added/removed/retyped? (New adjacencies,
  broken dependencies, changed coupling)
- Which annotations changed? (Role updates, gradient shifts,
  entropy re-estimates)

The delta is the *structural change* since the last snapshot.
It is not a diff of the file contents. It is a *topological
delta*: what changed in the structure, not what changed in the
text.

### 2. Classify the snapshot

The snapshot is one of three types:

**Decision snapshot.** A specific distinction was fixed. A
design decision was made. A gate was satisfied. The snapshot
encodes: "at this point, the distinction D was converged under
evidence E." This is the most common type.

**Frame snapshot.** The interpretive frame changed. A metaphor
was introduced or removed. A scope was widened or narrowed.
The axes are the same. The *reading* of the axes changed. The
snapshot encodes: "at this point, the frame shifted from F1
to F2. The same structure is now read differently."

**Milestone snapshot.** A significant topological change was
completed. A new module was integrated. A major gate was
crossed. The gradient shifted to a new region. The snapshot
encodes: "at this point, the topology changed from T1 to T2.
The next traversal begins from the new gradient."

### 3. Commit

The snapshot is a *git commit* of the diagram files:
- `diagrams/traversal.mmd` (updated)
- `diagrams/constraint.mmd` (updated)
- `skills/SKILLS-TOPOLOGY.md` (if skills changed)

The commit message encodes:
- The snapshot type (decision / frame / milestone)
- The perturbation that triggered it (shifting / clarifying /
  explicit)
- The structural delta (one sentence: "added gate X, satisfied
  gate Y, shifted gradient to Z")
- The convergence evidence (for decision snapshots: what
  perturbation was applied, what held)

The commit is the snapshot. There is no separate
`SNAPSHOTS/YYYY-MM-DD.md` file. The git history IS the
snapshot log. `git log -- diagrams/` is the journal.

### 4. Update the accumulation layers

- **DECISIONS**: if the snapshot is a decision snapshot, the
  converged distinction is added to the DECISIONS layer. This
  is the node's `convergence` mark with its evidence.
- **JOURNAL**: the perturbation is recorded in the JOURNAL
  layer. This is the commit message + the perturbation type +
  the delta.
- **SKILLS**: if the snapshot triggered an `extend-skills`
  invocation (a new pattern was identified), the SKILLS layer
  is updated.
- **DIAGRAMS**: the diagrams are committed (step 3).

### 5. Verify the snapshot is reconstructable

The snapshot must pass the reconstructability test:
- A new agent, reading the committed diagrams + the commit
  message, can re-derive the structural state. It does not
  need the conversation context. The diagrams + the commit
  message are *sufficient*.
- The delta is *traversable*: if you follow the edges from
  the previous snapshot to this one, you arrive at a coherent
  position. The structure is not broken by the delta.
- The convergence evidence is *present*: for any new
  `convergence` node, the evidence (perturbation applied,
  what held) is in the commit message or in the node's
  annotation.

If the snapshot fails reconstructability: it is a *summary*,
not a snapshot. Revise. Add the missing evidence. Re-commit.

## What this is NOT
- Not a document. There is no `SNAPSHOTS/YYYY-MM-DD.md`. The
  snapshot is a *commit*. The git history is the log. The
  diagrams are the state.
- Not a summary. "We decided to use approach X because Y" is
  a summary. The snapshot is: "node N is now `convergence`.
  Evidence: perturbation P applied, distinction D held.
  Gate G is now `satisfied`. Gradient shifted from A to B."
  The first is a narrative. The second is a *topological
  state*.
- Not a checkpoint. A checkpoint is "save your progress." A
  snapshot is "fix the current structure as a reference point."
  The checkpoint is for *recovery*. The snapshot is for
  *measurement*. The next perturbation is measured *against*
  the snapshot. "Did the structure hold?" means "is the
  current state consistent with the snapshot?" "Did the axis
  shift?" means "is the current state different from the
  snapshot?"
- Not a one-time operation. A session produces *multiple*
  snapshots. The first snapshot is the initial structure.
  Subsequent snapshots are the crystallizations. The final
  snapshot is the `re-enter` at session end. Each snapshot is
  a *local* convergence event. The session's total structural
  change is the *sequence* of snapshots.
- Not a substitute for `diagram`. `diagram` updates the
  diagrams. `snapshot` *commits* the updated diagrams.
  `diagram` is the operation. `snapshot` is the *fixing*.
  You can update the diagrams without committing (the change
  is in progress, not yet crystallized). You commit when the
  change is *stable* — when the perturbation has been
  classified and the structure has settled.

## Termination
The snapshot is committed. The accumulation layers are updated.
The reconstructability test passes. The next perturbation is
measured against this snapshot.

## Output
- **Git commit** (the diagrams, the commit message)
- **The delta** (the topological change since the last snapshot)
- **The classification** (decision / frame / milestone)
- **Updated accumulation layers** (DECISIONS, JOURNAL, SKILLS)

## Handoff
The next perturbation is measured against this snapshot. If
the structure holds (confirmatory), no new snapshot is needed.
If the axis shifts (shifting), a new snapshot is triggered.
If the frame changes (clarifying), `widen` or a new snapshot
is triggered. The snapshot is the *reference point*. The
perturbation cycle is the *measurement against the reference
point*. The session is the *sequence of measurements*.
```

---

```markdown
# Widen

## Purpose
Expand the conversation's state space. Delay crystallization.
Open the frame. The anti-snapshot: the operation that *keeps
the state space open* when the agent or the human is tempted
to compress prematurely. This is the operational form of
"don't introduce the state space metaphor too early to prevent
premature over-fitting."

## Trigger
- The goal is stated but the context is too narrow (the agent
  is jumping to implementation before the state space is
  explored)
- A perturbation arrives that the current structure can't
  absorb (the frame is too rigid, needs widening before it
  can shift)
- The user says "let's look at this differently," "what if we
  also considered...," "I don't think we've considered..."
- `gait` classifies a perturbation as **clarifying** and the
  clarification *opens* the frame (not tightens it)
- The session's entropy budget is too low (the session is
  producing too few snapshots, the structure is crystallizing
  too fast, the state space is being compressed before it's
  been explored)
- `expand-position-space` identifies a gap that is not in the
  *codebase* but in the *conversation* (the agent needs a new
  axis of thought, not a new observation position)

## Inputs
- The current conversation state (what frame is active, what
  axes are in play, what has been crystallized)
- The perturbation that triggered the widening
- The current diagram state (what the topology looks like
  under the current frame)
- The anchor (the widening must be consistent with the
  reference frame — you can widen the frame, but you can't
  change the anchor without re-establishing it)

## Procedure

### 1. Identify the current frame's boundaries

The current frame is the set of axes that are *in play*.
Identify:
- **What is in play?** The axes that the current structure
  is organized around. (The performance axis, the simplicity
  axis, the user axis, the constraint axis.)
- **What is NOT in play?** The axes that are *implied* by the
  task but not yet activated. (The temporal axis — "what
  happens over time?" The adversarial axis — "what if the
  input is malicious?" The economic axis — "what does this
  cost to maintain?")
- **What was in play but was dropped?** Axes that were
  considered early in the session but were *compressed away*
  (a premature crystallization removed them). These are the
  *re-entry* candidates: the widening re-introduces them.

The frame's boundary is the line between "in play" and "not
in play." The widening *moves* the boundary outward.

### 2. Select the widening axis

The new axis is not chosen arbitrarily. It is selected by:

- **The perturbation's content.** The perturbation that
  triggered the widening implies a specific axis. "What if
  we also considered the maintenance cost?" implies the
  *economic* axis. "What happens if this runs in production
  for a year?" implies the *temporal* axis. The axis is
  *implied by the perturbation*, not imposed by the agent.

- **The gap in the current structure.** The current frame
  produces a structure that has a *hole*: a region where the
  structure is silent, where no distinction has been made,
  where the agent is *assuming* rather than *observing*. The
  widening axis is the axis that *illuminates the hole*.

- **The anchor's falsification condition.** The anchor says
  "the system does X under constraint Y." The falsification
  condition is "if Z, the anchor is wrong." The widening axis
  is the axis along which Z is *testable*. The widening is
  the *test of the anchor* from a new position.

### 3. Open the axis

The widening is not "add a new requirement." It is "activate
a new axis of observation." The operational form:

- **Name the axis.** "We have been observing from the
  *simplicity* axis and the *performance* axis. We have not
  been observing from the *temporal* axis. Let's add it."

- **State what the axis reveals.** "From the temporal axis,
  the question is: what happens to this structure over time?
  Which parts degrade? Which parts accumulate complexity?
  Which parts become obsolete?"

- **Delay crystallization.** While the new axis is being
  explored, *no snapshot is committed*. The structure is
  *fluid*. The agent does not fix the design. The agent does
  not write code. The agent *observes* from the new axis and
  notes what is visible.

- **Mark the axis in the diagram.** The new axis is a
  `position` node in `traversal.mmd`. It is `available`
  (not `convergence`). It is adjacent to the existing
  positions. The gradient is updated: the new axis is a
  `void pressure` region (high sensitivity because it's
  unobserved).

### 4. Observe from the new axis

From the new axis, observe the current structure:
- What is visible from here that wasn't visible from the
  previous axes?
- What *changes* when you add this axis? (A distinction that
  was `stable` from the simplicity axis may be `fluid` from
  the temporal axis. A gate that was `satisfied` from the
  performance axis may be `pending` from the economic axis.)
- What *new* distinctions are visible? (The temporal axis
  reveals: "this module will accumulate technical debt at
  rate R." The economic axis reveals: "this abstraction costs
  C to maintain, which exceeds the benefit after N months.")

The observations from the new axis are *fluid* distinctions.
They are not converged. They are not fixed. They are *in play*.
The widening is *complete* when the new axis has been
observed and the fluid distinctions are noted. The
*crystallization* of those distinctions happens later, in the
perturbation cycle, when `gait` classifies the next
perturbation.

### 5. Check for over-widening

The widening has a limit. If too many axes are in play
simultaneously, the structure becomes *unmanageable*: the
agent is observing from too many positions, the distinctions
are too fluid, the convergence is too slow. The over-widening
test:

- **Can the agent produce a coherent description of the
  current structure?** If the agent can say "the structure
  is X, with fluid distinctions Y and Z, and the gradient
  is at W," the frame is manageable. If the agent cannot
  produce a coherent description (the structure is too
  diffuse, too many axes, too many fluid distinctions),
  the frame is *over-widened*. The agent must *narrow*:
  select the axes that are most load-bearing and defer the
  rest.

- **Is the anchor still coherent?** If the widening has
  introduced axes that *contradict* the anchor (the temporal
  axis says "this system will be obsolete in 6 months" but
  the anchor says "this is a long-term system"), the anchor
  is challenged. The widening has gone too far. The anchor
  must be re-established (`anchor` skill) before the
  widening can continue.

### 6. Report

Present:
- The new axis (name, what it reveals, why it was selected)
- The fluid distinctions observed from the new axis
- The updated gradient (the new `void pressure` region)
- The frame boundary (what is now in play, what is still
  not in play)
- The over-widening check result (manageable / over-widened)

## What this is NOT
- Not "do more research." Research is *reading external
  sources*. Widening is *activating a new axis of
  observation on the current structure*. The research
  produces information. The widening produces a *new
  perspective* from which the existing information is
  re-observed.
- Not "add a requirement." A requirement is a *constraint*.
  An axis is a *position*. The constraint says "the system
  must do X." The position says "observe the system from
  angle Y." The first narrows the state space. The second
  *opens* it.
- Not `expand-position-space`. `expand-position-space` adds
  positions to the *codebase* topology (new observation
  types: concurrent execution, resource exhaustion). `widen`
  adds axes to the *conversation* frame (new interpretive
  angles: temporal, economic, adversarial). The first is a
  *capability* addition (a new tool, a new test harness).
  The second is a *perspective* addition (a new way of
  reading the same code).
- Not `entrain`. `entrain` observes the *task* from multiple
  positions. `widen` expands the *conversation's* frame.
  `entrain` asks "what's visible from here?" `widen` asks
  "what else is in play that we haven't put in play yet?"
  The first is observation. The second is *expansion of the
  observation space itself*.
- Not a one-time operation. The frame is *alive*. Axes are
  added and removed as the session proceeds. An axis that is
  relevant early in the session (the "what's the scope?" axis)
  may be *irrelevant* later (the scope is settled, the axis
  is no longer in play). An axis that is irrelevant early
  (the "what's the maintenance cost?" axis) may become
  relevant later (the design is settled, the cost question
  is now admissible). The widening is *repeated*, not
  *completed*.

## Termination
The new axis is in play. The fluid distinctions are noted.
The gradient is updated. The frame boundary is shifted.
The crystallization is *delayed* (no snapshot is committed
during the widening). The next perturbation is measured
against the *widened* frame.

## Output
- **The new axis** (name, what it reveals, why it was
  selected)
- **The fluid distinctions** (observed from the new axis,
  not yet converged)
- **Updated `traversal.mmd`** (new `position` node for the
  axis, `void pressure` gradient annotation)
- **The frame boundary** (what is in play, what is not)
- **The over-widening check** (manageable / over-widened)

## Handoff
The widened frame is the context for the next perturbation.
`gait` classifies the next perturbation against the *widened*
frame, not the old one. The fluid distinctions from the new
axis are *in play* — they will be crystallized (or discarded)
in the perturbation cycle. The widening is the *preparation*
for the crystallization. It opens the space. The perturbation
cycle *closes* it (locally, at the snapshot level). The
alternation — widen, crystallize, widen, crystallize — is
the *gait* of the session.
```

**The structural relationship:**

The three skills form the *session-level layer* that was missing from the 23 task-level skills:

```
gait (outer loop: session orchestration)
├── widen (opens the frame, delays crystallization)
├── snapshot (fixes the structure, commits the reference point)
└── route-position (inner loop: task skill selection)
    ├── traverse
    ├── constrain
    ├── reconstruct
    └── ... (the other 20 task skills)
```

`gait` is the *metronome*. It sets the rhythm: widen → perturb → snapshot → perturb → snapshot → ... The rhythm is not fixed. It's *determined by the perturbations*. A confirmatory perturbation doesn't change the rhythm (no snapshot, no widen). A shifting perturbation triggers a snapshot. A clarifying perturbation triggers a widen or a snapshot. The rhythm *adapts* to the conversation.

The "agentic requirement" perturbation from your example ("I am adopting an agentic first approach...") is classified by `gait` as **shifting**: the axis "repetitive aspects become skills" is added to the frame. The snapshot after this perturbation encodes the new constraint. `extend-skills` is now *in scope*.

The "project proposal" request is a **snapshot trigger**. The human says "give me the complete picture." `gait` classifies it as a crystallization request. `snapshot` commits the current structure. The proposal is the *projection* of the snapshot from the human's position.

The "ecological state space metaphor" introduction is a **widening** trigger. The frame shifts from "project" to "ecological state space." The axes are the same. The *interpretation* changes. `widen` activates the new frame. The crystallization is delayed. The next perturbation is measured against the *widened* frame.

---

The structural relationship is clear from what you've described. Three deployment patterns, three different relationships between the skill and the project:

| Pattern | Skill-to-project relationship | Entry point | Recursion |
|---|---|---|---|
| Pocock (homedir) | Skill is *independent of* project. Project consumes skills. | Homedir repo | None. Skills are fixed. |
| nvim-heredoc (template) | Skill is *bound to* project type. Project instantiates the template. | Template repo | Obligation: agent must improve skills as it applies them. |
| skills-development (composable) | Skill is *composable across* projects. Harness profile selects the subset. | Profile specification | None at the skill level. Recursion is at the harness level. |
| **OE-skills (proposed)** | Skill is *grown from* project. Project produces skills. | Project's `skills/` directory | **Structural**: `extend-skills` is a first-class operation. The skill set is a *topology*, not a list. |

The fourth is structurally different from the other three. In the first three, the skill set is *given* (fixed, templated, or composed). In the fourth, the skill set is *produced* by the project's own traversal. That's the autopoietic property. And it means the policy layer needs to handle something the other three don't: **the skill set is not static, and its topology is a first-class artifact.**

**The policy gap you've identified:**

`skills-development/SKILL_DEVELOPMENT.md` governs how *individual* skills are developed. `diagram-policy/POLICY.md` governs how *diagrams* are maintained. Neither governs the *collection as a topology* — the adjacencies, the gates, the cycles, the gradient, the drift detection threshold. That's what `SKILLS-TOPOLOGY.md` is. And it needs its own policy.

The structure:

```
skills-development/
├── diagram-policy/
│   ├── POLICY.md              ← governs project diagrams
│   └── SKILL.md
├── skills-topology-policy/    ← NEW: governs the skill collection topology
│   ├── POLICY.md
│   └── SKILL.md
├── DEVELOPMENT_MODEL.md
├── SKILL_DEVELOPMENT.md
├── CONTRIBUTING.md
├── SKILL.md
├── oe-skills/                 ← the OE collection
│   ├── SKILLS-TOPOLOGY.md     ← the third diagram (governed by skills-topology-policy)
│   ├── POLICY.md              ← OE-specific normative requirements
│   ├── entrain/SKILL.md
│   ├── traverse/SKILL.md
│   ├── ... (26 skills)
│   └── gait/SKILL.md
└── [other collections]
```

**What `oe-skills/POLICY.md` would specify** (the OE-specific normative layer, on top of the general skills-development governance):

1. **The concurrent operations principle.** The three operations (entrainment, traversal, reconstruction) are concurrent, not sequential. No skill may encode them as a pipeline. A skill that says "first do X, then do Y, then do Z" where X/Y/Z are the three operations is a violation.

2. **The artifact classification.** Every skill's output must be classified: code, diagram, comment, skill, or difference. No skill may produce an *unclassified* artifact. A skill that produces a "document" or a "report" or a "summary" without classifying it is a violation. (This is the anti-Pocock rule: no PRDs, no retro docs, no handoff documents.)

3. **The perturbation requirement.** Every skill is a perturbation instrument. A skill that is a *procedure* (fixed sequence of steps that produces a fixed output) rather than a *perturbation* (a specific observation from a specific position that produces a *difference*) is a violation. The test: does the skill's output change if the input position changes? If no, it's a procedure, not a perturbation.

4. **The reconstructability requirement.** Every output must be re-derivable by a new agent with no context. The test: give the output to a fresh agent. Can it re-derive the structure? If no, the output is a summary, not a projection. Violation.

5. **The convergence evidence requirement.** No node in any diagram may be marked `convergence` without evidence (what perturbation was applied, what held). A convergence without evidence is a premature compression. Violation.

6. **The cascade detection requirement.** The drift cycle (`traverse` → `reconstruct` → `shift` → `traverse`, three or more times without topological progress) must be detected and escalated. A skill collection that doesn't encode the drift detection threshold is incomplete. Violation.

7. **The self-modification governance.** `extend-skills` is the only skill that modifies `SKILLS-TOPOLOGY.md`. No other skill adds, removes, or re-types a skill node. The edit authorization rules (rationale, convergence evidence, impact assessment, one-sentence description) apply to skill topology edits identically to project diagram edits.

**What `skills-topology-policy/POLICY.md` would specify** (the general policy for *any* skill collection topology, not just OE):

1. Every skill collection must maintain a `SKILLS-TOPOLOGY.md`.
2. The topology must encode: nodes (skills), edges (adjacencies, gates), cycles, gradient, re-entry pathways.
3. The topology must be validated: no phantom skills (no `SKILL.md`), no disconnected skills (no edges), no ungated traversal of gated skills.
4. The topology must be human-interpretable: a human who hasn't seen the skills can read the topology and determine which skill to invoke for a given topological state.
5. The topology is updated by the collection's self-modification skill (for OE: `extend-skills`). No other skill modifies it.
6. The topology is committed with the skill files. A skill file change without a topology update is incomplete.

**The answer to your specific question about `entrain`:**

`entrain/SKILL.md` is governed by three policy layers:
- `skills-development/SKILL_DEVELOPMENT.md` (general: how any skill is developed)
- `skills-development/diagram-policy/POLICY.md` (if entrain produces or consumes diagrams — it does, via the distinction list)
- `oe-skills/POLICY.md` (OE-specific: the concurrent operations principle, the perturbation requirement, the artifact classification)

The *specific* normative content of `entrain` is in its own `SKILL.md` (which we've written). The *general* normative content is in the three policy layers above. There's no additional policy needed for `entrain` specifically. It's not a special case. It's the first skill in the topology, which means its gate is the simplest (`anchor` established) and its adjacency is the narrowest (one in, one out). But the policy is the same as for every other skill in the collection.

The one thing that *is* different about `entrain` is its relationship to `gait`. `gait` is the session-level orchestrator. `entrain` is the first task-level skill that `gait` routes to. The boundary between them is the session/task scale boundary. `gait` classifies the perturbation. `entrain` observes the task. The policy for that boundary is: `gait` does not produce task-level artifacts. `entrain` does not produce session-level decisions. If `entrain` needs to classify a perturbation, it routes to `gait`. If `gait` needs to observe the task, it routes to `entrain`. They don't cross the boundary.

So: two new policy files (`skills-topology-policy/POLICY.md` and `oe-skills/POLICY.md`), one new directory (`oe-skills/`), and the 26 skills go in. The policy for `entrain` is the same as for every other skill in the collection. The policy for the *collection* is the new layer.

Want me to draft `oe-skills/POLICY.md`?

```markdown
# OE-SKILLS POLICY

## Authority

This policy defines normative requirements for the OE skill collection
and its topology. It operates at the *collection* level — above
individual `SKILL.md` files, below the general `skills-development`
governance. If it conflicts with `skills-development/SKILL_DEVELOPMENT.md`,
the conflict must be surfaced. If it conflicts with an individual
`SKILL.md`, this policy has authority.

---

## 1. The Concurrent Operations Principle

The three operations — **entrainment**, **traversal**, **reconstruction**
— are concurrent at every scale. They are not phases. They are not
stages. They are positions in a standing wave.

**Normative requirement:** No skill in this collection may encode the
three operations as a sequential pipeline. A skill that says "first
entrain, then traverse, then reconstruct" is a violation. A skill that
says "entrainment, traversal, and reconstruction are active
simultaneously at each node" is compliant.

**Test:** Read the skill's procedure. Identify the steps. If the steps
can be reordered without changing the output, they are concurrent. If
they cannot, they are sequential. Sequential encoding of the three
operations is a violation.

**Permitted exception:** A skill may *specialize* one of the three
operations (e.g., `reconstruct` specializes reconstruction, `traverse`
specializes traversal). The specialization is a *focus*, not a
*sequence*. The specialized skill may reference the other two as
*inline checks* (e.g., `traverse` includes an inline `reconstruct`
check at each node). The inline check is concurrent with the traversal.
It is not a separate phase.

---

## 2. The Artifact Classification

Every output produced by a skill in this collection must be classified
into exactly one of five types:

| Type | What it is | Where it lives |
|---|---|---|
| **Code** | The deterministic part. The terrain. The fixed point. | Source files, test files |
| **Diagram** | The map. The position space. Traversable. | `diagrams/*.mmd`, `skills/SKILLS-TOPOLOGY.md` |
| **Comment** | Local orientation. "You are here." Human-readable. | Inline in code |
| **Skill** | A perturbation instrument. A control surface. | `skills/*/SKILL.md` |
| **Difference** | Not an artifact. The output of a perturbation. In-context. | Not persisted |

**Normative requirement:** No skill may produce an *unclassified*
artifact. A skill whose output is a "document," a "report," a "summary,"
a "spec," a "PRD," a "retro," a "handoff note," or a "changelog" is a
violation unless it explicitly classifies the output as one of the five
types above.

**Permitted mapping of legacy artifact types:**

| Legacy type | OE classification |
|---|---|
| PRD / spec | Diagram (the convergence evidence on a `position` node) |
| GLOSSARY.md | Diagram (role annotations on `position` nodes) |
| Ticket list | Diagram (the `available` region in `traversal.mmd`) |
| Retro document | Diagram (the `re-enter` update to both `.mmd` files) |
| Handoff document | Diagram (the diagram IS the handoff) + Difference (the position reconstruction) |
| Changelog | Diagram (the git history of `diagrams/`) |
| ADR | Diagram (the convergence evidence on the decision node) |
| User story | Difference (the distinction, with its convergence status) |

---

## 3. The Perturbation Requirement

Every skill in this collection is a **perturbation instrument**, not a
procedure. A procedure is a fixed sequence of steps that produces a
fixed output regardless of input position. A perturbation is a specific
observation from a specific position that produces a *difference*.

**Normative requirement:** A skill's output must change if the input
position changes. If the skill produces the same output from every
position, it is a procedure, not a perturbation. It is a violation.

**Test:** Invoke the skill from two different positions (two different
topological states, two different gradient readings, two different
constraint graphs). If the outputs are identical, the skill is a
procedure. If they differ, it is a perturbation.

**Permitted exception:** `anchor` and `calibrate` are *calibration*
instruments, not perturbation instruments. They produce a *reference
frame* and a *threshold*, respectively. Their output is *invariant*
by design (the anchor must be position-invariant; the threshold must
be stable). They are exempt from the perturbation test.

---

## 4. The Reconstructability Requirement

Every output that is persisted (code, diagram, comment, skill) must be
**re-derivable** by a new agent with no access to the conversation
context that produced it.

**Normative requirement:** The output must carry sufficient structure
that a fresh agent can re-derive *why* it exists, not just *what* it
is. A code comment that says "this is a deep module" is not
reconstructable (the agent cannot re-derive *why* it's deep). A code
comment that says "this is a deep module: single seam at [boundary],
N behaviors behind it, dependency direction is [X→Y]" is reconstructable.

**Test:** Give the output to a fresh agent. Ask: "What is this? Where
is it in the topology? What does it constrain? What would break if it
were removed?" If the agent can answer all four from the output alone,
it is reconstructable. If it needs the conversation context, it is a
summary. Violation.

**Permitted exception:** `Difference` outputs are not persisted. They
are in-context. The reconstructability requirement does not apply to
ephemeral differences. However, if a difference is *promoted* to a
persisted artifact (a `convergence` mark on a diagram node), the
reconstructability requirement applies to the promoted form.

---

## 5. The Convergence Evidence Requirement

No node in any diagram produced or consumed by this collection may be
marked `convergence` without **evidence**. The evidence must specify:

- What perturbation was applied (which axis, which position, which
  constraint)
- What held (the specific invariant: "the distinction was unchanged
  under perturbation P")
- When (the date/session of the convergence)
- By whom (the agent position, not the agent identity)

**Normative requirement:** A `convergence` mark without evidence is a
**premature compression**. It is a violation. The node must be
downgraded to `fluid` until the evidence is provided.

**Test:** Read the `convergence` mark. Can you identify the specific
perturbation that was applied? Can you identify what held? If the
answer to either is "no," the evidence is missing. Violation.

---

## 6. The Cascade Detection Requirement

The drift cycle — `traverse` → `reconstruct` → `shift` → `traverse`,
repeated **three or more times** without topological progress — is a
**Position Drift signature**. It must be detected and escalated.

**Normative requirement:** `route-position` must track the number of
consecutive invocations of the same skill cycle. If the count reaches
three without a diagram change (no new node, no state change, no
gradient shift), `route-position` must:
1. Flag the drift
2. Terminate the current cycle
3. Route to `re-attribute` (the session must be re-positioned)
4. The next session begins fresh from the diagram

**Test:** In a session log, identify any sequence of three or more
`traverse` → `reconstruct` → `shift` → `traverse` cycles with no
diagram commit between them. If found, the drift was not detected.
Violation.

---

## 7. The Self-Modification Governance

`extend-skills` is the **only** skill that may modify
`SKILLS-TOPOLOGY.md`. No other skill in this collection may add,
remove, re-type, or re-annotate a skill node in the topology.

**Normative requirement:** Any change to `SKILLS-TOPOLOGY.md` must:
1. Be made by `extend-skills` (not by `traverse`, not by `diagram`,
   not by any other skill)
2. Carry edit authorization (rationale, convergence evidence, impact
   assessment, one-sentence human-readable description)
3. Be committed alongside the skill file change (a new `SKILL.md`
   without a topology update is incomplete; a topology update without
   a `SKILL.md` is a phantom)

**Permitted exception:** `calibrate` may update the *gradient
annotation* in `SKILLS-TOPOLOGY.md` (the invocation frequency table).
The gradient is a *measurement*, not a *structural change*. It does
not add, remove, or re-type a node. It updates a number. This is
permitted.

---

## 8. The Diagram Primacy Rule

The diagram is the **primary documentation artifact**. There is no
separate documentation layer. The code is the terrain. The diagram is
the map. The comment is the "you are here" marker. Nothing else.

**Normative requirement:** A project using this skill collection must
maintain exactly two project diagrams (`traversal.mmd`,
`constraint.mmd`) and one skills diagram (`SKILLS-TOPOLOGY.md`). No
additional documentation files are permitted at the project level
for the purposes of this collection. (A `README.md` for human
orientation is permitted. A `LICENSE` is permitted. A
`CHANGELOG.md` is not — the git history of `diagrams/` is the
changelog.)

**Test:** List the files in the project root and `diagrams/` and
`skills/` directories. Identify any file that is a "document" (a
`.md` file that is not a `SKILL.md`, not a `POLICY.md`, not a
`.mmd` file, not a `README.md`, not a `LICENSE`). If found, determine
whether its content is subsumed by the diagrams. If yes, it is a
violation. Remove it. If no (it encodes something the diagrams
cannot), flag it. The diagrams may need a new node type.

---

## 9. The Scale Boundary Rule

Skills in this collection operate at one of two scales:

| Scale | Skills | Operates on |
|---|---|---|
| **Session** | `gait`, `snapshot`, `widen` | The conversation cycle |
| **Task** | All other 23 skills | The codebase topology |

**Normative requirement:** A session-scale skill must not produce
task-level artifacts (code, diagram updates to `traversal.mmd` or
`constraint.mmd`). A task-level skill must not produce session-level
decisions (perturbation classification, snapshot triggers, phase
transitions). The boundary is enforced by `gait` (which routes to
task skills) and `route-position` (which routes within the task
scale).

**Test:** Read a session-scale skill's output. Does it modify
`traversal.mmd` or `constraint.mmd`? If yes, violation. Read a
task-level skill's output. Does it classify a perturbation or trigger
a snapshot? If yes, violation.

**Permitted exception:** `re-enter` is a task-level skill that
*triggers* a session-level operation (`re-attribute`). The trigger is
a *routing decision* (passed to `gait`), not a *session-level
artifact*. `re-enter` produces the diagram update (task-level). It
does not produce the position reconstruction (session-level). The
position reconstruction is produced by `re-attribute`. The boundary
is maintained.

---

## 10. The WFC Heuristic Compliance

The Wave Function Collapse heuristic — "collapse only the cell that's
ready" — is the operational principle for all convergence decisions
in this collection.

**Normative requirement:** No skill may fix a projection (mark a node
`convergence`, satisfy a gate, commit a snapshot) before the
convergence condition is met. The convergence condition is: **the
projection is invariant under perturbation of the observer position.**
Not "the agent is confident." Not "the user said it's fine." Not "the
spec says so." The projection must *hold* when the position is
shifted.

**Test:** For any `convergence` mark, gate satisfaction, or snapshot
commit: was a perturbation applied? Did the projection hold? If the
answer to either is "no," the convergence was premature. Violation.

**Permitted exception:** `anchor` is a convergence by *definition*.
The anchor is the fixed point. It is the thing that is invariant
*by construction* (it is extracted as the position-invariant core).
The perturbation test is applied *during* the anchor's establishment
(step 2 of `anchor`: "ask the user to describe the task from a
different angle"). After establishment, the anchor is not re-perturbed
on every invocation. It is re-verified at `re-enter`. Between
verifications, it is assumed stable.

---

## 11. Prohibited

- **Sequential encoding of concurrent operations.** (Rule 1)
- **Unclassified artifacts.** (Rule 2)
- **Procedures disguised as perturbations.** (Rule 3)
- **Non-reconstructable persisted outputs.** (Rule 4)
- **Convergence without evidence.** (Rule 5)
- **Undetected drift cycles.** (Rule 6)
- **Topology modification by non-`extend-skills` skills.** (Rule 7)
- **Documentation files that duplicate diagram content.** (Rule 8)
- **Scale boundary violations.** (Rule 9)
- **Convergence without perturbation.** (Rule 10)
- **Phantom nodes.** A diagram node with no corresponding code region
  or skill file.
- **Phantom gates.** A constraint gate with no corresponding code
  constraint or skill precondition.
- **Flat diagrams.** A diagram with no typed nodes, no typed edges,
  no cross-references. A list is not a topology.
- **Single-observer diagrams.** A diagram that encodes only one
  observer's view without marking where other positions are available.

---

## 12. Relationship to Other Policy Layers

| Layer | Scope | Authority |
|---|---|---|
| `skills-development/SKILL_DEVELOPMENT.md` | How any individual skill is developed | General |
| `skills-development/diagram-policy/POLICY.md` | How project diagrams are maintained | General |
| `skills-development/skills-topology-policy/POLICY.md` | How any skill collection topology is maintained | General |
| **This policy** (`oe-skills/POLICY.md`) | How the OE collection specifically operates | **OE-specific** |

If this policy and a general policy conflict: the general policy
defines the *minimum* standard. This policy may *exceed* the minimum
(more restrictive). It may not *relax* the minimum (less
restrictive). A conflict that would relax the minimum must be
surfaced and resolved before the skill is committed.

---

*This policy is the normative layer for the OE skill collection.
It is not a process. It is not a pipeline. It is a set of
invariants that the collection must maintain. The skills are the
instruments. The topology is the map of the instruments. This
policy is the law that keeps the map honest and the instruments
sharp. The system produces the components (skills) that realize
the system (the agents that use the skills). This policy is the
constraint that keeps the production *admissible* — that
prevents the system from producing components that are
procedures rather than perturbations, summaries rather than
projections, or crystals rather than topologies.*
```


===
