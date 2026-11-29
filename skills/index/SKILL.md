---
name: index
description: "Use when extracting functional roles from the topology to identify Semantic Gravitation and map observed relational structure."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, semantics, peirce, index-vs-symbol]
    related_skills: [observe-topology, shift, reconstruct, diagram]
---

# Index

## Overview

Extract the functional roles that emerge from the specific topology. Not a glossary. A relational map: what each element *does* in this project, as observed from multiple positions. Terms are indexes (observed, context-specific) not symbols (conventional, imported).

## When to Use

- After `observe-topology` produces the structural classification
- When `traverse` encounters a term whose conventional meaning doesn't match its observed role
- When `reconstruct` classifies a distinction as positional due to Semantic Gravitation
- When a new module is added and its functional role is not yet named

## Procedure

1. **Observe the functional role.** From dependency, change, and failure positions. The role is the convergent intersection.

2. **Test for Semantic Gravitation.** Index test (direct observed connection) vs. symbol (imports conventional shape). Flag gravitations.

3. **Extract the relational structure.** Adjacency, redundancy, gaps. Typed edges between role nodes.

4. **Encode in the diagram.** Role annotations on position nodes. No separate GLOSSARY.md.

5. **Flag the gravitations.** Each symbol classification is a `constrained` delta for `shift`.

6. **Check for index drift.** Roles change as code changes. Re-observe after significant topology changes.

## What this is NOT

- Not a GLOSSARY.md. Not a ubiquitous language exercise. Not a naming convention.
- Not a one-time operation. Roles are alive.

## Common Pitfalls

- Using conventional terms without testing whether they're indexes or symbols
- Producing a separate glossary file
- Treating roles as permanent rather than converged-under-current-conditions

## Verification Checklist

- [ ] Each position node has an observed role annotation
- [ ] Name status classified (index / symbol / ambiguous)
- [ ] Relational edges typed (adjacency, tension, redundancy, gap)
- [ ] Gravitations flagged as constrained deltas
- [ ] No separate GLOSSARY.md produced
