---
name: calibrate
description: "Use when refining the adequacy and sufficiency thresholds based on session evidence."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, calibration, threshold, epsilon, feedback]
    related_skills: [anchor, re-enter, adequate, reconstruct]
---

# Calibrate

## Overview

Refine the adequacy and sufficiency thresholds as the project reveals what "valid" and "sufficient" actually mean in practice. `anchor` set the initial values. `calibrate` updates them.

## When to Use

- After every `re-enter` session
- When `reconstruct` produces a `stale convergence` (threshold too lenient)
- When `reconstruct` produces `positional` for a node the agent believed was converged (threshold too strict)
- When `traverse` over-traverses or under-traverses
- At project inception, after the first `traverse` pass

## Procedure

1. **Measure current threshold performance.** False positives (converged but shouldn't have been) vs. false negatives (should have converged but didn't). Over-traversal vs. under-traversal.

2. **Determine the adjustment.** Tighten/loosen adequacy. Raise/lower ε. Small steps, not rewrites.

3. **Apply the adjustment.** Update ingress node metadata. Record date, evidence, old/new values.

4. **Record the calibration history.** The threshold's provenance. Without it, the threshold is a magic number.

5. **Flag convergence of the threshold.** Three+ adjustments with shrinking deltas = converging. Oscillation = anchor problem, not threshold problem.

## What this is NOT

- Not a config file. Not a one-time calibration. Not a user-facing knob. Not a substitute for `anchor`.

## Common Pitfalls

- Making large adjustments (use small steps)
- Not recording the history (threshold becomes a magic number)
- Treating oscillation as a threshold problem (it's an anchor problem)
- Letting the user set ε directly (translate feedback, don't expose the knob)

## Verification Checklist

- [ ] FP/FN ratio measured
- [ ] Over/under-traversal measured
- [ ] Adjustment is a small step
- [ ] Ingress node updated with new values + history
- [ ] Convergence status of threshold noted
- [ ] Oscillation flagged as anchor problem if detected
