---
name: snapshot
description: "Use when committing the current structural state as a reference point for the next perturbation."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, crystallization, commit, wfc, reference-point]
    related_skills: [gait, diagram, re-enter, widen]
---

# Snapshot

## Overview

Commit the current structural state as a reference point. Not a document. A diagram commit: the current state of the diagrams, fixed in version control with a message encoding the perturbation type and structural delta.

## When to Use

- `gait` classifies a perturbation as **shifting**
- `gait` classifies a perturbation as **clarifying** (tightening)
- The user explicitly requests a snapshot
- `traverse` completes a significant topology change
- The session's entropy budget exceeds a threshold

## Procedure

1. **Calculate the delta.** Topological delta since the last snapshot: nodes added/modified/removed, edges changed, annotations updated.

2. **Classify the snapshot.** Decision (distinction fixed), Frame (interpretive shift), or Milestone (significant topological change).

3. **Commit.** Git commit of the diagram files. Message encodes: type, triggering perturbation, structural delta, convergence evidence.

4. **Update the accumulation layers.** DECISIONS, JOURNAL, SKILLS, DIAGRAMS.

5. **Verify reconstructability.** A new agent reading the committed diagrams + commit message can re-derive the structural state.

## What this is NOT

- Not a document. Not a summary. Not a checkpoint. Not a one-time operation. Not a substitute for `diagram`.

## Common Pitfalls

- Writing a narrative instead of a topological state
- Committing without convergence evidence (premature compression)
- Forgetting to update the accumulation layers
- Producing a separate SNAPSHOTS/ file (the git history IS the log)

## Verification Checklist

- [ ] Delta calculated (topological, not textual)
- [ ] Snapshot classified (decision/frame/milestone)
- [ ] Committed with proper message
- [ ] Accumulation layers updated
- [ ] Reconstructability test passed
