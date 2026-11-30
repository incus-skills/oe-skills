# OE Orientation — Interpretive Environment and Agent-Directed Traversal

## Status and authority

**Status:** Current development orientation, grounded in the provisional development record in `audits/skills-as-interpretive-environments.md`.

This document makes the present design position explicit. It is an orientation for developing, presenting, and examining the OE collection. It does not amend `POLICY.md`, define a new instrument, change `SKILLS-TOPOLOGY.md`, or impose a skill-construction contract. Where a normative policy or instrument specification governs an operation, that authority remains in place.

The position is open to revision through observation and evidence. Its causal claims about agent behaviour remain hypotheses unless separately demonstrated.

## Orientation

**Make the interpretive environment legible; preserve the agent's capacity to interpret and navigate it.**

OE should present its concepts, instruments, relationships, boundaries, constraints, and evidence in forms that an agent can inspect and reason through. The collection is not merely a set of answers or a route through predetermined steps. Its structure can contribute to the interpretive environment in which an agent identifies what matters to a task, discovers relevant relationships, resolves uncertainty, and determines whether it has sufficient grounding.

The design concern is therefore the quality and legibility of the environment, not control of the agent's internal reasoning.

## Environment design and trajectory control

Keep two design activities distinct:

- **Environment design** exposes the collection's structure: its resources, roles, relationships, dependencies, constraints, scopes, boundaries, and evidence surfaces.
- **Trajectory control** prescribes which resources the agent must consult, the order in which it must consult them, the path it must follow, or the point at which it must stop.

OE should develop the first without casually substituting the second for it. A relationship may make a next step discoverable without making that step mandatory. A diagram may expose a dependency without directing the agent to traverse it. The agent retains responsibility for deciding which relationships are relevant to the task, how to navigate them, and when its understanding is sufficiently grounded.

This is not a prohibition on explicit operational requirements. Where an actual instrument, safety boundary, governance rule, or task contract requires a specific action or sequence, that requirement remains explicit and authoritative. The distinction is between justified constraints and unnecessary prescription of an interpretive trajectory.

## Calibrated information and sufficiency deficits

Entrypoints and intermediate resources should provide enough orientation for an agent to recognise the shape of the domain, the available operations, and the boundaries of what the current material establishes. They should not inadvertently make task-specific information appear established when it remains in a more specific resource.

A **sufficiency deficit** is the task-relevant gap between what the currently consulted material establishes and what the agent needs to establish. A well-presented collection can make that gap recognisable and make resources capable of resolving it discoverable through their relationships and descriptions.

The intended bias is agent-directed continuation: the agent identifies a deficit, reasons about which resource may resolve it, chooses whether and where to continue, interprets what it finds, and reassesses what remains unresolved. The collection does not need to state a mandatory next hop.

Calibration is contextual, not a fixed amount of information:

- If an entrypoint supplies enough detail to support plausible completion from prior knowledge, an agent may stop before acquiring collection-specific information the task requires.
- If it supplies too little orientation to identify what is missing or how the collection may resolve it, the agent may guess, stall, or fail to discover relevant material.
- Between these conditions, orientation can make a genuine task-relevant deficit visible while preserving the resolving detail in the appropriate resources.

Do not turn this observation into a rule that every entrypoint must manufacture a deficit. The deficit must arise from the task's actual information requirements. A resource may resolve several requirements, reveal a dependency, show that a suspected deficit does not apply, introduce uncertainty, or establish that further retrieval is unnecessary.

## Relationships and structural representations

Make relationships legible where they materially affect interpretation. Candidate relationships include dependency, constraint, inheritance, evidence, scope, and conditional relevance. Do not flatten distinct relationships into generic links, and do not assume every relationship represents process flow.

Mermaid diagrams are one interface for exposing this structure. They can make topology, boundaries, cycles, and dependencies inspectable by both human and AI consumers. They are not merely illustrations, and they are not proof that the represented structure will be interpreted correctly.

Where the repository adopts the skills-development diagram policy, use its requirements for notation selection, edge semantics, explicit boundaries, source fidelity, and independent semantic validation. In particular, distinguish process or transition relations from observational or other relational connections. Do not encode a traversal order unless that order is genuinely part of the established process. A diagram's syntax and rendering are not substitutes for checking its meaning against an independently established intended structure.

The collection's actual topology and its diagrammatic representation are distinct: the former is the structure being exposed; the latter is an interface through which that structure is made legible.

## Grounding and adequacy

Keep three epistemic positions distinct:

1. **Recognitional confidence:** prior knowledge makes the task appear understood.
2. **Collection-grounded understanding:** relevant collection material has been reached and interpreted.
3. **Task-grounded adequacy:** the resulting understanding sufficiently addresses the task's actual requirements.

These are not interchangeable. Reaching a relevant resource establishes contact, not comprehension. Consulting the right reference does not by itself show that the agent noticed or correctly interpreted every task-relevant constraint. A correct answer does not, by itself, establish that collection material was used.

When examining traversal, separate:

- **Traversal:** what resources were actually reached and consulted, and in what order?
- **Stopping:** when was adequacy first declared, and what reason did the agent give?
- **Interpretation:** does the resulting account or action correctly reflect the material and satisfy the task's requirements?

Traversal evidence establishes provenance and contact. It does not independently establish interpretive adequacy. Output-to-resource evaluation is needed to assess whether the agent's interpretation reflects the material.

Assess adequacy in relation to task requirements, provenance where collection-grounded use matters, and interpretive sufficiency. This is a conceptual decomposition, not a numerical formula. Do not presume that every unvisited resource was required. Conversely, do not treat a resource as unnecessary merely because prior knowledge makes its contents seem familiar.

The stopping boundary is task-relative: necessary requirements have been sufficiently grounded, and no outstanding requirement provides an identifiable reason for further retrieval. Premature stopping and over-traversal are distinct failures; raw document count is not an adequate measure of either.

## Development stance

The collection is intended to bias toward deterministic-enough outcomes for bounded operational purposes, not to make internal reasoning or traversal deterministic. The hypothesis is that interpretable topology, calibrated information, and visible constraints can make relevant distinctions and dependencies more discoverable and can reduce unsupported completion. This remains a hypothesis to examine across tasks, models, prompts, and collection structures.

The design must remain sensitive to the model's prior representations, the task in scope, and their interaction with the supplied environment. These are not fully observable in advance. Avoid assuming that a prescribed path will reliably improve reasoning; it may instead encourage procedural compliance or conceal whether the agent independently recognised the relevant relationship. That risk is a design concern to test, not an established universal effect.

When evaluating the collection, preserve the distinction between:

- resources made available and resources actually consulted;
- resource contact and interpretation;
- prior knowledge and collection-grounded information;
- collection-grounded understanding and task-grounded adequacy;
- the agent's stated reason for stopping and the auditor's independent assessment;
- observed behaviour, reported behaviour, interpretation, and hypothesis.

The design orientation should shape what the environment makes visible. It should not pre-empt what the agent must notice, which route it must take, or what it must conclude, except where an independently justified operational constraint requires that result.

## Relationship to the development record

This orientation consolidates the provisional analysis in [`audits/skills-as-interpretive-environments.md`](audits/skills-as-interpretive-environments.md), including its three epistemic states, context-acquisition adequacy and sufficiency discussion, and traversal observations. That audit remains the detailed evidential and developmental record; this document states the resulting orientation in a form suitable for collection-level ingress.

The underlying observations remain bounded. In particular, the reported Incus traversal remains self-reported and prompt-confounded. The proposed sufficiency-deficit mechanism, effects of structural representations on agent navigation, and any general improvement in interpretive adequacy remain to be tested.

No change to the normative policy, instrument contracts, or operational topology follows from this orientation alone.
