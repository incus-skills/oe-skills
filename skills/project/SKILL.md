---
name: project
description: "Use when shaping the projection that passes from the implementation position to the integration position (the PR)."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, pr, projection, reconstructability, integration]
    related_skills: [traverse, diagram, shift, re-attribute]
---

# Project

## Overview

Shape the projection that passes from the implementation position to the integration position. Not a PR template. A reconstructable projection: the reviewer must be able to re-derive the structure from the diff, not just read a summary.

## When to Use

- When `traverse` completes changes ready for integration
- When a change crosses a module boundary
- When `shift` produces a delta requiring integration-level resolution

## Procedure

1. **Determine the projection boundary.** Seam + contract + perturbation surface.

2. **Shape the diff.** Three layers: terrain change (code), map change (diagram), convergence evidence (tests + reconstruction).

3. **Write the projection description.** Four parts: where I was standing, what I saw, what you should see, what I could NOT see.

4. **Check reconstructability.** Can a fresh agent re-derive the structure from the PR alone? Can the reviewer re-derive the convergence? Is the re-entry pathway traversable?

5. **Gate the merge.** All three layers present. All four description parts present. Reconstructability test passes. Deltas resolved or deferred. Diagram consistent with code.

## What this is NOT

- Not a PR template. Not a changelog. Not a summary. Not a single projection (the merge is the convergence of two projections).

## Common Pitfalls

- Writing a summary instead of a position description
- Omitting the "what I could NOT see" section (blind spots are the reviewer's territory)
- Skipping the reconstructability test
- Separating the code commit from the diagram commit

## Verification Checklist

- [ ] Three layers present (code, diagram, evidence)
- [ ] Four-part description complete
- [ ] Reconstructability test passed (fresh agent can re-derive)
- [ ] Re-entry pathway is traversable
- [ ] Constrained deltas resolved or explicitly deferred
- [ ] Diagram consistent with code
