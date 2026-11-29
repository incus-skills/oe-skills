---
name: traverse
description: "Use when moving through the position space to produce code and update the diagram as the topological output."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, traversal, code, tdd, convergence]
    related_skills: [constrain, reconstruct, adequate, diagram, shift, perturb, follow-gradient]
---

# Traverse

## Overview

Move through the position space, producing code as the deterministic output and updating the diagram as the topological output. The only skill that writes code. Every other skill feeds into it or is a specialization of it.

## When to Use

- After `entrain` or `entrain-existing` produces a distinction list
- After `constrain` produces the constraint graph
- After `shift` produces a `constrained` delta requiring code change

## Procedure

1. **Ingress.** Read diagrams. Identify gradient, tightest pending gate, available positions. Begin at the intersection of gradient and tightest gate.

2. **Node traversal.** At each position:
   a. Observe. Look at the code. Note what's visible.
   b. Convergence check (inline `reconstruct`). Re-derive. Perturb. Classify.
   c. Adequacy check (inline `adequate`). Red-green-refactor.
   d. Diagram update (inline `diagram`). New positions, satisfied gates, consumed positions, shifted gradient.

3. **Gate crossing.** Structural gates must be satisfied before crossing. Contingent gates are crossed with re-entry pathway preserved. Unsatisfiable gates block traversal.

4. **Cycle detection.** Returning to a visited position with a changed distinction = convergence. Same distinction = drift. Flag and escalate to `shift`.

5. **Termination.** All stable distinctions implemented, all fluid distinctions resolved or passed to `shift`, all gates on path satisfied, gradient shifted outside current task.

## What this is NOT

- Not "implement the spec." Not a single pass. Not TDD as a phase. Not a linear walk.

## Common Pitfalls

- Fixing a fluid distinction before it converges
- Forcing a gate crossing when the gate is unsatisfiable
- Ignoring cycle detection (looping without progress)
- Separating the code commit from the diagram commit

## Verification Checklist

- [ ] Ingress at gradient ∩ tightest gate
- [ ] Convergence check at each node (inline `reconstruct`)
- [ ] Adequacy check at each code-writing node (inline `adequate`)
- [ ] Diagram updated with code (one commit)
- [ ] Gates crossed correctly (structural/contingent/unsatisfiable)
- [ ] Cycles detected and handled
