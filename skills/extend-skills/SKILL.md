---
name: extend-skills
description: "Use when managing the project-specific skills area as a self-modifying topology."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, self-modification, autopoietic, skill-evolution]
    related_skills: [re-enter, route-position, diagram]
---

# Extend-Skills

## Overview

Manage the project-specific skills area as a self-modifying topology. The skills are not fixed. They are part of the project's ecology. Agents add, modify, and retire skills as the project evolves.

## When to Use

- When a traversal reveals a recurring pattern not covered by an existing skill
- When an existing skill produces `constrained` deltas repeatedly
- When a new constraint topology state requires a new control surface
- At `re-enter`: if the session revealed a skill should be modified or retired

## Procedure

### Adding a skill
1. Identify the gap (recurring, uncovered, stable convergence condition).
2. Write the skill (same structure: Purpose, Trigger, Procedure, What this is NOT, Termination, Output).
3. Update the skills topology (new node, adjacencies, gates, gradient).
4. Validate (not a duplicate, clear trigger, clear output, invocable from topology alone).

### Modifying a skill
1. Identify the failure (repeated constrained deltas, premature convergence).
2. Determine the change (wider perturbation, different axis, new gate).
3. Apply edit authorization rules.
4. Update the skills topology if adjacencies or gates change.

### Retiring a skill
1. Identify the obsolescence (constraint permanently satisfied, position fully traversed, subsumed).
2. Verify no other skill depends on it.
3. Remove the node. Mark as `retired` in commit history.

## The Recursive Property

The skills area is the OE's autopoietic core. The system produces the components (skills) that realize the system. The skills are grown from the project's own traversal history. The skills topology is the map of this self-modification.

## What this is NOT

- Not a plugin system. Not a marketplace. Not a version control problem.

## Common Pitfalls

- Adding a skill that duplicates an existing one
- Retiring a skill that other skills depend on
- Modifying the topology from any skill other than `extend-skills`
- Not recording the retirement (the retirement is a topological event)

## Verification Checklist

- [ ] Gap identified with evidence (recurring pattern, repeated deltas)
- [ ] Skill written with full structure
- [ ] Skills topology updated (node, edges, gates)
- [ ] Not a duplicate (checked adjacency)
- [ ] Edit authorization applied (rationale, evidence, impact, one-sentence)
- [ ] Committed with rationale
