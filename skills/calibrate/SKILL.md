---
name: calibrate
description: "Use when refining adequacy and sufficiency thresholds or assessing recurrence for a candidate movement."
version: 0.1.0
author: incus-skills
license: MIT
platforms: [linux, macos]
metadata:
  hermes:
    tags: [oe, operational-ecology, calibration, threshold, epsilon, feedback]
    related_skills: [anchor, re-enter, adequate, reconstruct]
---

# Calibrate

## Overview

Refine thresholds as the project reveals what makes an observation valid, traversal sufficient, and a movement recurrent enough to be treated as a pattern. `anchor` establishes initial adequacy and sufficiency values; `calibrate` updates them from evidence.

Calibration has two distinct targets:

- **Adequacy and convergence thresholds:** whether observations are valid and traversal is sufficiently complete. The FP/FN and over-/under-traversal procedure below applies here.
- **Pattern-formation threshold ε:** whether participation in a particular movement recurs sufficiently for that movement to be treated as a pattern and compressed. Its measurement basis and procedure are separate below.

## When to Use

- After every `re-enter` session when new calibration evidence exists
- When `reconstruct` produces a `stale convergence` (threshold too lenient)
- When `reconstruct` produces `positional` for a node the agent believed was converged (threshold too strict)
- When `traverse` over-traverses or under-traverses
- At project inception, after the first `traverse` pass
- When a candidate movement has accumulated new observed participation opportunities

## Measurement basis for ε

ε is assessed per candidate movement, or per explicitly identified set of movements, within a declared observation scope. It is not one collection-wide threshold applied uniformly. The calibration input identifies the movement and the scope in which its recurrence is being examined.

**Independent participation event:** an enactment of the movement in a distinct operational episode, with an independently observable trace attributable to that episode. The episode boundary establishes independence; agent identity is incidental. One agent enacting the movement in separate episodes can provide recurrent events. Multiple agents participating in one shared enactment, including a handoff within the same session, do not thereby create multiple events.

**Eligible-opportunity population:** the set of movement-specific episodes in the declared scope in which the conditions for that movement to occur were present. It is not the whole collection's activity and is not limited to episodes in which participation occurred.

Screen each candidate episode in the declared scope into one of four categories. The first three categories are eligible opportunities and form the movement-specific population; the fourth is excluded from that population:

- **Participation:** the movement was enacted and an observable trace establishes it.
- **Non-participation:** the opportunity existed and the evidence establishes that the movement was not enacted.
- **Indeterminate:** the opportunity existed, but the available evidence cannot establish whether participation occurred.
- **Not eligible:** the conditions for the movement to occur were not present; this is outside the eligible-opportunity population.

Indeterminate is a substantive evidence state, not a convenience category. It must not be silently assigned to participation or non-participation. Retain it in the opportunity record and report it separately so that uncertainty and observation coverage remain visible; do not let it silently inflate either the participation count or the established non-participation count.

The ε assessment concerns recurrence of observed participation in this movement-specific population. It does not measure agent diversity. It is distinct from the Rule 3 requirement that instrument output change when input position changes; ε is not a minimum output-change magnitude or a substitute for that requirement.

## Procedure

### Adequacy and convergence calibration

1. **Measure current threshold performance.** False positives (converged but shouldn't have been) vs. false negatives (should have converged but didn't). Over-traversal vs. under-traversal.

2. **Determine the adjustment.** Tighten/loosen adequacy or adjust the sufficiency/convergence threshold. Make small adjustments, not rewrites.

3. **Apply the adjustment.** Update ingress node metadata. Record date, evidence, old/new values.

4. **Record the calibration history.** Preserve the threshold's provenance. Without it, the threshold is a magic number.

5. **Flag convergence of the threshold.** Three+ adjustments with shrinking deltas = converging. Oscillation = anchor problem, not threshold problem.

### Pattern-formation calibration (ε)

1. **Identify the calibration target.** Name the candidate movement or set of movements and declare the observation scope.
2. **Establish eligible opportunities.** Identify the movement-specific episodes in scope where the conditions for the movement to occur were present. Record the basis for eligibility.
3. **Classify each candidate episode.** Record participation, non-participation, indeterminate, or not eligible, with the observable evidence and provenance. The first three are eligible opportunities; exclude not-eligible episodes from the population. Keep indeterminate cases explicit.
4. **Establish independent events.** Deduplicate enactments by operational episode. Multiple participants or records from one shared enactment remain one event; separate episodes may count independently, including episodes involving the same agent.
5. **Assess recurrence.** Count independent participation events for the named movement within its declared observation scope, keeping non-participation and indeterminate observations visible. The fixed operational threshold is ε = 3: three or more independent participation events meet the recurrence threshold. This is a definitional convention for pattern formation, not a statistical guarantee that coincidence has been excluded.
6. **Record the assessment.** Preserve the movement, scope, opportunity classifications, independent event count, indeterminate observations, evidence, date, observer, and any threshold decision or reason no decision was made.

The observation window is the declared observation scope for the movement being calibrated; ε does not prescribe a universal duration or episode count. Apply the same fixed threshold (ε = 3) separately to each movement, using that movement's own participation count within its declared scope. Newly identified eligible opportunities do not erase established participation events or reset a count that has met the threshold. Retain new participation, non-participation, and indeterminate observations in the record. A materially changed movement definition or observation scope requires a separately identified calibration; do not silently carry the earlier result across that change.

This section calibrates the pattern-formation threshold. The FP/FN and traversal-error procedure above calibrates adequacy and convergence thresholds. They are separate measurements.

### Numeric threshold and first calibration result

**ε = 3.** The collection's operational convention distinguishes one participation event as an occurrence, two as repetition, and three or more as recurrence. Three is the minimum count the collection treats as sufficient to identify a movement as recurrent for pattern formation and compression. This is a definitional and operational boundary, not a statistical claim that coincidence has been excluded.

The threshold is fixed; the participation count is per movement and within that movement's declared observation scope. Meeting ε for one movement does not calibrate other movements.

**First calibration result — bounded structural assessment:** Threshold met for bounded structural assessment within the declared observation scope. Five independent participation events observed; no non-participation or indeterminate episodes identified within that scope. ε = 3 is established for this movement and scope only.

## What this is NOT

- Not a config file. Not a one-time calibration. Not a user-facing knob. Not a substitute for `anchor`.
- ε is not a collection-wide score, an agent-diversity measure, or a convergence-error threshold.

## Common Pitfalls

- Making large adequacy or convergence adjustments (use small steps)
- Not recording calibration history (the threshold becomes a magic number)
- Treating oscillation as a threshold problem (it's an anchor problem)
- Letting the user set ε directly (translate feedback, don't expose the knob)
- Counting multiple participants, retries, or records from one shared enactment as independent events
- Treating indeterminate opportunities as either participation or non-participation
- Applying one movement's eligible-opportunity population to another movement
- Treating ε as a universal threshold result rather than applying the fixed count separately to each movement and declared scope

## Verification Checklist

- [ ] Adequacy/convergence FP/FN and over/under-traversal evidence measured where applicable
- [ ] Adjustment is a small step where a threshold adjustment is justified
- [ ] Ingress node updated with new values + history for adequacy/convergence calibration
- [ ] Convergence status of the threshold noted
- [ ] Oscillation flagged as anchor problem if detected
- [ ] ε calibration names the movement(s) and observation scope
- [ ] Eligible opportunities and their four-way classifications are recorded
- [ ] Independent participation events are deduplicated by episode, not agent
- [ ] Indeterminate observations remain explicit
- [ ] Recurrence assessment is recorded against ε = 3, with the movement, scope, independent event count, and evidence
