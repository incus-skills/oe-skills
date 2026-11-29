---
name: expose-gradient
description: "Use when scanning the topology to identify where structural sensitivity is highest and what operation the gradient requires."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, gradient, sensitivity, scan]
    related_skills: [traverse, constrain, perturb, reconstruct, diagram]
---

# Expose-Gradient

## Overview

Scan the topology to identify where sensitivity is highest. Not a code smell scan. A traversal that measures where the distinction changes most under small position shifts. The output is the `gradient` annotation in `traversal.mmd`.

## When to Use

- At project inception (initial gradient mapping)
- After a `traverse` pass that significantly changes the topology
- When the user asks "what should I work on next?" or "where's the risk?"
- When `constrain` produces a graph with no tight gates

## Procedure

1. **Enumerate positions.** From `traversal.mmd`: all position nodes, their status, their adjacency.

2. **Measure sensitivity at each position.** Dependency perturbation, abstraction perturbation, boundary perturbation. Score = magnitude of structural change per unit perturbation.

3. **Classify the gradient.** Convergence pressure, constraint pressure, coupling pressure, drift pressure, void pressure.

4. **Rank and annotate.** Top 1–3 positions get `gradient` nodes with sensitivity type and recommended operation.

5. **Check for gradient inversion.** Shift to adjacent position. Does sensitivity drop? If yes, false gradient (observer's ignorance). If no, true gradient (structural).

6. **Report.** Ranked gradient, recommended operations, true vs. false classification, false-alarm list.

## What this is NOT

- Not a code smell scan. Not a complexity metric. Not a one-time scan.
- Not a substitute for `constrain` (gradient is "where," constraint is "what").

## Common Pitfalls

- Confusing observer ignorance (void pressure) with structural complexity
- Annotating false gradients without the inversion check
- Treating the gradient as static rather than shifting with topology changes

## Verification Checklist

- [ ] Sensitivity measured at all position nodes
- [ ] Gradient classified by type (convergence/constraint/coupling/drift/void)
- [ ] Inversion check performed (true vs. false)
- [ ] Top 1–3 annotated in `traversal.mmd`
- [ ] Recommended operation stated for each gradient node
