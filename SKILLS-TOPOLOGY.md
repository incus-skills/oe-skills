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
    RECONSTRUCT --> TRAVERSE : evidence submitted
    TRAVERSE --> DIAGRAM : convergence decision + complete evidence record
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

| Skill | Gate | Type |
|---|---|---|
| entrain | anchor established | structural |
| entrain-existing | anchor + diagrams exist | structural |
| constrain | distinction list exists | structural |
| traverse | constraint graph + gradient | structural |
| reconstruct | specific distinction to test | contingent |
| adequate | code exists at node | structural |
| diagram | code change occurred | structural |
| shift | constrained delta exists | contingent |
| perturb | design decision, entropy > 3 | contingent |
| follow-gradient | failure observed | contingent |
| re-enter | session has occurred | structural |
| re-attribute | session ending | structural |
| calibrate | re-enter evidence exists | structural |
| project | tests pass + diagram updated | structural |
| sort-constraints | constraint graph + issues positioned | structural |
| expand-position-space | gap identified | contingent |
| extend-skills | recurring pattern identified | contingent |
