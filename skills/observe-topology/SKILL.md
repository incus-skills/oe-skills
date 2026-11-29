---
name: observe-topology
description: "Use when observing a codebase's structural topology from multiple positions before identifying seams and module boundaries."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, structure, deep-module, observation]
    related_skills: [index, expose-gradient, traverse, diagram]
---

# Observe-Topology

## Overview

Observe the codebase's structure from multiple positions before identifying seams. The "deep module" is not a design principle imposed from outside — it's a converged distinction that emerges when the structural projection is stable under perturbation.

## When to Use

- At project inception, before the first `traverse`
- When `traverse` encounters a region with no existing position nodes
- When `shift` produces a delta that the implementation position cannot see
- When `expose-gradient` identifies a coupling pressure region

## Procedure

1. **Select observation positions.** Three structural axes: dependency direction, change frequency, failure propagation.

2. **Project the structure from each position.** Minimal structural sketch (10–30 lines): boundaries, dependency direction, stability, coupling, seam candidates.

3. **Compare and converge.** Convergent boundaries (all three positions) are structural. Divergent boundaries are fluid. Blind spots need `expand-position-space`.

4. **Classify the structure.** Depth, stability, coupling, load-bearing. Recorded on position nodes.

5. **Identify the deep modules.** Convergent intersection of deep + stable + loosely-coupled. The core.

6. **Update the diagram.** Position nodes, typed edges, core/shell annotations, structural risk flags.

7. **Flag structural risks.** Tightest coupling, shallowest module, most unstable region.

## What this is NOT

- Not "apply Ousterhout's principles." The principle is the convergence criterion, not the design constraint.
- Not a one-time scan. Repeated after every significant topology change.
- Not an architecture document. The diagram IS the architecture.

## Common Pitfalls

- Imposing a design principle rather than observing the structure
- Confusing a single-position observation with a converged structure
- Producing a separate architecture document instead of updating the diagram

## Verification Checklist

- [ ] Three positions observed (dependency, change frequency, failure)
- [ ] Convergent boundaries identified with classification evidence
- [ ] Divergent boundaries flagged as fluid
- [ ] Deep modules identified as the convergent intersection
- [ ] Diagram updated (no separate document)
