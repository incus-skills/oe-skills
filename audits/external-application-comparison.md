# External Application — Cross-Target Comparison

## Status and scope

This comparison uses two independently pinned and assessed target records:
- Stage 1: audits/external-application-stage1.md
- Stage 2: audits/external-application-stage2.md

The comparison is performed only after the Stage 2 observation was closed. It does not revise either target-level record.

## Independent target results

| Dimension | Stage 1 — android-mainline-port documentation subtree | Stage 2 — incus-skills API-interface corpus |
|---|---|---|
| Pinned boundary | translation/en/, 22 files, commit 592b3e7412e175835c67ed6d2c13bddaaa9f2313 | 26 selected files, commit e9384162632acad6a6472ee06000b12d17de98a9 |
| Target structure | Entrypoint, six framework references, experience-library index/taxonomy and 13 domain documents | Shared core, seven resource modules, endpoint contracts, interface pointer, config-generation context |
| Position candidates | Stages, domains, document navigation | 109 endpoint invocation rows, async operation lifecycle, WebSocket session transitions |
| Guard/constraint material | Cross-cutting operational gates distributed across process, discipline and verification documents | Interface, Async, Transport, extension, project/resource scope, module-dependency and generation constraints |
| constrain | Applicable; five gates; graph complementary to target navigation | Applicable; eight gates; endpoint contract and operational constraints consolidated |
| traverse | Inapplicable within this boundary; code-anchored position substrate absent | API endpoint/state substitution inapplicable under current code-observation/code-production contract; not attempted |
| diagram | Inapplicable within this boundary; code-region nodes and code-constraint guards absent | API endpoint/state substitution inapplicable under current code-region/code-constraint contract; not attempted |
| Dynamic entropy / gradient | Indeterminate | Indeterminate |
| OE topology / binding | Not produced | Not produced |

The target-level results remain distinct. Stage 1 is not reinterpreted through Stage 2, and Stage 2 is not classified by prediction from Stage 1.

## Comparison findings

### 1. constrain applicability is observed in both bounded targets

The constrain operation was applicable to both targets, but the constraint material differed:
- Stage 1 exposed cross-cutting operational gates distributed across a documentation-only process package.
- Stage 2 exposed interface and invocation contracts, operation lifecycle rules, capability gates, resource scoping, transport/session constraints, module dependencies, and generation provenance.

This supports repeated applicability of constrain across these two observed target boundaries. It does not establish terrain-agnostic applicability.

### 2. The position-model boundary is more nuanced than the first result alone suggested

Stage 1 had document navigation but no candidate code regions or code constraints. Both traverse and diagram were therefore assessed as inapplicable within that pinned subtree.

Stage 2 adds a different candidate substrate: API endpoint intents/invocations and explicit operation/session transitions, with Async, Transport, extension and scope fields that could function as guards. This substrate was absent from Stage 1.

The current instrument specifications resolve whether that candidate qualifies. traverse describes position traversal as producing code and step 2a explicitly directs the operator to inspect code. diagram requires every node to correspond to a code region and every guard to a code constraint; its phantom-node pitfall reinforces that referent. Neither specification defines a terrain-neutral bounded-state unit that can replace code regions. The endpoint tables are interface declarations, not the Incus server's implementation regions. The included Python scripts are code regions, but implement config parsing/generation rather than the API endpoints.

Accordingly, treating API endpoint declarations and operation/session states as substitutes for code positions/guards is **inapplicable under the current specifications**. Neither traverse nor diagram was attempted. A separate task focused on the included Python scripts is outside this API-surface comparison. A terrain-neutral position model remains a possible future instrument-design change, not an existing specification interpretation.

### 3. The observed boundary

The two observations support the following bounded statement:

> constrain produced meaningful, target-grounded constraint observations in both a documentation-only subtree and an API-interface/module-contract corpus. The current traverse and diagram specifications are code-anchored: the first target lacked code regions, while the second target's API endpoint declarations and operation states are not server implementation code regions or code constraints. The API-surface position substitution is therefore inapplicable under the current specifications.

This is narrower than "the relational framework is terrain-agnostic." It describes the current instrument contracts and these two bounded targets; it does not establish that a generalized position model could not be designed.

## Development feedback and separate instrument-design question

The incus-skills target is a work in progress. The four Async declaration groups recorded in Stage 2 are therefore treated as open development items for the target author, not defects in a finished artifact. The constraint graph consolidates these alongside the other seven constraint areas and the config partition/generation provenance chain. It has a dual role: an OE observation artifact and a useful development aid. Resolution belongs to the target's own development process; OE has not modified the target.

The current observations also illustrate a distinction between upstream content completeness and functional expression under OE's invariants. A target may be considered complete under its upstream project's criteria while its constraints, positions, convergence evidence, cascade detection or position sensitivity are not yet represented in forms the current OE instruments can read. Structural re-expression may therefore be needed for OE use without implying that the upstream content is defective or that its own completion criteria are invalid. This is a development hypothesis illustrated by these bounded cases, not a universal rule that every upstream skill tree must be rewritten.

A separate instrument-design question remains open: whether OE should deliberately generalize the position model from code regions/code constraints to terrain-specific bounded state units and their constraint structures. That would be an explicit specification change, not an interpretation of the current traverse/diagram text. No such change is made by this comparison.

## What is not established

- No terrain-agnostic applicability claim.
- No general claim that API endpoints are code regions.
- No general claim that API contracts are code constraints.
- No traverse or diagram operation was performed on Stage 2; the API-position substitution was assessed as inapplicable under the current specifications.
- No OE topology was produced for either target.
- No binding was performed.
- Neither target repository was modified.

## Continuation

The two independent target observations and their comparison are recorded. The next step, if pursued, is to choose whether to investigate the API endpoint/state position hypothesis with a separately pinned executable API specification or implementation target, or to leave the current result as an unresolved boundary. No further target or operation is implied by this comparison.
