---
name: re-enter
description: "Use at session end to update the topology diagrams reflecting what changed in the position space."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, session-end, reconstruction, topology-update]
    related_skills: [diagram, calibrate, re-attribute, entrain-existing]
---

# Re-enter

## Overview

Update the topology diagrams to reflect what changed in the position space during the session. The diagram IS the handoff. There is no separate retro document.

## When to Use

- End of a work session
- Before context is lost
- Before the agent is terminated or the conversation is archived

## Procedure

1. **Reconstruct, don't summarize.** What positions were consumed? What positions are now available? What gates were satisfied? What cycles were formed? Where is the gradient now?

2. **Update the diagrams.** Call `diagram` with the changes. The diagram update IS the re-entry.

3. **Mark the anchor state.** Has the task specification changed? If yes, note it. If no, confirm.

4. **Estimate remaining entropy.** H > ε (more sessions needed) or H ≤ ε (can close)?

## What this is NOT

- Not a retro document. Not a changelog. Not a summary. Not a handoff document in the Pocock sense.

## Common Pitfalls

- Writing "we did X, then Y, then Z" (summary, not reconstruction)
- Producing a separate retro file
- Forgetting to update the gradient
- Not estimating remaining entropy

## Verification Checklist

- [ ] Positions consumed/available identified
- [ ] Gates satisfied noted
- [ ] Cycles formed recorded
- [ ] Gradient updated
- [ ] Anchor state confirmed or updated
- [ ] Entropy estimate recorded
- [ ] Diagrams committed
