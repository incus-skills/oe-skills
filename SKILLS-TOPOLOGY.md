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
    MAP_ENTROPY[map-entropy]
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
    RECONSTRUCT --> TRAVERSE : evidence submitted
    TRAVERSE --> DIAGRAM : convergence decision + complete evidence record + cascade state
    DIAGRAM --> TRAVERSE : persisted evidence available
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
    TRAVERSE --> CONSTRAIN : cascade state
    CONSTRAIN --> SORT : multiple issues
    SORT --> TRAVERSE : next issue
    TRAVERSE --> RE_ENTER : session ending
    RE_ENTER --> MAP_ENTROPY : written at session end
    MAP_ENTROPY --> ENTRAIN_EXISTING : read at session start
    TRAVERSE --> MAP_ENTROPY : new position consumed or opened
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
```

## Cycles

| Cycle | Path | Type |
|---|---|---|
| Node convergence | traverse → reconstruct → traverse | Convergence |
| Constraint feedback | traverse → constrain → traverse | Convergence |
| Perturbation resolution | traverse → shift → traverse | Convergence |
| Design convergence | traverse → perturb → traverse | Convergence |
| Bug resolution | traverse → follow-gradient → traverse | Convergence |
| Topology update | traverse → diagram → traverse | Convergence |
| Session cycle | traverse → re-enter → re-attribute → entrain-existing → traverse | Re-entry |
| Calibration loop | re-enter → calibrate → traverse | Convergence |
| Skill evolution | traverse → re-enter → extend-skills → route-position → traverse | Re-entry |
| **Drift detection** | traverse → reconstruct → shift → traverse (3+ times, no progress) | **Drift** |

## Gates

| Skill | Gate | Scope | Type | Condition | Resolution |
|---|---|---|---|---|---|
| entrain | anchor established | position | structural | anchor established | — |
| entrain-existing | anchor + diagrams exist | position | structural | anchor + diagrams exist | — |
| constrain | distinction list exists | position | structural | distinction list exists | — |
| traverse | constraint graph + gradient | position | structural | constraint graph + gradient | — |
| reconstruct | specific distinction to test | position | contingent | specific distinction to test | — |
| adequate | code exists at node | position | structural | code exists at node | — |
| diagram | code change occurred | edge | structural | code change occurred | — |
| shift | constrained delta exists | position | contingent | constrained delta exists | — |
| perturb | design decision, entropy > 3 | position | contingent | design decision, entropy > 3 | — |
| follow-gradient | failure observed | edge | contingent | failure observed | — |
| re-enter | session has occurred | edge | structural | session has occurred | — |
| re-attribute | session ending | edge | structural | session ending | — |
| calibrate | re-enter evidence exists | position | structural | re-enter evidence exists | — |
| project | tests pass + diagram updated | position | structural | tests pass + diagram updated | — |
| sort-constraints | constraint graph + issues positioned | position | structural | constraint graph + issues positioned | — |
| expand-position-space | gap identified | position | contingent | gap identified | — |
| extend-skills | recurring pattern identified | position | contingent | recurring pattern identified | — |
| traverse | Cascade halt | cycle | blocking | 3+ returns in the same drift cycle, without new gate satisfaction or gradient shift | `constrain` re-evaluation; if unchanged, agent intervention |
