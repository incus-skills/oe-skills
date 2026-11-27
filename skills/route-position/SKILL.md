---
name: route-position
description: "Use when selecting the observer position (skill) appropriate for the current node in the project topology."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, routing, orchestration, state-dependent]
    related_skills: [traverse, constrain, reconstruct, shift, perturb, gait]
---

# Route-Position

## Overview

Select the observer position (skill) appropriate for the current node in the project topology. Not a pipeline. Not a state machine. A router that reads the current topological state and determines which skill is the correct perturbation instrument.

## When to Use

- At the start of every session (after `entrain-existing`)
- After every `traverse` step that changes topological state
- After every `shift` delta
- When `traverse` is blocked
- When the user asks "what should I do next?"

## Procedure

1. **Read the current topological state.** Position, gradient, constraint, fluid distinctions, blocks.

2. **Read the skills topology.** Available skills, gated skills, adjacent skills, skills gradient.

3. **Route.** Decision table based on topological state (not fixed sequence). See SKILLS-TOPOLOGY.md for the full table.

4. **Check gates on the skill.** Is the precondition satisfied? If not, route to the skill that satisfies the gate.

5. **Check for cycles.** Same skill invoked 3+ times without topological progress = drift. Escalate to `shift`.

6. **Report the route.** Selected skill, rationale, gate check, next expected route.

## What this is NOT

- Not a state machine. Not a priority queue. Not a human decision. Not a one-time decision. Not a skill (produces a pointer, not an artifact).

## Common Pitfalls

- Routing by user intent rather than topological state
- Ignoring the gate check (routing to a skill whose precondition isn't met)
- Missing the drift cycle (3+ repetitions without progress)
- Treating the routing as fixed rather than re-evaluated after every step

## Verification Checklist

- [ ] Topological state read from diagrams
- [ ] Skills topology read
- [ ] Route determined by state (not sequence)
- [ ] Gate checked before routing
- [ ] Cycle/drift check performed
- [ ] Route reported with rationale
