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
| traverse | Inapplicable within this boundary; code-anchored position substrate absent | Indeterminate; endpoint/state positions are plausible, but equivalence to code regions is not established |
| diagram | Inapplicable within this boundary; code-region nodes and code-constraint guards absent | Indeterminate; contract guards are present, but equivalence to code constraints and code-region nodes is not established |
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

However, the Stage 2 endpoint tables are interface declarations, not the Incus server's implementation regions. The included Python scripts implement config parsing and generation, not the API endpoints. The existing traverse and diagram specifications do not explicitly equate endpoint declarations or API state transitions with code regions and code constraints.

Accordingly, Stage 2 leaves traverse and diagram **indeterminate**, not applicable. This neither confirms nor rejects the endpoint-as-position hypothesis. It prevents the stronger claim that the position model is already shown to be source-code-specific across all non-code terrains.

### 3. The observed boundary

The two observations support the following bounded statement:

> constrain produced meaningful, target-grounded constraint observations in both a documentation-only subtree and an API-interface/module-contract corpus. The code-anchored position requirements of traverse and diagram were absent in the first target. The second target supplies a plausible endpoint/state position substrate, but its equivalence to code regions and code constraints remains indeterminate under the current instrument specifications.

This is narrower than "the relational framework is terrain-agnostic" and more precise than "all non-source-code targets are outside the position model."

## Unresolved questions

1. Can API endpoint declarations and operation/session states be treated as positions without changing traverse's code-observation and code-production contract?
2. Can endpoint contract fields (Async, Transport, capability and scope) serve as diagram guards while preserving the requirement that every node maps to a code region and every guard to a code constraint?
3. Would resolving either question require an instrument specification change, a different target boundary including an executable API specification or server implementation, or neither?

These questions are not answered by the current two observations. Any further test must pin its own target and preserve the existing records.

## What is not established

- No terrain-agnostic applicability claim.
- No general claim that API endpoints are code regions.
- No general claim that API contracts are code constraints.
- No traverse or diagram operation was performed on Stage 2.
- No OE topology was produced for either target.
- No binding was performed.
- Neither target repository was modified.

## Continuation

The two independent target observations and their comparison are recorded. The next step, if pursued, is to choose whether to investigate the API endpoint/state position hypothesis with a separately pinned executable API specification or implementation target, or to leave the current result as an unresolved boundary. No further target or operation is implied by this comparison.
