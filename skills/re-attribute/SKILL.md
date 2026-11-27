---
name: re-attribute
description: "Use when transferring the observer position to a new agent without loss of reconstructability."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, handoff, re-attribution, multi-agent, drift]
    related_skills: [re-enter, entrain-existing, shift, gait]
---

# Re-Attribute

## Overview

Transfer the observer position from the current agent to a new agent without loss of reconstructability. Not a handoff (employee model). A re-positioning: the new agent is a different observer, reading the same terrain. The diagram is the handoff.

## When to Use

- End of a session where context is about to be lost
- Mid-session, when Position Drift is detected
- When `traverse` is blocked and requires a different observer position
- When the user requests a fresh perspective

## Procedure

1. **Reconstruct the position.** Where the agent is standing. What's visible from here. What's NOT visible. What's changed since last `re-enter`.

2. **Update the diagram.** The diagram update IS the handoff. No separate document.

3. **Mark the anchor state.** Confirmed or updated.

4. **Identify the re-attribution requirement.** The output must be presented as external input, not as "what I decided." Position description, not decision record.

5. **Flag the drift risk.** If the session was long, the current agent is at elevated drift risk. Flag stale distinctions.

6. **Termination condition.** Diagram updated, reconstruction written, anchor confirmed, drift flagged, deltas presented as observations.

## What this is NOT

- Not a handoff document. Not a summary. Not a continuation. Not a validation.

## Common Pitfalls

- Writing "I decided X because Y" (decision record, not position description)
- Producing a separate handoff document
- Letting the next agent "continue" rather than "re-enter"
- Not flagging drift risk in long sessions

## Verification Checklist

- [ ] Position reconstructed (not summarized)
- [ ] Diagram updated and committed
- [ ] Anchor confirmed or updated
- [ ] Output framed as position description (not decision record)
- [ ] Drift risk flagged if session was long
- [ ] Constrained deltas presented as observations
