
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
