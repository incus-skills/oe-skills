---
name: perturb
description: "Use when applying three different observer positions to a design decision to test convergence before commitment."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, perturbation, design, convergence, prototype]
    related_skills: [traverse, constrain, reconstruct, follow-gradient, expose-gradient]
---

# Perturb

## Overview

Apply three different observer positions to a design decision and report the delta between the resulting projections. Not a design exploration. A convergence test. The "keep one" decision is made by convergence status, not by preference.

## When to Use

- When `traverse` encounters a design decision that is `fluid`
- When `reconstruct` classifies a distinction as fluid in the design space
- When `constrain` identifies a gate with entropy > 3
- When `shift` says the implementation position can't see whether a choice is load-bearing

## Procedure

1. **Select three positions.** Simplicity (fewest components), Failure (what breaks first), Extension (what's the next change). Three axes, not three options.

2. **Project.** From each position, produce a minimal structural sketch (5–15 lines). Component boundaries, dependency direction, seam, failure surface.

3. **Compare.** Convergent elements (all three agree = structural). Divergent elements (position-dependent). Blind spots (only one position sees them).

4. **Convergence classification.** All agree → converged (fix). Two agree, one diverges → partially converged (integrate the divergence). All diverge → fully fluid (return to `constrain`).

5. **Record.** Convergent core as `convergence` node. Divergent elements as `fluid` sub-nodes. Blind spots as `available` positions.

## What this is NOT

- Not "build three prototypes and pick the best." Not a design review. Not a one-time operation. Not a substitute for `traverse`.

## Common Pitfalls

- Implementing instead of observing (if you can't describe it in 15 lines, step back)
- Picking one when all three diverge (return to `constrain` instead)
- Treating the three positions as "three design options" rather than three observation axes

## Verification Checklist

- [ ] Three positions are genuinely different axes
- [ ] Each projection is ≤ 15 lines (structural sketch, not implementation)
- [ ] Convergence/divergence classified
- [ ] If fully fluid: returned to `constrain` (not picked)
- [ ] Convergent core recorded with three-projection evidence
