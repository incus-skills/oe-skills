---
name: entrain
description: "Use when first encountering a new task to observe it from multiple positions before fixing any projection."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, observation, convergence, perturbation]
    related_skills: [anchor, constrain, traverse, entrain-existing]
---

# Entrain

## Overview

Observe the task from multiple positions before fixing any projection. No artifact is produced. The output is a set of distinctions, each tagged with its convergence status.

## When to Use

- First contact with a new task or feature
- Before any implementation decision is made
- Re-entrant: callable mid-traversal when a new distinction emerges

## Procedure

1. **Initial observation.** Describe the task in your own words. State the three or four distinctions you can already see. Do not name them with conventional terms yet.

2. **Self-perturbation.** For each distinction, shift your position: apply a different constraint, assume the opposite, ask "what would this look like if the user's actual need were the adjacent one?"

3. **Convergence check.** For each distinction after perturbation: did it change? → `fluid`. Did it hold? → `stable`.

4. **Report.** Present distinctions with status: `stable` ("X is Y") or `fluid` ("X might be Y or Z depending on [constraint]").

## What this is NOT

- Not an interview. Not a PRD. Not a domain model. Not a single pass.

## Common Pitfalls

- Naming distinctions with conventional terms before observing their functional role (Semantic Gravitation)
- Treating the first observation as converged without perturbation
- Producing a document instead of a distinction list

## Verification Checklist

- [ ] Each distinction is tagged `stable` or `fluid`
- [ ] No conventional terms used without observed justification
- [ ] Perturbation was applied to each distinction
- [ ] No artifact produced (difference only)
