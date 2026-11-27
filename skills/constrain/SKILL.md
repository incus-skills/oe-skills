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
