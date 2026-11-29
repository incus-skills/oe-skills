---
name: adequate
description: "Use when enforcing the adequacy threshold at the code level through test-as-perturbation."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, tdd, test, perturbation, convergence]
    related_skills: [traverse, calibrate, reconstruct]
---

# Adequate

## Overview

Enforce the adequacy threshold at the code level. The test IS the perturbation. Red = observation from a different position. Green = convergence check. Refactor = reconstruction.

## When to Use

- Inline within `traverse` at step 2c
- When `reconstruct` classifies a distinction as converged but no test would detect regression
- When `shift` produces a delta that is a test gap
- When `calibrate` tightens the adequacy threshold

## Procedure

1. **Red — the perturbation.** Write a failing test. Input, state, or contract perturbation. Minimal: one perturbation, one assertion. If it passes, it's not a perturbation — find one that fails.

2. **Green — the convergence check.** Minimal code that passes. No refactoring. No drive-by improvements. The passing test verifies the distinction at the code level.

3. **Refactor — the reconstruction.** Only if structure is unclear. Must not change behavior. Test must still pass.

4. **Threshold check.** How many independent perturbation axes does the suite cover? Are they independent? Any structurally untestable axes?

5. **Record.** The test file IS the convergence evidence. No separate artifact.

## What this is NOT

- Not TDD as a methodology (purpose is convergence verification, not code production)
- Not a test suite (one perturbation per invocation)
- Not a quality gate (node-level verification, not shipping decision)
- Not a substitute for `reconstruct` (different levels: code vs. diagram)

## Common Pitfalls

- Writing a test that passes (not a perturbation, a confirmation)
- Making the minimal fix too large (split the perturbation)
- Refactoring in the green step (separate concern)
- Ignoring the threshold check (coverage may be insufficient)

## Verification Checklist

- [ ] Test fails before the fix (red is genuine)
- [ ] Fix is minimal (smallest change that passes)
- [ ] Refactor doesn't change behavior (test still passes)
- [ ] Threshold met or gap flagged
- [ ] Test file is the evidence (no separate artifact)
