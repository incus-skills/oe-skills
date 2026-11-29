---
name: entrain-existing
description: "Use when starting a new session on an existing project to locate the new task in the existing topology."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, ingress, multi-session, re-entry]
    related_skills: [entrain, traverse, diagram, re-enter]
---

# Entrain-Existing

## Overview

Enter an existing project by reading its topology diagrams, locating the new task in the existing structure, and extending the traversal.

## When to Use

- Start of a new session on an existing OE codebase
- The agent has the position-space map from the previous session's `re-enter`

## Procedure

1. **Read the diagrams.** Load `traversal.mmd` and `constraint.mmd`. Before touching code. The diagram is the ingress.

2. **Identify the gradient.** Where is sensitivity highest? That's where you start.

3. **Locate the new task.** Extension (adjacent to traversed positions), Insertion (between traversed positions), or Disconnection (unreached region).

4. **Check the gates.** Which constraint states are `satisfied` vs. `pending`? Cannot cross a pending gate.

5. **Observe from the gradient.** Begin traversal at the highest-sensitivity position. Note distinctions. Check local convergence and global consistency.

6. **Report.** New distinctions with status, global consistency flags, updated gradient, new available positions.

## What this is NOT

- Not `grill-me-with-docs`. Not requirements gathering. Not a single pass.

## Common Pitfalls

- Reading the code before the diagram
- Treating the diagram as ground truth rather than a map to be verified
- Resolving global consistency challenges inline (pass them to `traverse`)

## Verification Checklist

- [ ] Diagrams read before code
- [ ] Task located as extension, insertion, or disconnection
- [ ] Gate states checked
- [ ] Distinctions tagged with local and global status
- [ ] Diagram not yet modified (that's `traverse`'s job)
