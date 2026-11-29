# External Application — Stage 1 Continuation Record

## Purpose and status

This record preserves the bounded baseline and current execution position for the first external-application target. It is a continuation artifact, not an application report.

**Current state:** target baseline inventory is complete for the pinned subtree. No OE instrument has been applied to the target. No OE topology has been constructed for it. No binding has been attempted. External application has not commenced.

The external-application gate is cleared, not obligatory. Clearing the gate is permission to enter another terrain; it is not evidence that an application has begun.

## Stage 1 design

Stage 1 tests whether established OE operations can produce meaningful observations of targets with different structures and artifact types. The question is the **applicability of operations**, not transfer of a presumed self-contained “language.” Preserve the target's own structure and vocabulary; do not translate it into OE terms by default.

Two sequencing options were considered:

| Sequence | First target(s) | Experimental question | Later target(s) | Later question |
|---|---|---|---|---|
| A | `heredoc-policy` + `diagram-policy`, jointly | Can OE operations produce meaningful observations of policy-type artifacts? | An operational collection, such as `android-mainline-port` or `incus-skills` | Do the operations extend to operational structures? |
| B | An operational collection, such as `android-mainline-port` or `incus-skills` | Can OE operations observe a different operational structure? | `heredoc-policy` + `diagram-policy`, jointly | Do the operations extend to policy-type artifacts? |

Sequence B was selected. The first target is the English operational subtree of `android-mainline-port`. The later policy-artifact pair is not part of this first baseline or application.

The names `heredoc-policy` and `diagram-policy` identify policy-type artifacts; they do not currently constitute a skills tree. A larger collection may emerge if more policy-related skills are gathered. The earlier `heredoc` name should not be used to imply that it is an operational heredoc-processing instrument.

### Interpretation constraints

- Stage 1 is a skills-tree/operational-package application, not yet a different codebase terrain.
- A successful result on one target does not establish universal applicability.
- Preserve distinctions among established OE operations, target-observed structure, possible transferable regularities, and later abstractions. Do not treat “pattern language” as a premise or object being transferred.
- Record applicability, inapplicability, indeterminacy, and omissions separately. In particular:
  - **Inapplicable:** a structural precondition is absent.
  - **Indeterminate:** the precondition is present but evidence is insufficient.
  - **Not attempted:** the operation was omitted; record why. This is an observation gap, not justified inapplicability.
- State the absent precondition when classifying an operation as inapplicable. The absence may itself reveal a minimum structural precondition.
- Keep observations, interpretations, hypotheses, and proposals distinct.

## Target selection and revision boundary

**Repository:** `incus-skills/android-mainline-port`

**Branch:** `translation/english-reconstruction`

**Branch head:** `592b3e7412e175835c67ed6d2c13bddaaa9f2313`

**Selected subtree:** `translation/en/`

**Subtree tree SHA:** `ec1ab0b8db21735d4905825872ac32dea2f5be11`

**Target boundary:** only the recursive contents of `translation/en/` at the pinned branch head. Do not silently widen the target to the whole branch or repository.

The branch's `main` is the upstream Mandarin-language skill tree and is not the selected target. The English subtree is a separately built/reviewed operational edition. The root Chinese operational edition remains the upstream source during reconstruction; reconstruction decisions in the English subtree must not be attributed to upstream without evidence.

Excluded from this target boundary:
- `reconstruction/zh/`;
- `translation/` coordination material, glossary, inventory, task history, and reviews;
- root `SKILL.md` and root `references/` (Chinese operational edition);
- `README.en.md` (English orientation/installation guide, not part of the operational subtree);
- all other repository content outside `translation/en/`.

Target link: https://github.com/incus-skills/android-mainline-port/tree/translation/english-reconstruction/translation/en

## Baseline inventory

The recursive inventory of the pinned `translation/en/` subtree was complete (`truncated: false`): **22 files**.

| Artifact group | Files | Contents |
|---|---:|---|
| Operational entrypoint | 1 | `SKILL.md` |
| Framework references | 6 | `process.md`, `discipline.md`, `decisions.md`, `build-environment.md`, `ubuntu.md`, `verification.md` |
| Experience-library infrastructure | 2 | `experience/README.md`, `experience/patterns.md` |
| Domain experience documents | 13 | Audio; bootloader/boot; build/release; display; GPU; kernel/resources; power/time; sensors/camera/media; testing/process; touch/input; Ubuntu userspace; USB/storage; wireless |
| **Total** | **22** | |

The target's declared organisation is an entrypoint delegating to a framework and an experience library:

```text
SKILL.md
├── Outer framework (6 references)
└── Experience library (15 documents)
    ├── README / index
    ├── Problem-pattern taxonomy
    └── 13 domain experience documents
```

This is a representation of the target's declared organisation, **not** an OE-reconstructed topology. Explicit navigation and references have been partially reconstructed from the documents; relationships beyond those explicitly declared have not yet been assessed.

## Six operational characteristics observed in the baseline

These are observations about the target documents, not findings about OE applicability.

1. **Multiple entry conditions.** The entrypoint supports new-project work, existing-project takeover, technical decisions, troubleshooting, and assessment-only work.
2. **Staged process with explicit parallelism.** The process is organised into nine stages (0–8); some work can proceed in parallel, while real-device peripheral tests are performed one at a time.
3. **Cross-cutting constraints.** Working discipline and verification span stages and domains rather than functioning as isolated stages.
4. **Accumulating evidence library.** Experience is retained locally, confirmed and unresolved root causes are distinguished, and an upstream contribution path is described.
5. **Layered completion claims.** Lower-layer signals (for example, a driver loading, service running, or device node existing) are not treated as proof of user-level usability.
6. **Target-specific technical context.** The material is centred on Qualcomm tablet porting and Ubuntu 26.04/GNOME, while some statements are broader; the documents also require distribution adaptation.

## Structural questions held open

1. Can OE topology represent relationships among the entrypoint, framework, and experience library without duplicating the target's own navigation?
2. Can it represent cross-cutting constraints that span stages and domains?
3. Can it preserve the distinction between a relatively stable framework and an accumulating experience library?
4. Can it represent parallel paths without forcing them into a linear sequence?
5. Can it preserve the target's own vocabulary and distinctions rather than translating them into OE terms?

These questions remain open. They are not findings and must not be answered from the baseline inventory alone.

## Application status

| Item | Status | Boundary / note |
|---|---|---|
| Target identity and revision | Established | Branch and subtree tree SHA pinned above |
| File inventory | Complete | 22 files; recursive listing not truncated |
| Target's declared organisation | Observed | Not an OE topology |
| Target navigation and references | Partially reconstructed | Only explicitly declared relations so far |
| Relationships beyond declared navigation | Not assessed | Open observation |
| `bind-terrain` | Absent and deferred | No specification exists in the current operational tree; its possible future role is to formalise a recurrent re-binding operation. Its absence does not block use of existing instruments. |
| `tension` | Not attempted | Deferred; no assumption about its specification or preconditions |
| OE topology construction | Not attempted | No topology has been constructed |
| Binding | Not attempted | No binding has been performed |
| External application | Not commenced | Baseline preparation is not application |

## Next bounded step

The next operation is a bounded `constrain` observation against the pinned 22-file target:

1. Read the authoritative `skills/constrain/SKILL.md` and preserve its own procedure and vocabulary.
2. Check its stated use conditions against the target baseline. The skill has no separate preconditions section; its stated scope is identifying the constraint graph for a current task region and producing a directional signal for `traverse`.
3. Enumerate only constraints grounded in the target documents. Preserve the distinction between explicit gates/dependencies and interpretive correspondences.
4. For each candidate constraint, record its source, state, type, and whether an entropy estimate is actually supported. Do not invent a scale or force `entropy` or `gradient` to mean something they do not naturally mean in this target context.
5. Assess whether the resulting constraint view is redundant with the target's own navigation or complementary to it by surfacing cross-cutting constraints or dependencies not made explicit there.
6. Record applicability, inapplicability (naming the absent structural precondition), or indeterminacy (naming the evidence gap). Keep any unsupported required output indeterminate. Do not construct an OE topology or proceed to `traverse` or `diagram` in this bounded observation.

The target baseline is complete; external application has not yet commenced. The `constrain` observation is the first external-application operation. `bind-terrain` is absent from the current operational tree and deferred; it is not a precondition for this observation. Its possible future role is to formalise a recurrent re-binding operation if repeated observations warrant it. No such recurrence has yet been established.

The current `oe-skills` operational baseline contains 26 core instruments. `bind-terrain` and `tension` are absent from that tree and remain deferred; do not infer either specification from references to its name. Their absence is not evidence that the target is inapplicable to existing instruments.

## `bind-terrain` status

`bind-terrain` has no current operational specification and has not been exercised as an instrument. Treat it as a possible future meta-instrument for formalising re-binding only if a recurrent operation is observed across targets. The first external-application observation is not a test of an already-defined `bind-terrain` instrument, and no instrument should be constructed from this single target result.

## What this record does not establish

- No OE instrument has been applied to the target.
- `bind-terrain` is absent and deferred; no binding operation has been performed.
- No `tension` operation has been attempted.
- No OE topology has been constructed for the target.
- No relationship beyond the target's declared organisation has been established.
- No external application has commenced.
- No terrain-agnostic applicability or general transfer has been demonstrated.

## Continuation entry

Resume by reading this record and confirming the pinned target boundary. Read `skills/constrain/SKILL.md` on its own terms, then assess its stated scope and required outputs against the 22-file baseline. Keep entropy ranking and gradient intersection indeterminate unless the target evidence supports them. Explicitly assess redundancy versus complementarity with the target's own navigation. `bind-terrain` is absent and deferred, not a blocker. Do not construct an OE topology or proceed to another instrument.
