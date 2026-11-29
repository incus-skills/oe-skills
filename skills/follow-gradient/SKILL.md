---
name: follow-gradient
description: "Use when diagnosing a bug by traversing from the failure surface toward the root cause via gradient descent."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, debugging, gradient-descent, root-cause]
    related_skills: [traverse, perturb, diagram, adequate]
---

# Follow-Gradient

## Overview

Diagnose a bug by traversing the position space from the failure surface toward the root cause. The bug is a region of high entropy. The diagnosis is gradient descent: each step reduces entropy until the convergence point (root cause) is reached.

## When to Use

- A test fails and the cause is not immediately obvious
- A `shift` produces a `constrained` delta that is a failure
- A user reports a failure the test suite doesn't catch
- A `traverse` pass passes its own tests but fails in integration

## Procedure

1. **Locate the failure in the topology.** Module boundary, constraint boundary, position boundary, or temporal boundary.

2. **Select three positions.** Determined by boundary type (caller/callee/contract, pre-gate/post-gate/gate, implementation/integration/failure, state-before/state-after/transition).

3. **Project and compare.** Root cause is the convergent element that is *wrong*. Divergent elements are symptoms.

4. **Gradient descent.** Record the path from failure surface to root cause. Each step is an entropy reduction.

5. **Fix and verify.** Minimal fix. Re-run failing test. Run adjacent tests. The fix is a convergence event.

6. **Diagram update.** Root cause marked `convergence` with the descent path as evidence. Missing gates added. Re-entry pathways added.

7. **Check for cascade.** Re-run `constrain` and `reconstruct` on the affected region. Is the fix stable under perturbation?

## What this is NOT

- Not "reproduce, add test, fix." Not a binary search. Not a one-session operation. Not a post-mortem.

## Common Pitfalls

- Treating the symptom (divergent element) as the root cause (convergent element)
- Forcing a fix when the root cause is in a constrained region
- Skipping the cascade check (the fix may not be converged)
- Writing a post-mortem instead of updating the topology

## Verification Checklist

- [ ] Failure located at a specific boundary type
- [ ] Three positions selected based on boundary
- [ ] Root cause is the convergent element that is wrong
- [ ] Descent path recorded as convergence evidence
- [ ] Fix is minimal and verified
- [ ] Diagram updated (gate, re-entry pathway, gradient)
- [ ] Cascade check performed
