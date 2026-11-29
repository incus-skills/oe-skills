---
name: constrain
description: "Use when identifying the constraint graph and determining which constraint is tightest to direct traversal."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, constraint, entropy, gate]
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

2. **Rank by entropy.** Ascending. The tightest constraint is closest to convergence. Address the element with least remaining freedom first.

3. **Identify the gradient intersection.** Traversal begins at the intersection of the tightest pending gate and the steepest gradient.

4. **Determine gate satisfaction order and distinguish relation types.** Order chronological dependency chains where satisfying one gate is a precondition for the next. Record evidence relationships separately when one gate's output contributes to another gate's assessment without making it a chronological predecessor. Independent gates can be interleaved.

5. **Flag unsatisfiable gates.** Entropy 0 = no viable resolution. Traversal blocked. Pass to `shift`.

6. **Update the constraint topology.** Write to `constraint.mmd`: new gates, state updates, typed and labelled relationships, and entropy ordering where determinable.

### Relationship notation in `constraint.mmd`

Use distinct Mermaid edge syntax for the two relationship types:

- **Chronological dependency:** `A -->|"... precedes / is a precondition for ..."| B`. Use when A must occur or be satisfied before B. The relation may span non-adjacent stages; it expresses ordering/dependency, not necessarily consecutive stage numbers.
- **Directional evidence:** `A -.->|"... output contributes evidence to ..."| B`. Use when A's output informs B's assessment or completion claim but A is not thereby asserted to be B's chronological predecessor or precondition.

Do not encode an evidential relationship as a solid chronological edge merely because its evidence flows in one direction. Label each edge with its actual relationship. Keep this distinction in the graph source; prose-only explanations are not a substitute for typed edges.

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
- [ ] Chronological dependencies and directional evidence relationships distinguished and labelled
- [ ] Unsatisfiable gates flagged (not forced)
- [ ] `constraint.mmd` updated
