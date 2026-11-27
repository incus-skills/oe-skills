---
name: diagram
description: "Use when maintaining the two topology diagrams as the primary project artifacts and validating them against the code."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, diagram, mermaid, topology, map]
    related_skills: [traverse, re-enter, constrain, index, extend-skills, project]
---

# Diagram

## Overview

Maintain the two topology diagrams (traversal + constraint) as the primary project artifacts. The diagram IS the documentation. It is the map. It is what the next session reads before touching code.

## When to Use

- At project inception (create initial diagrams)
- After any `traverse` pass that changes the codebase structure
- After any `re-enter` session
- When `shift` produces a `constrained` delta that affects topology

## Procedure

1. **Read current state.** Load both diagrams. Identify convergence nodes, fluid nodes, gate states, gradient.

2. **Determine what changed.** New modules → new position nodes. New tests/migrations → new guards. Changed boundaries → updated edges. Resolved constraints → gates satisfied.

3. **Apply edit authorization.** Rationale (observed, not prescribed). Convergence evidence. Impact assessment. One-sentence human-readable description.

4. **Validate.** No phantoms. No broken re-entry pathways. Cross-references consistent. Human interpretability test passes.

5. **Commit.** Diagram change committed alongside code change. One unit.

## What this is NOT

- Not a spec. Not a changelog. Not a GLOSSARY. Not a single diagram.

## Common Pitfalls

- Committing code without the diagram (incomplete)
- Creating phantom nodes (no corresponding code region)
- Skipping the human interpretability test
- Treating the diagram as a description rather than a map

## Verification Checklist

- [ ] Every node corresponds to a code region
- [ ] Every guard corresponds to a code constraint
- [ ] Every re-entry pathway is walkable
- [ ] Cross-references between diagrams are consistent
- [ ] Human can determine: where work is, what's constrained, where to start, how to get back
- [ ] Committed with the code change
