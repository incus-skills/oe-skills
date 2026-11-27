---
name: reconstruct
description: "Use when testing whether a distinction can be re-derived from the conditions that produced it."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, convergence, verification, perturbation]
    related_skills: [traverse, shift, diagram, adequate]
---

# Reconstruct

## Overview

Test whether a distinction can be re-derived from the conditions. If yes → topological, fix it. If no → positional, keep it fluid. The convergence test that makes a `convergence` mark *earned* rather than *assumed*.

## When to Use

- Inline within `traverse` at each node
- When `shift` produces a delta that challenges an existing `convergence` node
- When `re-enter` identifies a `convergence` node whose evidence is stale
- When `extend-skills` needs to verify a skill's perturbation is still adequate

## Procedure

1. **Re-derive.** From current conditions (not original), independently re-derive the distinction. Would a new agent arrive at the same conclusion?

2. **Perturb.** Constraint perturbation, position perturbation, opposition perturbation. If the distinction is invariant under perturbation → converged.

3. **Classify.** Converged (fix), Fluid (keep open), Positional (remove), Stale convergence (re-test with current conditions).

4. **Record evidence.** What was re-derived, under what conditions, what perturbation was applied, what held.

5. **Flag challenges.** If re-derivation fails for a `convergence` node: premature compression. Flag as `constrained` delta. Pass to `shift`.

## What this is NOT

- Not a code review. Not a test (that's `adequate`). Not a one-time check. Not human-only.

## Common Pitfalls

- Using the original derivation as evidence (must be independent re-derivation)
- Marking convergence without recording the perturbation evidence
- Resolving challenges from within the same position (requires external perturbation)

## Verification Checklist

- [ ] Re-derivation is independent of original
- [ ] Perturbation applied (at least one axis)
- [ ] Classification assigned (converged/fluid/positional/stale)
- [ ] Evidence recorded on the diagram node
- [ ] Challenges escalated to `shift` (not self-resolved)
