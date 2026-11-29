---
name: sort-constraints
description: "Use when sorting the issue queue by position in the constraint graph to determine traversal order."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, triage, constraint-graph, entropy]
    related_skills: [constrain, traverse, expose-gradient, diagram]
---

# Sort-Constraints

## Overview

Sort the issue queue by position in the constraint graph. Not a state machine. Not a priority queue. A topological sort: issues ordered by entropy, gate dependency, and gradient proximity.

## When to Use

- When the user asks "what should I work on?" with multiple pending issues
- When `traverse` completes and the next task is not obvious
- When `constrain` produces a graph with multiple pending gates
- When a new issue is added to the queue
- When a gate's state changes

## Procedure

1. **Position each issue in the constraint graph.** Gate dependencies, entropy, gradient distance, convergence status.

2. **Sort by least remaining freedom.** Primary: gate dependency. Secondary: entropy (ascending). Tertiary: gradient proximity. Quaternary: convergence status.

3. **Identify the traversal sequence.** Partial order, not total order. Not fixed. Not a plan.

4. **Flag the unsortable.** Unsatisfiable gates (blocked), high entropy (pre-constraint), fluid problem definition (pre-entrain).

5. **Update the diagram.** Issues as nodes with entropy, gate dependency, gradient distance.

6. **Report.** Next issue with rationale. Traversal sequence. Blocked list. Gradient annotation.

## What this is NOT

- Not a Kanban board. Not a priority queue. Not a state machine. Not a one-time sort. Not a substitute for `constrain`.

## Common Pitfalls

- Sorting by importance rather than admissibility and entropy
- Producing a total order (the graph is a partial order)
- Treating the sort as fixed (it's recomputed at every step)
- Sorting issues that haven't been entrained or constrained yet

## Verification Checklist

- [ ] Each issue positioned in the constraint graph
- [ ] Sort is by entropy + gate dependency (not priority)
- [ ] Output is a partial order (not total)
- [ ] Unsortable issues flagged with unblocking conditions
- [ ] Diagram updated
- [ ] Next issue identified with rationale
