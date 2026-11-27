---
name: shift
description: "Use when shifting the observer position to report the difference between the implementation position and a review position."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, perturbation, review, delta, position-shift]
    related_skills: [traverse, reconstruct, diagram, re-attribute]
---

# Shift

## Overview

Report the difference between the implementation position and the review position. Not a verdict. A delta. The review agent shifts the observer position and reports what changed.

## When to Use

- After a code change is complete (a `traverse` pass produces output)
- When `traverse` is blocked at an `unsatisfiable` gate
- When `reconstruct` flags a convergence challenge
- When Position Drift is detected

## Procedure

1. **Adopt a different position.** Integration, failure, deletion, or user position. Not the implementation position.

2. **Observe from that position.** Note what's visible that the implementation position would not have seen.

3. **Report the delta.** What is visible from here that wasn't visible from there. What is NOT visible from here that was visible from there. Where the two positions disagree.

4. **Flag convergence status.** `constrained` (real structural issue) or `fluid` (preference).

## What this is NOT

- Not a code review. Not a second implementation. Not a verdict. Not a single position.

## Common Pitfalls

- Checking compliance against a spec (representation substitution)
- Rewriting the code (that's `traverse`)
- Saying "approved" or "rejected" (that's a verdict, not a delta)
- Staying in the same position (not a shift)

## Verification Checklist

- [ ] Position is genuinely different from implementation
- [ ] Delta reported (not verdict)
- [ ] Constrained vs. fluid classification applied
- [ ] Delta passed back to `traverse` (not resolved here)
