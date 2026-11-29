---
name: gait
description: "Use as the session-level orchestrator that classifies perturbations and manages the conversation cycle."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, session, orchestration, perturbation-classification]
    related_skills: [snapshot, widen, route-position, re-enter, re-attribute]
---

# Gait

## Overview

Orchestrate the session-level cycle. Classify each perturbation. Determine when a snapshot is warranted. Manage the accumulation of structure. The orchestrator of the orchestrator: `route-position` selects the next task skill. `gait` selects the next session operation.

## When to Use

Always active. `gait` is the outermost loop. Every user message, every agent output, every perturbation passes through `gait` before being routed to a task skill.

## Procedure

1. **Classify the perturbation.** Confirmatory (structure holds), Shifting (axis updated), Clarifying (frame refined).

2. **Determine the session phase.** Widening (context being opened), Cycling (perturbation → snapshot running), Closing (session ending).

3. **Route the session operation.** Based on phase + perturbation type. See decision table in SKILLS-TOPOLOGY.md.

4. **Manage the accumulation.** Track DECISIONS, JOURNAL, SKILLS, DIAGRAMS. Monitor entropy budget.

5. **Produce the continuation state.** At session end: the state of the four accumulation layers. The next session's `entrain-existing` reads all four.

## What this is NOT

- Not a chat manager. Not a task router. Not a state machine. Not a one-session operation.

## Common Pitfalls

- Classifying a shifting perturbation as confirmatory (missing the structural change)
- Triggering a snapshot for a confirmatory perturbation (unnecessary crystallization)
- Letting the session stay in Widening too long (premature delay of crystallization)
- Not tracking the entropy budget (session becomes unstable)

## Verification Checklist

- [ ] Every perturbation classified (confirmatory/shifting/clarifying)
- [ ] Session phase determined (widening/cycling/closing)
- [ ] Correct session operation routed
- [ ] Accumulation layers tracked
- [ ] Entropy budget monitored
- [ ] Continuation state produced at session end
