---
name: map-entropy
description: "Use when maintaining the persistent topology of the position space across sessions as the multi-session map."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, multi-session, map, entropy, wayfinder-corollary]
    related_skills: [re-enter, entrain-existing, traverse, constrain, expose-gradient, diagram]
---

# Map-Entropy

## Overview

Maintain the persistent topology of the position space across sessions.
Not a ticket tracker. Not a project plan. A map of where the observer
can go, where it has been, and where the gradient is steepest.

## When to Use

- Written by `re-enter` at session end
- Read by `entrain-existing` at session start
- Updated by `traverse` when a new position is consumed or opened
  during a session

## Procedure

The map has four regions:

### 1. Traversed (consumed positions)

Positions that have been visited and whose distinctions are `stable`.
Each entry records:
- The distinction that was fixed
- The convergence evidence (what perturbation was applied, what held)
- The constraint it now imposes on adjacent positions

These are the "docs" of the system. They are not a glossary. They are
*converged observations with their convergence evidence attached*.
The evidence is what makes them reconstructable — if you remove it,
you have a positional artifact, not a topological one.

### 2. Available (untraversed positions)

Positions that are reachable given the current constraint set.
Each entry records:
- What would be visible from this position (the expected distinction)
- What constraint gates it (what must be true for this position to
  be admissible)
- Its adjacency to traversed positions (which stable distinctions
  it would extend or challenge)

### 3. Constrained (blocked positions)

Positions that exist but are not currently reachable.
Each entry records:
- What constraint blocks it
- What would need to change to unblock it
- Whether the block is `structural` (the constraint is load-bearing
  and removing it changes the topology) or `contingent` (the
  constraint is a choice that could be revisited)

### 4. Gradient (high-sensitivity regions)

Positions where the distinction is most sensitive to position —
where a small shift produces a large change in what's visible.
These are the regions where the next session should begin its
traversal. They are the "where the work is" signal.

## What this is NOT

- Not a ticket list. A "ticket" in Pocock's wayfinder is a unit of
  work to be done. A "position" here is a unit of *observation* to
  be made. The work is the traversal; the position is where you're
  standing when you do it.
- Not a Gantt chart. There is no sequence. The positions are not
  ordered. The traversal order is determined by the gradient, not
  by a plan.
- Not a decision log. The decisions are in the traversed region,
  with their convergence evidence. This is not a log of "we decided
  X." It's a record of "from position P, under constraint C, the
  distinction D was observed and held under perturbation."
- Not a spec. A spec is a projection from one position. This is a
  *map of positions*. It contains no single projection. It contains
  the *space of possible projections*.

## Common Pitfalls

- Treating positions as tickets (units of work rather than units
  of observation)
- Ordering the positions (the gradient determines order, not a plan)
- Removing convergence evidence from traversed positions (destroys
  reconstructability)
- Treating the map as complete (it's re-entered and extended each
  session)

## Verification Checklist

- [ ] Traversed region carries convergence evidence per entry
- [ ] Available region records gate + adjacency per entry
- [ ] Constrained region is typed (structural vs. contingent)
- [ ] Gradient region identifies the "where the work is" signal
- [ ] No positions ordered (the gradient determines traversal order)
- [ ] Map is re-entered at session start, extended at session end

## Termination

The map is complete when the available region is empty (all positions
traversed) OR the gradient region is empty (no high-sensitivity
regions remain — the topology is fully converged). In practice, for
a multi-session project, the map is *never* complete. It is
*re-entered* each session and *extended* as new positions become
available through the work.

## Handoff

The map is the input to `entrain-existing`. The next agent does not
read a spec. It reads the map, sees the gradient, sees the available
positions, and *chooses where to start*. That choice is the re-entry.
