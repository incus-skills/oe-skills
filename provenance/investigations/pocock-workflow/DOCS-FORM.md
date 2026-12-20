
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
