---
name: anchor
description: "Use when establishing the fixed reference frame for a new project or re-verifying the task specification against the current topology."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, ingress, reference-frame, convergence]
    related_skills: [entrain, entrain-existing, calibrate]
---

# Anchor

## Overview

Establish the external anchor: the fixed reference frame against which all observer positions are measured. Without the anchor, the position space is unmeasurable. The anchor is the origin of the coordinate system, not a coordinate in it.

## When to Use

- Project inception (before any other skill is invoked)
- When the task specification changes
- When `re-enter` detects anchor drift
- When a new project region is opened outside the existing anchor

## Procedure

1. **State the anchor.** One sentence. Falsifiable. Position-invariant. Stable under perturbation.

2. **Separate anchor from projection.** The user's task description is a projection. Extract the position-invariant core. Test: ask the user to describe the task from a different angle. If the core is the same, it's the anchor.

3. **Record in diagram.** The anchor is a property of the ingress node in `traversal.mmd`. Not a separate file.

4. **Establish thresholds.** Adequacy threshold (what makes an observation valid) and sufficiency threshold ε (what makes traversal complete). Initial values, refined by `calibrate`.

5. **Verify against existing topology.** For existing projects: does the new task's anchor conflict with the existing topology? If yes, flag as `constrained` delta.

6. **Confirm with user.** Present the anchor, falsification condition, and thresholds. User confirms or corrects.

## What this is NOT

- Not a wizard. No guided tour. One convergence test, repeated until answered.
- Not a PRD. Position-invariant, not positional.
- Not a spec. One sentence, not a detailed description.
- Not one-time. Re-verified at every `re-enter`.

## Common Pitfalls

- Treating the user's first description as the anchor without perturbation testing
- Setting ε too low at inception (causes over-traversal) or too high (causes under-traversal)
- Forgetting that the anchor can change — it's stable *under current conditions*, not permanently

## Verification Checklist

- [ ] Anchor is one sentence, falsifiable, position-invariant
- [ ] Falsification condition stated
- [ ] Adequacy and sufficiency thresholds set
- [ ] Ingress node in `traversal.mmd` updated
- [ ] User confirmed
