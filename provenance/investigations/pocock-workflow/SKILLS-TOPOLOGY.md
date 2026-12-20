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
