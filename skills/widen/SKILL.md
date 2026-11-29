---
name: widen
description: "Use when expanding the conversation's state space to delay crystallization and open new axes of observation."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, widening, context, anti-snapshot, frame]
    related_skills: [gait, snapshot, entrain, expand-position-space]
---

# Widen

## Overview

Expand the conversation's state space. Delay crystallization. Open the frame. The anti-snapshot: the operation that keeps the state space open when the agent or the human is tempted to compress prematurely.

## When to Use

- The goal is stated but the context is too narrow
- A perturbation arrives that the current structure can't absorb
- The user says "let's look at this differently" or "what if we also considered..."
- `gait` classifies a perturbation as **clarifying** (opening the frame)
- The session's entropy budget is too low (crystallizing too fast)
- `expand-position-space` identifies a gap in the conversation (not the codebase)

## Procedure

1. **Identify the current frame's boundaries.** What's in play? What's not? What was dropped?

2. **Select the widening axis.** Implied by the perturbation. Illuminates a gap in the structure. Tests the anchor's falsification condition.

3. **Open the axis.** Name it. State what it reveals. Delay crystallization. Mark it in the diagram as `available` with `void pressure`.

4. **Observe from the new axis.** What's visible? What changes? What new distinctions appear? All fluid. Not converged.

5. **Check for over-widening.** Can the agent produce a coherent description? Is the anchor still coherent?

6. **Report.** New axis, fluid distinctions, updated gradient, frame boundary, over-widening check.

## What this is NOT

- Not "do more research." Not "add a requirement." Not `expand-position-space` (codebase vs. conversation). Not `entrain` (observation vs. expansion of the observation space). Not a one-time operation.

## Common Pitfalls

- Widening without a specific axis (vague "let's explore more")
- Forgetting to delay crystallization during the widening
- Over-widening (too many axes, structure becomes unmanageable)
- Widening in a way that contradicts the anchor without flagging it

## Verification Checklist

- [ ] Current frame boundaries identified
- [ ] New axis selected with justification
- [ ] Crystallization delayed (no snapshot during widening)
- [ ] New axis marked in diagram as `available`
- [ ] Observations from new axis noted as fluid
- [ ] Over-widening check passed
- [ ] Anchor coherence confirmed
