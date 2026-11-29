# Index observation

## Scope and position

This is the relational observation of the 26-instrument operational baseline in `INITIAL-CONDITIONS.md`, using the collection's own vocabulary and source artifacts. It records three independent observational positions over the same elements:

1. **Dependency / transition:** which instrument is connected to which other instrument, and under what stated condition.
2. **Change frequency:** where changes have co-occurred in the available commit evidence.
3. **Failure propagation:** which documented response paths connect an observed or specified problem state to another instrument or response.

These are distinct relation types. They are not collapsed into node attributes, a single criticality score, or one inferred causal graph. A transition stated in a skill or topology is not automatically a strict prerequisite; a documented response path is not proof of an empirical failure event.

## Elements

The nodes are the 26 current core instruments:

`adequate`, `anchor`, `calibrate`, `constrain`, `diagram`, `entrain-existing`, `entrain`, `expand-position-space`, `expose-gradient`, `extend-skills`, `follow-gradient`, `gait`, `index`, `map-entropy`, `observe-topology`, `perturb`, `project`, `re-attribute`, `re-enter`, `reconstruct`, `route-position`, `shift`, `snapshot`, `sort-constraints`, `traverse`, and `widen`.

`bind-terrain` and `tension` are excluded from this projection because they are deliberately deferred from the current operational baseline. The historical 28-instrument count is retained as provenance, not substituted for the current node set.

## Relational projection

The Mermaid projection uses three separate edge families:

- **D — dependency / transition:** a source-declared transition or conditional relation.
- **Δ — change frequency:** a shared collection-wide co-change event. It is represented as one event node, not expanded into pairwise causal edges.
- **F — failure propagation / response:** a documented failure-handling or control path. It does not assert that the failure was empirically observed.

Solid edges are relations observed in the source artifacts. Dashed edges are uncertain or not established. An omitted edge means only that no relation is represented here; it does not establish that the relation is absent.

```mermaid
flowchart TD
  anchor -->|D: new project| entrain
  anchor -->|D: existing project| entrain_existing
  entrain -->|D: no existing topology| observe_topology
  entrain_existing -->|D: task located| traverse
  observe_topology -->|D: structure identified| index
  index -->|D: roles mapped| constrain
  expose_gradient -->|D: gradient identified| constrain
  constrain -->|D: tightest gate| traverse
  traverse -->|D: fluid distinction| reconstruct
  reconstruct -->|D: evidence submitted| traverse
  traverse -->|D: convergence / code change| diagram
  diagram -->|D: evidence / gradient shifted| traverse
  reconstruct -->|D: challenged| shift
  traverse -->|D: writing code| adequate
  adequate -->|D: test passes| traverse
  traverse -->|D: entropy above threshold| perturb
  perturb -->|D: convergent core| traverse
  perturb -->|D: fully fluid| constrain
  traverse -->|D: failure| follow_gradient
  follow_gradient -->|D: fix applied| traverse
  traverse -->|D: unsatisfiable gate| shift
  shift -->|D: resolved| traverse
  traverse -->|D: new constraint / cascade| constrain
  constrain -->|D: multiple issues| sort_constraints
  sort_constraints -->|D: next issue| traverse
  traverse -->|D: session ending| re_enter
  re_enter -->|D: topology updated| diagram
  re_enter -->|D: threshold evidence| calibrate
  calibrate -->|D: updated| re_attribute
  re_enter -->|D: context lost| re_attribute
  re_attribute -->|D: next session| entrain_existing
  traverse -->|D: ready for integration| project
  project -->|D: merged| diagram
  traverse -->|D: void pressure| expand_position_space
  expand_position_space -->|D: new position| traverse
  expand_position_space -->|D: new skill needed| extend_skills
  re_enter -->|D: pattern identified| extend_skills
  extend_skills -->|D: topology updated| route_position
  gait -->|D: clarifying / opening| widen
  gait -->|D: shifting| snapshot
  gait -->|D: cycling / confirmatory| route_position
  widen -->|D: frame expanded| gait
  snapshot -->|D: committed| gait

  map_entropy -.->|D: read at session start; skill text only| entrain_existing
  traverse -.->|D: position consumed / opened; skill text only| map_entropy
  re_enter -.->|D: session-end update; skill text only| map_entropy

  traverse -->|F: failure observed| follow_gradient
  traverse -->|F: unsatisfiable gate| shift
  traverse -->|F: new constraint / cascade| constrain
  reconstruct -->|F: convergence challenged| shift
  perturb -->|F: fully fluid| constrain
  constrain -->|F: multiple issues| sort_constraints
  sort_constraints -->|F: next issue| traverse
  route_position -.->|F: three repeated invocations without progress| shift
  constrain -.->|F: unchanged cascade landscape| agent_escalation

  collection_change_event -.->|Δ: commit d34b7d9| all_26
  collection_change_event -.->|Δ: commit d123dc2| all_26

  subgraph Nodes
    adequate
    anchor
    calibrate
    constrain
    diagram
    entrain_existing
    entrain
    expand_position_space
    expose_gradient
    extend_skills
    follow_gradient
    gait
    index
    map_entropy
    observe_topology
    perturb
    project
    re_attribute
    re_enter
    reconstruct
    route_position
    shift
    snapshot
    sort_constraints
    traverse
    widen
  end
  agent_escalation[agent escalation]
  collection_change_event[collection-wide co-change event]
  all_26[all 26 instrument files]
```

The dashed `map-entropy` transitions are stated in its own skill but are absent from `SKILLS-TOPOLOGY.md`; they are therefore representation gaps, not established topology edges. The dashed escalation relation is a documented response condition, not a measured frequency or empirical causal edge. The two collection-wide change observations are represented by a shared event and scope node; they do not imply every pair of instruments depends on every other.

## Status and evidence register

Status meanings:

- **Observed:** a relation or fact is explicitly present in the inspected source or commit evidence.
- **Absent:** the relevant source was actively examined and the specified relation was established not to be present there.
- **Unestablished:** available evidence does not determine whether the relation exists. Silence is not absence.

| Axis / item | Status | Evidence and boundary |
|---|---|---|
| Dependency / transition relations listed above | Observed | Source-declared transitions in `SKILLS-TOPOLOGY.md` and skill descriptions; not all are strict prerequisites. |
| `map-entropy` transitions in its own skill | Observed | Skill text describes read/update relations with `entrain-existing`, `traverse`, and `re-enter`. |
| `map-entropy` node and edges in `SKILLS-TOPOLOGY.md` | Absent | The topology file was inspected; it contains no `map-entropy` node. This is a representation gap, not proof that the skill has no relations. |
| `map-entropy` coverage in `diagrams/traversal.mmd` and `diagrams/constraint.mmd` | Absent | The inspected diagrams are task-specific working diagrams, not full collection topology; their limited coverage is not itself a defect. |
| Related-skill metadata as operational dependency | Unestablished | Metadata association alone does not establish a gate, prerequisite, or transition. |
| Collection-wide co-change, commit `d34b7d9` | Observed | Commit touched all 26 core skill files. |
| Collection-wide co-change, commit `d123dc2` | Observed | Commit touched all 26 core skill files. |
| Per-skill change frequency or ranking | Unestablished | Two collection-wide events establish shared change exposure, not individual rates or ordering. |
| Empirical failure propagation | Unestablished | The inspected sources describe response/control paths; they do not establish empirical propagation frequency or causal effect. |
| Pairwise absence of failure propagation | Unestablished | No pairwise absence was affirmatively established. |
| Dependency semantics as strict prerequisite ordering | Unestablished | The initial seven-pass order is explicitly provisional; transitions have stated conditions but must not be globally reinterpreted as strict dependencies. |
| Three observational axes as independent relation types | Observed | The source evidence supports separate dependency/transition, co-change, and failure-response observations; none is derived from another. |

The baseline topology is a provisional traversal hypothesis, not a verified dependency ordering. A relation shown here records what the source says; it does not upgrade the provisional order into a finding.

## Rule 5 evidence

- **Perturbation applied:** applied `index` to the collection's own vocabulary and relational artifacts; the observed categories and distinctions were taken from the collection's own source text, not imported from an external taxonomy.
- **What held:** three distinct relation-types — dependency/transition, change frequency, and failure propagation/response — were simultaneously observable over the same instrument set, and none could be derived from either of the others.
- **When:** 2026-11-29T02:23:01+00:00.
- **By whom:** ChatGPT agent, current session.

The evidence components are joined here as one attributable record. This observation does not assign a convergence mark.

## Boundary with calibration

This `index` output is structural input to calibration, not evidence that calibration has occurred. `index` produces a relational structure; `calibrate` produces a threshold. A complete relational observation can be valid while ε remains uncalibrated. A calibrated ε derived from incomplete relational observation would not be supported by this record.

No `shift` operation, topology edit, or skill revision is performed by this observation.
