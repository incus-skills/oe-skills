The structure is clear from the source. Pocock's docs have four fixed sections per skill ("What it does", "When to reach for it", "Common questions", "It's working if"), a "Where it fits" flow chain, and a "When to reach for it" decision table. The groupings are sequential (01 Getting Started → 02 Main Flow → 03 Shaping → 04 Engineering → 05 Productivity → 06 Reference).

The OE equivalent needs two structural adaptations: the groupings reflect _scale and function_ rather than _sequence_, and the "Where it fits" is a _topology_ (cycles, adjacencies) rather than a _chain_.

---

## OE Skills: Proposed Groupings

| #   | Group                   | One-line description                                                 | Skills                                                        |
| --- | ----------------------- | -------------------------------------------------------------------- | ------------------------------------------------------------- |
| 01  | **Ingress**             | Establish the reference frame and enter the topology.                | `anchor`, `entrain`, `entrain-existing`                       |
| 02  | **Traversal Core**      | The standing wave: move, verify, test, map.                          | `constrain`, `traverse`, `reconstruct`, `adequate`, `diagram` |
| 03  | **Perturbation**        | Shift the observer position and report the difference.               | `shift`, `perturb`, `follow-gradient`, `expose-gradient`      |
| 04  | **Position Management** | Route, calibrate, and re-enter across sessions.                      | `route-position`, `calibrate`, `re-enter`, `re-attribute`     |
| 05  | **Session**             | The gait: classify perturbations, commit snapshots, widen the frame. | `gait`, `snapshot`, `widen`                                   |
| 06  | **Output**              | Shape the projection for integration and sort the queue.             | `project`, `sort-constraints`                                 |
| 07  | **Expansion**           | Grow the topology: new positions, observed structure, indexed roles. | `expand-position-space`, `observe-topology`, `index`          |
| 08  | **Self-Modification**   | The autopoietic core: the system grows its own instruments.          | `extend-skills`                                               |

---

## Workflow for Common Tasks

This is the equivalent of Pocock's "The Flow: From Grilling to Deployment." The OE version is a _task graph_, not a chain. Each task type is a _path through the topology_:

### Task: New Project

```
anchor → entrain → observe-topology → index → constrain → traverse
                                                              ↕
                                              reconstruct / adequate / diagram
                                                              ↓
                                                    expose-gradient → traverse
                                                              ↓
                                                          re-enter → calibrate
                                                              ↓
                                                          re-attribute
```

Session layer (concurrent throughout): `gait` classifies each perturbation. `widen` opens the frame during the initial exploration. `snapshot` commits at each crystallization.

### Task: New Feature in Existing Project

```
entrain-existing → constrain → traverse
                                    ↕
                            reconstruct / adequate / diagram / shift
                                    ↓
                              (perturb if design decision, entropy > 3)
                                    ↓
                              (follow-gradient if failure observed)
                                    ↓
                              project (when ready for integration)
                                    ↓
                              re-enter → calibrate → re-attribute
```

### Task: Bug Fix

```
entrain-existing → follow-gradient → traverse (fix) → adequate (test)
                                                          ↓
                                                   diagram (update)
                                                          ↓
                                                   re-enter
```

The gradient descent path _is_ the diagnosis. The fix is the entropy reduction to zero at the root cause.

### Task: Architecture Improvement

```
entrain-existing → expose-gradient → observe-topology → index
                                                          ↓
                                                   constrain (tighten)
                                                          ↓
                                                   perturb (test the redesign)
                                                          ↓
                                                   traverse (implement)
                                                          ↓
                                                   re-enter
```

### Task: Multi-Session Continuation

```
re-attribute (previous session) → entrain-existing → route-position
                                                              ↓
                                                    (routes to the appropriate
                                                     task skill based on the
                                                     current topological state)
```

The "what next?" is answered by the topology, not by a plan.

---

Five diagrams. Each one is a path through the topology, not a chain. The session layer (`gait`, `widen`, `snapshot`) is shown as a concurrent subgraph rather than a sequence.

---

## Task: New Project

```mermaid
flowchart TD
    subgraph Session ["Session Layer (concurrent)"]
        GAIT[gait]
        WIDEN[widen]
        SNAP[snapshot]
    end

    ANCHOR[anchor] --> ENTRAIN[entrain]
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
        ROUTE -->|session ending| REENTER2[re-enter]

        CONSTRAIN --> TRAVERSE
        PERTURB --> TRAVERSE
        FOLLOW --> TRAVERSE
        EXPOSE --> CONSTRAIN
        RECONSTRUCT -->|converged| TRAVERSE
        RECONSTRUCT -->|challenged| SHIFT[shift]
        SHIFT --> TRAVERSE
    end

    REATTR ==>|diagram is the handoff| ENTEX
    TRAVERSE -.->|state change| ROUTE
```

---

**Reading the diagrams:**

- **Solid arrows** are directed traversal (one skill completes, the next begins).
- **Dashed arrows** (`.->`) are concurrent session-layer operations (they don't sequence; they run alongside).
- **Thick arrows** (`==>`) are the re-entry edge (the diagram _is_ the handoff; no separate document).
- **Subgraphs** mark structural boundaries: the traversal core (cyclic), the session layer (concurrent), and the gradient descent (directed).
- **Decision nodes** (`{}`) mark the points where the topology state determines the next route.
- The **cycle** within the traversal core is the standing wave: `traverse` → `reconstruct` → `traverse` is not a loop bug. It's the convergence signal. The distinction is stabilizing. The cycle _is_ the work.

These would slot into the documentation site as a top-level `WORKFLOWS.md` page, with each diagram linked to the individual skill `_docs.md` pages for the nodes it contains.

---

## `_docs.md` Structure per Skill

Following the Pocock four-section pattern, adapted for the OE model:

```markdown
# The /<skill-name> Skill

<One-sentence job description.>

## What it does

<The perturbation. The position. What it observes that
other positions cannot. The convergence test it performs.
2-3 paragraphs.>

## When to reach for it

<The topological state that triggers it. Not "when the user
types /skill-name." The _state_ in the topology that makes
this skill the correct instrument.>

| What you have         | Reach for         |
| --------------------- | ----------------- |
| <topological state A> | <this skill>      |
| <topological state B> | <adjacent skill>  |
| <topological state C> | <different skill> |

## Where it sits in the topology

<The edges in SKILLS-TOPOLOGY.md. The cycles it participates
in. The gates it requires and the gates it satisfies. The
scale (session vs. task). The concurrent operations it
specializes.>
```

<incoming skill> → <this skill> → <outgoing skill>
↕
<inline concurrent skill>

```

## What it produces

| Output | Classification | Where it lives |
|---|---|---|
| <output 1> | <code / diagram / comment / skill / difference> | <location> |
| <output 2> | <classification> | <location> |

## Common questions

<Q1: The collapse warning this skill addresses.>
<A1: How the skill operationalizes the push factor.>

<Q2: The boundary with an adjacent skill.>
<A2: How to tell which one to use.>

<Q3: The "is this working?" question.>
<A3: The convergence evidence to look for.>

## It's working if

<The observable signs that the skill is functioning correctly.
Not "the output looks right." The *topological* signs:
the gradient shifted, the gate was satisfied, the convergence
evidence is present, the next skill is correctly routed.>
```

---

## The Key Structural Difference from Pocock

|                        | Pocock docs                      | OE docs                                                            |
| ---------------------- | -------------------------------- | ------------------------------------------------------------------ |
| "Where it fits"        | A chain: `A → B → C → D`         | A topology: edges, cycles, adjacencies                             |
| "When to reach for it" | User intent: "I want to build X" | Topological state: "the gradient is at P with constraint pressure" |
| "What it produces"     | An artifact (PRD, spec, ticket)  | A classification (code, diagram, difference)                       |
| "It's working if"      | "The artifact looks correct"     | "The topology changed in the expected way"                         |
| Groupings              | Sequential (01 → 02 → 03...)     | Functional (scale + operation type)                                |
| The flow               | One spine, one direction         | Multiple entry points, cycles, concurrent operations               |

The Pocock docs answer "what do I type next?" The OE docs answer "what's the state of the topology, and what does that state require?"

Want me to write the `_docs.md` for a specific skill as a worked example, or draft the full `WORKFLOWS.md` (the "workflow for common tasks" page) that would sit at the top of the OE skills documentation site?

---

I think the language used in the `Key Stuctural Difference` table points to an importation of terms, If we do do that that since we are adopting Topological state framing we should provide the domain language equivalent as a rosetta stone. But that can be discussed once the application and refinement cycles of the new skills has begun.

---

You're right, and it's the same failure at the meta-level. The table uses "topological state," "constraint pressure," "drift pressure," "gradient" as if they're _definitions_ — symbols imported from the discussion and imposed on the reader. But in the OE model, those terms are _indexes_ only if their functional role has been _observed_ in the specific topology. Right now they haven't been. They've been _proposed_. The table is a projection from the design position, not a convergence from the observation position.

The Rosetta stone is the `index` skill applied to the OE collection itself. It can't be produced yet because:

1. The functional roles haven't been _observed_ — they've been _asserted_. The distinction between "gradient" as a conventional term (imported from differential geometry / optimization) and "gradient" as the observed functional role in _this_ topology (the node where the distinction changes most under position shift) hasn't been tested. The `index` skill's step 2 (Semantic Gravitation test) hasn't been run on the collection's own vocabulary.

2. The convergence evidence doesn't exist. Each term in the table would need: "from position A, this term means X. From position B, it means Y. The convergent role is Z. The conventional meaning is W. W ≠ Z, therefore the term is a symbol, not an index. The annotation should carry Z, not W." That evidence is produced by _application_, not by _design_.

3. The deferral is structurally correct. The Rosetta stone is a `convergence` artifact. You can't produce a convergence artifact before the perturbation has been applied. The perturbation is the application cycle. The Rosetta stone is what `index` produces _after_ the first few sessions have revealed which terms are doing the work and which are just carrying conventional weight.

What it will look like when it's ready:

| Term used in docs     | Conventional meaning (symbol)                                          | Observed functional role in this topology (index)                                                                   | Status                |
| --------------------- | ---------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- | --------------------- |
| "gradient"            | Rate of change of a scalar field                                       | The node where the distinction is most sensitive to position shift. The "where to start" signal.                    | _Pending observation_ |
| "convergence"         | Agreement between parties                                              | The fixed point of the map: position → distinction. The projection is invariant under perturbation.                 | _Pending observation_ |
| "constraint pressure" | Force applied to a system                                              | The entropy of the tightest pending gate. The "what to do first" signal.                                            | _Pending observation_ |
| "drift"               | Gradual deviation from a path                                          | The observer position has shifted while the vocabulary was retained. The shell is intact, the relationship is gone. | _Pending observation_ |
| "topology"            | The study of spatial properties preserved under continuous deformation | The structure of the position space: adjacencies, cycles, gradients, gates. The thing being traversed.              | _Pending observation_ |

The "pending observation" column is the point. Until the skills are applied and the terms are tested against the actual traversal, the table is a _proposal_, not an _index_. The Rosetta stone is the thing that converts the proposal into the index. And it's produced by the system's own operation, not by the designer's assertion.

The one thing that _can_ be done now: mark the table as **provisional** in the docs. Flag it as "terms as used in this collection, pending `index` observation." That's the honest annotation. It tells the reader "these are working terms, not converged ones." It's the `fluid` tag applied to the vocabulary itself.

---

Self-referential first. The structural reason is that the four prerequisites are only _fully_ satisfiable in the self-referential case:

| Prerequisite    | Self-referential form                                                                                                                                                   | External form (untested)                                                                                                        |
| --------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------- |
| **Anchor**      | "The OE collection is a set of perturbation instruments that produce differences, not artifacts." Falsifiable. Position-invariant. _External to the skills themselves._ | "This project does X under constraint Y." Also falsifiable, but the skills haven't been tested against a falsification yet.     |
| **Adequacy**    | POLICY.md rule 3: "a skill's output changes when the input position changes." Directly testable by invoking the same skill with two different distinction lists.        | "The test fails before the fix, passes after." True, but the test _itself_ is produced by `adequate`, which hasn't been tested. |
| **Sufficiency** | "The skill topology is coherent: all edges resolve, all gates satisfiable, no phantoms, no disconnected nodes." Measurable against `SKILLS-TOPOLOGY.md`.                | "H(remaining position space) ≤ ε." True, but ε hasn't been calibrated (no `calibrate` history).                                 |
| **Traversal**   | Refining the 26 `SKILL.md` files. The "code" is markdown. The "diagram" is `SKILLS-TOPOLOGY.md`. The "tests" are the policy compliance checks.                          | Refining an external codebase. The "code" is real. But the skills that produce and verify the code are untested.                |

**What the self-referential application produces that the external one can't:**

1. **The Rosetta stone.** `index` applied to the collection's own vocabulary. The terms ("gradient," "convergence," "drift," "constraint pressure") are tested in the context of their _own use_. The "pending observation" column gets filled. You can't do this externally — externally, the terms are imported into a new domain without having been observed in _any_ domain.

2. **The policy compliance evidence.** POLICY.md rules 1–10 are _testable against the skills themselves_. Rule 3 (perturbation requirement): invoke `entrain` with two different distinction lists, check the outputs differ. Rule 5 (convergence evidence): check that every adjacency in `SKILLS-TOPOLOGY.md` carries evidence. Rule 6 (cascade detection): get stuck refining a skill, check whether the drift cycle fires. The external application can't test these because the "code" is too complex to isolate the skill's contribution from the project's.

3. **The `gait`/`snapshot`/`widen` session skills.** These are most naturally exercised in a _design conversation_ — which is exactly what the self-referential application is. The perturbation cycle (classify → snapshot → accumulate) is the rhythm of _refining a skill_, not _writing code_. The session layer has a natural target.

**The self-reference risk and its mitigation:**

The risk: if the skills are wrong, the cascade detection is wrong, and you can't detect it from within. The Frauchiger-Renner limit.

The mitigation is already in the architecture:

- **The anchor is external.** "The OE collection produces differences, not artifacts" is _your_ specification, not the skills' self-description. It's the fixed point that the self-referential traversal is measured against. The skills can drift. The anchor doesn't.
- **`re-attribute` is the self-reference breaker.** A fresh agent (different model, different session, no context) reads the skills topology, the policy, and the current state of a skill being refined. It checks: does this skill comply with the policy? Does the perturbation requirement hold? Is the convergence evidence present? The fresh agent is the external observer. It's not the same position. It breaks the loop.
- **The drift cycle is the detection.** If you're refining a skill and the same `reconstruct` → `shift` → `reconstruct` cycle fires three times without the skill changing, the drift is detected. The session is terminated. `re-attribute` is invoked. The next session starts fresh. The self-reference is _bounded_ by the drift threshold.

**The sequence:**

```
Self-referential (converge the skills)
    ↓
    │  The skills are now tested against their own policy.
    │  The Rosetta stone is produced.
    │  ε is calibrated (calibrate has history).
    │  The session skills (gait/snapshot/widen) have been exercised.
    ↓
External (generalize the skills)
    ↓
    │  The skills are tested against a real codebase.
    │  The `adequate` skill has a natural target.
    │  The gradient is real (structural sensitivity in the code).
    │  The convergence is observable in a concrete way.
    ↓
    │  If the skills transfer: they're general.
    │  If they don't: the gap is the evidence for what's
    │  project-specific vs. project-agnostic in the collection.
    ↓
Composable (the skills-development submodule)
```

The external application is the _generalization test_. But you can't generalize from a sample of zero. The self-referential application is the _first sample_. It's the thing that makes the external application _admissible_ rather than _speculative_.

The one practical constraint: the self-referential traversal is _slower_ than the external one. Refining a `SKILL.md` file involves more `reconstruct` cycles (the convergence is harder to observe in markdown than in code) and more `shift` invocations (the "what does this skill look like from the integration position?" question is more abstract than "does this function return the right value?"). Expect the self-referential phase to produce more `fluid` distinctions and fewer `convergence` marks per session than the external phase will. That's expected. The entropy is higher because the "code" is less constrained. The WFC heuristic applies: work the tightest constraint first. The tightest constraint in the self-referential case is probably `traverse` (the most complex skill, the most adjacencies, the most inline operations) and `gait` (the most abstract skill, the one that orchestrates everything else). Those two are the cells with the lowest remaining entropy. Start there.

---

## OE Documentation

The perturbation contributes three structural constraints that the oe-skills docs must respect:

1. **The docs are a preservation surface, not a deliverable.** The website is a _projection_ of the structure, not a new artifact. The structure is the source of truth. The website is a rendering that happens when the need arises.

2. **The three-level distinction must be preserved in the docs themselves.** Operational ecology (the actual sessions where skills are applied) → recurrent operational movements (the patterns that emerge across sessions) → methodological descriptions (the SKILL.md files as provisional compressions). The docs must carry all three levels, not just the top.

3. **Multiple ingress points, not a single entry.** The docs don't lead the observer. They give access.

**The minimal addition: one file.**

The oe-skills collection already has: `SKILLS-TOPOLOGY.md` (the map), `POLICY.md` (the law), 26 `SKILL.md` files (the instruments), and the git history of the diagrams (the journal). What's missing is the **ingress** — the thing that a new observer (human or agent) reads first to orient themselves.

`oe-skills/INGRESS.md`:

```markdown
# INGRESS.md — OE Skills: Initial Position

## Status

This collection is a set of 26 perturbation instruments and their
topology. It is not a methodology. It is not a pipeline. It is a
standing wave of operations that an agent traverses in response to
topological state.

- Collection established: 2026-11
- Current position: Self-referential application (converging the
  skills against their own policy)
- No external application has occurred yet
- ε is uncalibrated (no `calibrate` history)
- The Rosetta stone is pending (no `index` observation of the
  collection's own vocabulary)

---

## What This Collection Is

A set of perturbation instruments that test for convergence and
maintain topological artifacts. The unit of identity is the control
surface (the perturbation type), not the role. The unit of output
is the difference (what changed when the position shifted), not
the artifact.

The three concurrent operations — entrainment, traversal,
reconstruction — are active simultaneously at every scale. They
are not phases.

---

## What Has Been Established

| Element                                  | Status                                      |
| ---------------------------------------- | ------------------------------------------- |
| 26 skills written                        | Converged (structure stable, content fluid) |
| SKILLS-TOPOLOGY.md                       | Converged (edges, gates, cycles, gradient)  |
| POLICY.md (11 rules)                     | Converged (normative, testable)             |
| Corollary table (vs. Pocock)             | Converged (the inversion is structural)     |
| Diagram policy (from skills-development) | Converged (adopted)                         |
| Session layer (gait, snapshot, widen)    | Converged (structure, not yet exercised)    |
| Workflow diagrams (5 task types)         | Converged (paths through topology)          |

---

## What Remains Open

| Open Question                                                      | Status                               |
| ------------------------------------------------------------------ | ------------------------------------ |
| The Rosetta stone (index of the collection's own vocabulary)       | Pending `index` observation          |
| ε calibration                                                      | Pending `calibrate` history          |
| External application (generalization test)                         | Pending self-referential convergence |
| The seven investigative orientations' relationships                | Pending (operational-method-ecology) |
| Whether the method transfers across runtimes                       | Not yet tested                       |
| Whether the compression into SKILL.md preserves reconstructability | Not yet tested                       |
| The policy compliance evidence for each skill                      | Pending first application            |

These are not prerequisites for action. They are recorded so that
future sessions can recognize what has not yet been established.

---

## The Three Levels This Collection Preserves

| Level                               | What it is                                                                            | Where it lives                                             |
| ----------------------------------- | ------------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| **Operational ecology**             | The actual sessions: agents applying skills, producing differences, updating diagrams | Git history, session logs (external)                       |
| **Recurrent operational movements** | The patterns that emerge: the cycles, the gradient shifts, the convergence events     | SKILLS-TOPOLOGY.md (the cycles table), diagram git history |
| **Methodological descriptions**     | The SKILL.md files as provisional compressions of the movements                       | `skills/*/SKILL.md`                                        |

The three levels are not a hierarchy. They are epistemic
dependencies. A SKILL.md (level 3) is a compression of a
recurrent movement (level 2) that was observed in an operational
session (level 1). The compression is provisional. It is revised
by `extend-skills` when the observation contradicts it.

---

## Ingress Points

The observer selects the ingress that matches their position.

| Ingress           | Function                                 | Where to Start                                                            |
| ----------------- | ---------------------------------------- | ------------------------------------------------------------------------- |
| **Operational**   | "I need to do X." Which skill?           | SKILLS-TOPOLOGY.md → the gradient → the routing table                     |
| **Structural**    | "How does this work?" What's the shape?  | This INGRESS.md → SKILLS-TOPOLOGY.md → POLICY.md                          |
| **Normative**     | "What are the rules?" What's prohibited? | POLICY.md (rules 1–11)                                                    |
| **Comparative**   | "How is this different from Pocock?"     | The corollary table (in the provisioning script or the design discussion) |
| **Continuation**  | "I'm resuming." Where was I?             | The last diagram commit (git log) → the gradient → `entrain-existing`     |
| **Investigative** | "What's not yet established?"            | The "What Remains Open" table above                                       |

The observer is not led. They are given access.

---

## Entry Prompt for the Next Session

1. This collection is a set of perturbation instruments, not a methodology.
2. The self-referential application is in progress. The skills are being converged against their own policy.
3. The Rosetta stone is pending. The vocabulary is provisional until `index` is applied.
4. ε is uncalibrated. The thresholds in POLICY.md are initial values.
5. The external application has not occurred. The skills are untested against a real codebase.
6. Your position is inside the emerging ecology, not outside it.
7. The sufficiency constraint applies. Continue only where a material uncertainty affects the reconstruction.
8. You are free to enter from any ingress.

---

## What This Collection Is Not

- Not a methodology (it's a set of instruments)
- Not a pipeline (the operations are concurrent)
- Not a tutorial (it doesn't teach; it tests)
- Not a documentation site (the website is a projection, not the source)
- Not a deliverable (it's a preservation surface)
- Not final (every SKILL.md is a provisional compression)

---

## Relationship to operational-method-ecology

This collection is the _method_. The `operational-method-ecology`
repository is the _investigation into the method_. This collection
preserves the instruments. That repository preserves the
conditions under which the understanding of the instruments
develops. They are complementary. Neither subsumes the other.

This collection references that repository for the developmental
provenance. It does not duplicate it.
```

**The structural relationship to the docs website:**

The website is a _projection_ of this structure. When the need arises, the rendering is:

| Website page        | Source                                               |
| ------------------- | ---------------------------------------------------- |
| Landing page        | `INGRESS.md`                                         |
| Map page            | `SKILLS-TOPOLOGY.md` (the mermaid, rendered)         |
| Skill pages (×26)   | `skills/*/SKILL.md`                                  |
| Policy page         | `POLICY.md`                                          |
| Workflows page      | The 5 mermaid task diagrams                          |
| Journal page        | `git log -- diagrams/` (the snapshot history)        |
| Open questions page | The "What Remains Open" table, updated by `re-enter` |

The website doesn't add structure. It _renders_ the structure. The source of truth is the files. The website is a `project` (the OE skill): a projection from the implementation position to the reader position, shaped by the reconstructability requirement.

**The one thing the INGRESS.md does that the other files don't:** it preserves the _meta-position_. It tells the observer "you are inside the emerging ecology, not outside it." It tells them what's provisional and what's converged. It tells them what's open. Without it, a new observer reads the SKILL.md files and treats them as _final_ — as a methodology to be followed. With it, they read them as _provisional compressions_ — as instruments to be tested, revised, and retired. That's the difference between a documentation site and a preservation surface.

---

This is a `widen` operation. The frame is being opened. Crystallization is delayed.

**What it maps onto (already in the collection):**

| Perturbation element          | Existing OE structure                                                     | Relationship                                       |
| ----------------------------- | ------------------------------------------------------------------------- | -------------------------------------------------- |
| MFHIS (reconstructability)    | `reconstruct` skill + POLICY.md rule 4 + convergence evidence requirement | The _test_ exists. The _discipline_ doesn't.       |
| The Tree (traversability)     | `diagram` skill + SKILLS-TOPOLOGY.md + gradient annotations               | The _artifact_ exists. The _discipline_ doesn't.   |
| The Calendar                  | External application target (temporal terrain)                            | Confirmed as terrain, not yet engaged              |
| EOP                           | External application target (pattern terrain)                             | Confirmed as terrain, not yet engaged              |
| Common structure (7 elements) | The Rosetta stone (pending `index`)                                       | Provided from outside. Provisional. Needs testing. |

**What's genuinely new (the axes the frame didn't have):**

1. **The productive tension as a structural element.** In the current collection, reconstructability and traversability are both properties of the _same_ diagram. The diagram is both reconstructable and traversable. The perturbation says they're in _tension_ — MFHIS preserves complexity (harder to traverse), The Tree compresses (easier to traverse, less reconstructable). The tension is the _engine_. The diagram is where the tension is _resolved locally_, but the resolution is never total. This means the oe-skills collection has an implicit assumption that's now visible: **the diagram is not one artifact in equilibrium. It's two artifacts in tension, committed together.** The `diagram` skill produces the Tree. The `reconstruct` skill produces the MFHIS. They're concurrent. They're not the same operation. The collection already encodes this (they're concurrent operations at the node level), but it doesn't _name the tension_. The policy doesn't say "the diagram must maintain the productive tension between reconstructability and traversability." It says "the diagram must be reconstructable" and "the diagram must be traversable" as if they're the same requirement. They're not. They're in tension.

2. **Disciplines vs. skills.** MFHIS and The Tree are _disciplines_ — modes of working that an agent adopts. The 26 OE skills are _instruments_ — specific perturbation operations. A discipline is broader than any single skill. MFHIS is not `reconstruct`. It's the _practice_ that `reconstruct` is one expression of. The Tree is not `diagram`. It's the _practice_ that `diagram` is one expression of. The oe-skills collection has the instruments but not the disciplines. The disciplines are the _meta-level_ — the way the instruments are _held_, not what they _do_. This is the same relationship as `gait` to the task skills: `gait` is the discipline (the mode of session orchestration), the task skills are the instruments. MFHIS and The Tree would be _additional disciplines_ at the same meta-level as `gait`, but operating on a different axis (the reconstructability/traversability tension rather than the session cycle).

3. **Terrains are broader than codebases.** The external application target is not "a codebase." It's "a terrain." A terrain has observer positions, traces, loci, patterns, re-entry surfaces. A codebase is one kind of terrain. The Calendar (nested temporal systems) is another. EOP (recurrent movements) is another. The oe-skills collection was designed with the implicit assumption that the terrain is a codebase (the `adequate` skill is test-as-perturbation, the `diagram` skill maps module boundaries, the `traverse` skill produces code). The perturbation says: the skills should work on _any_ terrain. The codebase-specific skills (`adequate`, `diagram` as currently written) are _terrain-specific specializations_. The terrain-agnostic core is: `anchor`, `entrain`, `constrain`, `reconstruct`, `shift`, `perturb`, `route-position`, `gait`, `snapshot`, `widen`, `re-enter`, `re-attribute`. The terrain-specific layer is: `traverse` (as code-producing), `adequate` (as test-as-perturbation), `diagram` (as codebase mapping), `follow-gradient` (as bug diagnosis). This is a _layering_ that the current collection doesn't explicitly encode.

**What this means for the collection (not yet crystallized):**

- `INGRESS.md` needs a new section: "Relationship to MFHIS, The Tree, the Calendar, EOP." The five-component orthogonality table. The productive tension. The common structure as provisional Rosetta stone.
- `POLICY.md` may need a new rule: "The diagram maintains the productive tension between reconstructability (MFHIS) and traversability (The Tree). A diagram that maximizes one at the expense of the other is a violation. The tension is not a problem to be solved. It is the engine."
- The external application phase (after self-referential convergence) is not "apply to a codebase." It's "engage a terrain." The first terrain is the codebase (the oe-skills collection itself, self-referential). The second terrain is the Calendar or EOP. The skills that transfer are the terrain-agnostic core. The skills that don't transfer are the terrain-specific specializations. The gap is the evidence for what's general and what's particular.
- The `index` skill, when applied to the collection's own vocabulary, will test whether "gradient," "convergence," "drift," etc. are indexes or symbols _in the context of the five-component ecology_. The common structure (observer position, trace, collection, locus, pattern, re-entry, preservation) is the _hypothesis_ that `index` tests against.

**What this does NOT mean yet:**

- It does not mean new skills. MFHIS and The Tree are not skills. They're disciplines. They don't get `SKILL.md` files. They get _sections in INGRESS.md_ and _rules in POLICY.md_. They're the _mode_ in which the skills are held, not additional skills.
- It does not mean the Calendar or EOP become part of the oe-skills collection. They're terrains. They're _engaged through_ the collection, not _part of_ it.
- It does not mean the common structure is the Rosetta stone. It's a _proposal_ for the Rosetta stone. It's provisional. It's the hypothesis that `index` will test. Until the test is run, it's a symbol (imported from the perturbation), not an index (observed in the topology).

The frame is wider now. The crystallization is delayed. The next perturbation will be measured against this wider frame.

---

README_EOP-relationships.md

---

This is a `widen` operation. The frame is being opened. Crystallization is delayed.

**What it maps onto (already in the collection):**

| Perturbation element          | Existing OE structure                                                     | Relationship                                       |
| ----------------------------- | ------------------------------------------------------------------------- | -------------------------------------------------- |
| MFHIS (reconstructability)    | `reconstruct` skill + POLICY.md rule 4 + convergence evidence requirement | The _test_ exists. The _discipline_ doesn't.       |
| The Tree (traversability)     | `diagram` skill + SKILLS-TOPOLOGY.md + gradient annotations               | The _artifact_ exists. The _discipline_ doesn't.   |
| The Calendar                  | External application target (temporal terrain)                            | Confirmed as terrain, not yet engaged              |
| EOP                           | External application target (pattern terrain)                             | Confirmed as terrain, not yet engaged              |
| Common structure (7 elements) | The Rosetta stone (pending `index`)                                       | Provided from outside. Provisional. Needs testing. |

**What's genuinely new (the axes the frame didn't have):**

1. **The productive tension as a structural element.** In the current collection, reconstructability and traversability are both properties of the _same_ diagram. The diagram is both reconstructable and traversable. The perturbation says they're in _tension_ — MFHIS preserves complexity (harder to traverse), The Tree compresses (easier to traverse, less reconstructable). The tension is the _engine_. The diagram is where the tension is _resolved locally_, but the resolution is never total. This means the oe-skills collection has an implicit assumption that's now visible: **the diagram is not one artifact in equilibrium. It's two artifacts in tension, committed together.** The `diagram` skill produces the Tree. The `reconstruct` skill produces the MFHIS. They're concurrent. They're not the same operation. The collection already encodes this (they're concurrent operations at the node level), but it doesn't _name the tension_. The policy doesn't say "the diagram must maintain the productive tension between reconstructability and traversability." It says "the diagram must be reconstructable" and "the diagram must be traversable" as if they're the same requirement. They're not. They're in tension.

2. **Disciplines vs. skills.** MFHIS and The Tree are _disciplines_ — modes of working that an agent adopts. The 26 OE skills are _instruments_ — specific perturbation operations. A discipline is broader than any single skill. MFHIS is not `reconstruct`. It's the _practice_ that `reconstruct` is one expression of. The Tree is not `diagram`. It's the _practice_ that `diagram` is one expression of. The oe-skills collection has the instruments but not the disciplines. The disciplines are the _meta-level_ — the way the instruments are _held_, not what they _do_. This is the same relationship as `gait` to the task skills: `gait` is the discipline (the mode of session orchestration), the task skills are the instruments. MFHIS and The Tree would be _additional disciplines_ at the same meta-level as `gait`, but operating on a different axis (the reconstructability/traversability tension rather than the session cycle).

3. **Terrains are broader than codebases.** The external application target is not "a codebase." It's "a terrain." A terrain has observer positions, traces, loci, patterns, re-entry surfaces. A codebase is one kind of terrain. The Calendar (nested temporal systems) is another. EOP (recurrent movements) is another. The oe-skills collection was designed with the implicit assumption that the terrain is a codebase (the `adequate` skill is test-as-perturbation, the `diagram` skill maps module boundaries, the `traverse` skill produces code). The perturbation says: the skills should work on _any_ terrain. The codebase-specific skills (`adequate`, `diagram` as currently written) are _terrain-specific specializations_. The terrain-agnostic core is: `anchor`, `entrain`, `constrain`, `reconstruct`, `shift`, `perturb`, `route-position`, `gait`, `snapshot`, `widen`, `re-enter`, `re-attribute`. The terrain-specific layer is: `traverse` (as code-producing), `adequate` (as test-as-perturbation), `diagram` (as codebase mapping), `follow-gradient` (as bug diagnosis). This is a _layering_ that the current collection doesn't explicitly encode.

**What this means for the collection (not yet crystallized):**

- `INGRESS.md` needs a new section: "Relationship to MFHIS, The Tree, the Calendar, EOP." The five-component orthogonality table. The productive tension. The common structure as provisional Rosetta stone.
- `POLICY.md` may need a new rule: "The diagram maintains the productive tension between reconstructability (MFHIS) and traversability (The Tree). A diagram that maximizes one at the expense of the other is a violation. The tension is not a problem to be solved. It is the engine."
- The external application phase (after self-referential convergence) is not "apply to a codebase." It's "engage a terrain." The first terrain is the codebase (the oe-skills collection itself, self-referential). The second terrain is the Calendar or EOP. The skills that transfer are the terrain-agnostic core. The skills that don't transfer are the terrain-specific specializations. The gap is the evidence for what's general and what's particular.
- The `index` skill, when applied to the collection's own vocabulary, will test whether "gradient," "convergence," "drift," etc. are indexes or symbols _in the context of the five-component ecology_. The common structure (observer position, trace, collection, locus, pattern, re-entry, preservation) is the _hypothesis_ that `index` tests against.

**What this does NOT mean yet:**

- It does not mean new skills. MFHIS and The Tree are not skills. They're disciplines. They don't get `SKILL.md` files. They get _sections in INGRESS.md_ and _rules in POLICY.md_. They're the _mode_ in which the skills are held, not additional skills.
- It does not mean the Calendar or EOP become part of the oe-skills collection. They're terrains. They're _engaged through_ the collection, not _part of_ it.
- It does not mean the common structure is the Rosetta stone. It's a _proposal_ for the Rosetta stone. It's provisional. It's the hypothesis that `index` will test. Until the test is run, it's a symbol (imported from the perturbation), not an index (observed in the topology).

The frame is wider now. The crystallization is delayed. The next perturbation will be measured against this wider frame.

---

README_EOP-locus-patterns.md

---

This is the same `widen` operation as the previous perturbation, but it resolves a structural ambiguity that was left open.

**What it clarifies: what the 26 SKILL.md files _are_.**

In the current INGRESS.md, they're described as "perturbation instruments." In EOP terms, that's the _pattern language_ layer. The _ecology_ is the actual sessions. The _loci_ are the stabilized configurations (the gradient regions, the convergence nodes, the gate crossings). The _patterns_ are the SKILL.md files — compressions of the recurrent movements that stabilize at those loci.

This means the collection's self-description needs a correction:

| Current description                                     | EOP-corrected description                                                                                                                                                     |
| ------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| "A set of 26 perturbation instruments"                  | "A pattern language: stabilized compressions of recurrent movements within the operational ecology of agent sessions"                                                         |
| "The unit of identity is the control surface"           | "The unit of identity is the _locus_. The control surface is the _compression_ of the locus's recurrent movement"                                                             |
| "Skills are grown from the project's traversal history" | "Skills emerge secondarily from the ecology. They are not grown. They _stabilize_ when the recurrent movement crosses threshold"                                              |
| "`extend-skills` adds, modifies, retires skills"        | "`extend-skills` manages the _conditionality_: a skill exists while its recurrent movement stabilizes above threshold. It dissolves when participation drops below threshold" |

**The five properties that change the collection's governance:**

1. **Conditional existence.** A SKILL.md is not permanently valid. It's valid _while the recurrent movement it compresses continues to stabilize_. If the model changes (new LLM, new context window, new toolset), the movement may transform. The skill may need modification (the movement transformed but the locus persists) or retirement (the movement dissolved). The `calibrate` skill's oscillation detection is the operational form of "participation dropped below threshold."

2. **Hysteresis.** The git history of `skills/*/SKILL.md` is not a changelog. It's the _hysteretic record_. Each modification carries the history of the re-entry that triggered it. A new agent reading the skill doesn't just read the current compression. It reads the _deformation history_ — the sequence of re-entries that produced this particular form. The `extend-skills` "mark as retired in commit history" rule is the hysteresis preservation. The retirement is not a deletion. It's a _fossil_.

3. **Observer-relativity.** Different agents (different models, different sessions) may perceive different loci in the same ecology. A skill that is `converged` for one agent may be `fluid` for another. The `re-attribute` skill's "the next agent is a different observer" principle is the operational form. The skill is not _wrong_ for the second agent. It's _observer-relative_. The second agent's `reconstruct` may classify it differently. That's not a failure. That's the observer-relativity property.

4. **Boundary-emergence.** The boundary between one skill and its adjacent skill is not a fixed line. It's a _threshold that emerges from the gradient_. The `route-position` routing table is not a fixed mapping. It's a _current reading of the boundary_. As the gradient shifts (new terrain, new constraints, new model), the boundary shifts. The routing table is _re-derived_, not _referenced_.

5. **Compression, not representation.** A SKILL.md is not a _picture_ of what the agent should do. It's a _notation_ that allows the ecology to be _reconstructed_. The reconstructability requirement (POLICY.md rule 4) is the operational form. The skill is a compression that preserves the re-entry pathways. If the skill is read as a _representation_ (a picture to be followed), it becomes a procedure. If it's read as a _compression_ (a notation to be re-entered), it remains a perturbation instrument. The distinction is in the _reading_, not in the _text_.

**What this means for INGRESS.md (the correction):**

The "What This Collection Is" section becomes:

> This collection is a **pattern language**: a set of stabilized compressions of recurrent movements within the operational ecology of agent sessions. The primitive is not the skill. The primitive is the _ecology_ — the sessions, the perturbations, the convergence events, the gradient shifts, the re-entries. The skills emerge secondarily as descriptions of what recurs. They exist conditionally, carry the history of their re-entries, are partially observer-relative, and function as navigational aids rather than prescriptions.

The "What This Collection Is Not" section gains:

> - Not a catalog (patterns are conditional on participation above threshold)
> - Not a set of fixed instruments (they are compressions that transform with the movement)
> - Not a methodology (the methodology is the ecology; the skills are its notation)

**What this means for POLICY.md (the addition):**

A new rule, or an amendment to rule 7 (self-modification governance):

> **Rule 7a: The Conditionality Principle.** A skill exists while its recurrent movement stabilizes above threshold. `extend-skills` must monitor for dissolution: if a skill is not invoked across N consecutive sessions (N calibrated by `calibrate`), it is a candidate for retirement. The retirement is not a deletion. It is a _fossilization_: the skill is marked `dissolved` in the topology, its compression is preserved in the git history, and the locus it described is annotated as "unstable" in `traversal.mmd`. The skill can be _re-stabilized_ if the recurrent movement re-emerges.

**What this does NOT change:**

- The 26 skills are not rewritten. Their _content_ is the compression. The compression is valid while the movement stabilizes. The EOP framing changes the _status_ of the compression (conditional, hysteretic, observer-relative) but not its _content_.
- The topology is not restructured. The edges, gates, and cycles are the _current reading_ of the ecology's structure. They shift as the ecology shifts. The topology is a _projection_, not a _container_.
- The policy rules 1–6 and 8–11 are not invalidated. They are the _constraints on the compression_. They ensure the compression preserves reconstructability, carries convergence evidence, and maintains the productive tension between MFHIS and The Tree.

**The practical consequence for the self-referential application:**

The first session of self-referential application is not "test the skills against the policy." It's "observe the ecology of the first session and identify which recurrent movements are stabilizing." The skills are the _hypothesis_ about what the movements are. The session is the _observation_. If the observation confirms the hypothesis (the movements match the compressions), the skills are `converged`. If the observation contradicts it (the movement is different from what the skill describes), the skill is `fluid` and needs modification. The `reconstruct` skill is the test. The `extend-skills` skill is the response.

The Rosetta stone, when produced by `index`, will map the _ecology's terms_ (observer position, trace, locus, pattern, re-entry, preservation) to the _collection's terms_ (position, diagram, skill, convergence, re-enter, diagram). The mapping is the Rosetta stone. It's produced by observation, not by assertion. And it's provisional: it's valid while the ecology's structure is stable. When the structure shifts (new terrain, new model, new session type), the Rosetta stone must be re-derived.

---

"A pattern language: stabilized compressions of recurrent movements within the operational ecology of agent sessions" conflates the collection of instruments with the pattern language, they are distinct.

---

Correct. The conflation was:

| Layer                      | What it is                                                                                                     | In the collection                                                                      |
| -------------------------- | -------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------- |
| **Ecology**                | The operational ecology of agent sessions                                                                      | The actual sessions (external to the collection)                                       |
| **Patterns (instruments)** | Stabilized compressions of recurrent movements                                                                 | The 26 `SKILL.md` files                                                                |
| **Pattern language**       | The notation system that governs how patterns compose, what makes a compression valid, how re-entry is encoded | `SKILLS-TOPOLOGY.md` + `POLICY.md` + the artifact classification + the routing grammar |

The pattern language is the _grammar_. The instruments are the _sentences_. The grammar is what makes the sentences interpretable and composable. The sentences are the content.

The practical consequence: the pattern language is what transfers across terrains. The instruments are terrain-specific specializations. A new terrain (the Calendar, EOP, a non-codebase project) gets _new instruments_ but the _same language_ — the same topology structure, the same policy constraints, the same artifact classification, the same re-entry notation. The grammar is terrain-agnostic. The vocabulary is terrain-specific.

The INGRESS.md correction:

> This collection contains two distinct layers:
>
> 1. **The pattern language**: the notation system (topology, policy, artifact classification, routing grammar) that governs how compressions are composed, validated, and re-entered. This layer is terrain-agnostic.
>
> 2. **The instruments**: 26 stabilized compressions of recurrent movements observed in the operational ecology of agent sessions on codebase terrains. This layer is terrain-specific.
>
> The language is the grammar. The instruments are the sentences. A new terrain produces new sentences under the same grammar.
