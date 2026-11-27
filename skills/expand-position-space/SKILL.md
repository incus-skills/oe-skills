---
name: expand-position-space
description: "Use when deliberately adding new observer positions to the topology that were not previously available."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, expansion, position-space, capability, research]
    related_skills: [traverse, constrain, extend-skills, diagram]
---

# Expand-Position-Space

## Overview

Deliberately add new observer positions to the topology that were not previously available. Not "research." A topological operation: the position space is grown, not read.

## When to Use

- When `constrain` identifies a gate as `unsatisfiable` from the current position
- When `shift` says "this position cannot see the failure"
- When `traverse` reaches the boundary of the available region
- When `reconstruct` classifies a distinction as positional
- When the user says "I don't know what I don't know"
- When `expose-gradient` identifies a `void pressure` region

## Procedure

1. **Identify the gap.** What is not visible? What kind of observation would make it visible? What region of the code does the new position correspond to?

2. **Define the new position.** Name, observation type, adjacency, gate, expected distinction.

3. **Build the gate (if it doesn't exist).** The gate is the tool that enables the observation. A `traverse` task.

4. **Validate the new position.** Not a phantom. Not a duplicate. Reachable. Consistent with the anchor.

5. **Add to the diagram.** New position node, adjacencies, gate, `available` status, gradient update.

6. **Update the skills topology (if needed).** If the new position requires a new skill, call `extend-skills`.

7. **Report.** New position, gate status, expected distinction, updated gradient, skill gap.

## What this is NOT

- Not "do more research." Not "add more context to the prompt." Not "use a different model." Not a one-time operation. Not a substitute for `constrain`.

## Common Pitfalls

- Adding a position with no corresponding code region (phantom)
- Adding a position without a gate (unbounded observation)
- Treating the expansion as "more research" rather than "new capability"
- Duplicating an existing position with a different name

## Verification Checklist

- [ ] Gap identified (specific observation type missing)
- [ ] New position defined (name, type, adjacency, gate, expected distinction)
- [ ] Gate exists or flagged for construction
- [ ] Not a phantom, not a duplicate, reachable, anchor-consistent
- [ ] Diagram updated
- [ ] Skills topology updated if new skill needed
