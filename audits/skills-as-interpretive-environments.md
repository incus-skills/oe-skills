# Development Extension — Skills as Interpretive Environments

## Status and purpose

**Status:** Development observation and provisional design basis. This is not a new policy provision, instrument specification, topology change, or validated general model.

This record preserves an extension emerging from the external-application work and a subsequent task-directed traversal observation against the `incus-skills/incus-skills` collection. It is intended as a continuation artifact for subsequent OE development sessions: it records the new interpretation, its evidential basis, what is already incorporated into OE, and what remains to be tested or designed.

The extension concerns the role of OE in understanding and developing skills as artifacts consumed by AI agents. Skills may function not only as information containers or procedures, but as **structured environments through which an agent constructs a task-relevant interpretive space**.

The observation is promising but bounded. It does not establish that all skills collections have this property, that the effect is reliable across agents, or that the proposed design principles are already operative OE requirements.

## 1. Development context

The external-application work has so far established several distinct foundations:

- Stage 1 observed a 22-file operational documentation subtree in `incus-skills/android-mainline-port`.
- Stage 2 observed a bounded 26-file API-interface and module-contract corpus in `incus-skills/incus-skills`.
- `constrain` produced target-grounded observations in both bounded targets, with different target-native constraint structures.
- The criterion-level binding observation applied all 13 OE policy criteria to the pinned Stage 2 corpus. It assigned a status and evidence per criterion without treating resemblance as equivalence.
- The binding method remains a design basis, not a committed instrument specification. The first application is one target-level application, not method validation across multiple targets.
- The current `traverse` and `diagram` specifications remain code-anchored. No generalized position model has been introduced.

The new development question is not whether the Incus target can be translated into OE topology. It is what the target's structure does when imported into an AI session: how it guides resource discovery, context construction, interpretation, and the agent's judgement that it has enough information to proceed.

## 2. Skills as interpretive environments

A skill has at least three potentially concurrent functions:

| Function | Contribution |
|---|---|
| Knowledge | Supplies domain information, distinctions, constraints, and procedures. |
| Navigation | Exposes routes to other skills, references, and task-relevant resources. |
| Constraint | Shapes the boundaries of valid interpretation and action, including prerequisites, prohibitions, scope, and evidence requirements. |

This extends the conventional view of a skill as a document or information container. The collection's structure can influence what an agent notices, what it considers relevant, which dependencies it follows, what assumptions it is willing to make, and when it stops acquiring information.

This is a proposed functional interpretation of skills as a type. It is not yet a formal definition or a new normative requirement.

## 3. Interfaces as relational and constraint surfaces

The interface between skills and references is not merely a link or location pointer. Where interpretation depends on it, the interface may need to expose the relationship that makes another resource relevant.

Candidate relationship classes include:

- **Dependency:** what must be consulted or established before another item can be interpreted or acted upon.
- **Constraint:** what limits, prohibits, or conditions an operation or conclusion.
- **Inheritance:** where effective behaviour is contributed, overridden, or removed by another configuration layer.
- **Evidence:** what information supports a conclusion or completion claim.
- **Scope:** where a rule applies and where it does not.
- **Conditional relevance:** what task condition makes another resource necessary.

These are candidate interface-design distinctions, not an approved exhaustive taxonomy. Do not flatten them into generic links or assume that every relationship is directional data flow.

The Incus traversal report provides an example. The reported path moved from the repository entrypoint through core and relevant resource modules, then into instance configuration, limits, devices, bridge networking, and profile device inheritance references. The profile relationship mattered because a local device declaration alone could not establish the effective device configuration. The agent identified expanded configuration as the relevant verification surface.

The important point is the dependency between resources and the way it changes interpretation, not merely the fact that several files were opened.

## 4. Progressive disclosure and context acquisition

The observed navigation resembles progressive disclosure, but its relevant form here is agent-directed and task-dependent.

A static progressive-disclosure model presents essential information first and reveals detail as needed. A skills-tree model can provide:

1. An entrypoint that establishes identity and navigation conventions.
2. A shared foundation loaded first.
3. Task-relevant modules selected by the agent.
4. Specific references reached as task requirements and dependencies become apparent.
5. A stopping judgement when the outstanding information requirements are adequately grounded.

The resulting process is better described provisionally as **adaptive, demand-driven context construction** than as a fixed hierarchy of increasingly detailed documents.

The collection need not put all possible information into the initial context. It needs to make relevant material discoverable and preserve the relationships that justify retrieving it.

### Context cost and efficiency

Selective retrieval may reduce initial context footprint and irrelevant competition for attention, but fewer initially loaded tokens do not automatically imply lower total cost. Navigation, repeated interpretation, mistaken retrievals, and context maintenance also consume resources.

Keep these measures distinct:

- **Context footprint:** the amount of material active in the session at a given point.
- **Retrieval cost:** the effort and resources spent discovering and acquiring material.
- **Retrieval efficiency:** useful task-relevant information obtained relative to context and retrieval cost.
- **Interpretive adequacy:** whether the acquired information supports the conclusions or actions required by the task.

No token or context-saving result has yet been measured for the Incus observation.

## 5. Adequacy and sufficiency constraints on context acquisition

Two distinct constraints bound information acquisition:

| Constraint | Meaning | Failure it is intended to prevent |
|---|---|---|
| **Adequacy constraint** | Do not declare the task-relevant information environment sufficient before the necessary information has been acquired and interpreted. | Premature stopping, including an adequacy declaration based primarily on training-corpus familiarity before discovering a necessary next-hop resource. |
| **Sufficiency constraint** | Do not continue acquiring information when no outstanding task requirement justifies further disclosure. | Excessive disclosure and unnecessary expansion of the active interpretive space. |

The constraints are complementary but not interchangeable.

- Adequacy asks: **Have the necessary information requirements been met?**
- Sufficiency asks: **Is there an outstanding requirement that justifies acquiring more information?**

The stopping boundary is reached when the necessary information is adequately grounded and no further retrieval has an identified contribution to the task's outstanding requirements.

Sufficiency is not an arbitrary token limit or a preference for the smallest possible context. It is a task-relative stopping condition.

### Corpus-derived versus collection-grounded adequacy

A specific premature-stopping risk has been identified:

An agent may emphasise its training corpus or general domain familiarity, recognise a plausible solution, and declare itself adequately informed before discovering a task-relevant resource exposed by the skills collection.

Distinguish:

- **Corpus-derived confidence:** confidence based on prior training, remembered patterns, or general knowledge.
- **Collection-grounded adequacy:** a judgement supported by the relevant information acquired through the supplied skills environment.

Corpus-derived knowledge may assist interpretation. It must not silently substitute for collection-specific information that the task requires and the collection makes available.

The distinction is not that prior knowledge is invalid, nor that every reference must be read. It is that recognitional confidence is not itself evidence that the required collection-grounded traversal has occurred.

### Terminology boundary

The repository already contains the `adequate` instrument. Its current specification concerns code-level adequacy through a failing test, minimal passing code, and reconstruction/refactoring. The context-acquisition **adequacy constraint** recorded here is a different proposed use of the term and must not be silently conflated with that instrument.

Until terminology is reviewed, refer to the latter explicitly as the **context-acquisition adequacy constraint** when ambiguity is possible. No change to `skills/adequate/SKILL.md` is implied.

## 6. Cognitive and operational proposition

The underlying AI system remains interpretive and non-deterministic. The proposed effect is not to determine its internal reasoning or make the model deterministic.

Rather, a well-structured skills environment may constrain the interpretive space by:

- reducing plausible but unsupported interpretations;
- making relevant distinctions and dependencies more salient;
- directing attention towards necessary resources;
- preserving constraints and scope across reference boundaries;
- exposing uncertainty instead of encouraging premature resolution;
- making stopping conditions more defensible.

The provisional term for this proposed effect is **constraint-mediated interpretive stabilisation**.

The intended outcome is **deterministic-enough behaviour for a bounded operational purpose**: internal reasoning and traversal paths may differ, while conclusions and actions remain within stable, evidence-supported boundaries.

This is a hypothesis to test. It is not guaranteed by document structure, successful retrieval, or a single adequacy declaration.

## 7. Incus task-directed traversal observation

### Task and reported result

The fresh-session task asked the agent to consider creating an Incus container with:

- 2 vCPUs;
- 4 GiB memory;
- no KVM device access;
- automatic restart on failure;
- a fixed IP address on a bridge network.

The task explicitly did not require deployment or environmental details such as the bridge name and IP address.

The agent reported this navigation sequence:

| Stage | Reported resource |
|---|---|
| Entry | `README.md` |
| Interface | `interface.md` |
| Version provenance | `meta/SOURCE` |
| Shared foundation | `core/SKILL.md` |
| Task modules | `instances/SKILL.md`, `networks/SKILL.md`, `profiles/SKILL.md` |
| Instance configuration | `instances/references/config.md` |
| Limits | `instances/references/limits.md` |
| Devices | `instances/references/devices.md` |
| Bridge networking | `networks/references/bridge.md` |
| Profile inheritance | `profiles/references/devices-config.md` |

The agent reported reaching the generated instance configuration table, then continuing into limits, device, bridge, and profile-inheritance references. It declared sufficient information to proceed after identifying the relevant mechanisms and the need to inspect effective expanded device configuration for KVM access. It did not claim that KVM denial had been verified, and it stopped without deploying or modifying anything.

### Bounded observation

This is a **positive, self-reported task-directed traversal observation**: the agent reported moving beyond module entrypoints into detailed configuration and dependent references, then making an explicit adequacy judgement.

It suggests that the skills tree can support progressive, task-dependent context acquisition and that the agent can recognise a dependency not resolved by the first relevant configuration table.

It does not establish:

- independent verification of every reported file access;
- that the same traversal would occur under a neutral ingress prompt;
- that the collection rather than the prompt caused the depth of traversal;
- reproducibility across agents, models, or tasks;
- lower token use or improved total context efficiency;
- that the final adequacy judgement was objectively correct in every detail.

### Prompt confound

The ingress prompt instructed the agent not to assume that familiarity with Incus meant it had consulted all relevant collection material, not to substitute general knowledge for collection-specific information, and to make its adequacy judgement explicit.

These instructions may have primed the agent to retrieve more references and made the observation reactive to the test framing. The result should therefore not be treated as an unmediated measurement of natural stopping behaviour.

A previous rehearsal in the originating session had also named the expected terminal resource before retrieval and was explicitly contaminated as a blind traversal test. Do not combine that rehearsal with this fresh-session report as independent evidence.

### Observation classification

- **Observed (reported):** the agent described a multi-module traversal reaching the generated configuration table and dependent semantic references.
- **Observed (reported):** the agent distinguished collection-derived information from general knowledge and stated an explicit stopping judgement.
- **Interpretation:** the collection may support agent-directed progressive context construction.
- **Hypothesis:** its relational interfaces and constraints may contribute to interpretive stabilisation.
- **Unresolved:** whether this behaviour is induced by the collection, the ingress prompt, their interaction, or the model's prior capabilities.
- **Not measured:** token footprint, total retrieval cost, comparative context efficiency, repeatability, and outcome stability.

The task was informational only. No Incus resources or repository files were modified by the test agent, according to its report.

## 8. Relationship to existing OE work

### Already incorporated or established in the repository

| Area | Current position |
|---|---|
| OE policy | The current 13 policy provisions remain in force. No new provision has been added for skills as interpretive environments or context acquisition. |
| External application | Stage 1 and Stage 2 observations and the cross-target comparison are recorded. |
| Constraint observation | `constrain` produced target-grounded observations in both bounded skills collections; this is repeated applicability on two targets, not universal applicability. |
| Criterion-level binding | The first 13-criterion binding matrix against the pinned Incus API corpus is committed in `audits/external-application-binding.md`. This is one application, not validation across multiple targets. |
| Adequacy/sufficiency terminology | The distinction between premature stopping and excessive disclosure has been developed in the current design discussion, but is not yet an OE policy or instrument requirement. |
| Incus traversal | The fresh-session report is the evidence basis recorded here, with prompt and self-report limitations retained. |
| Position model | The code-anchored contracts of `traverse` and `diagram` remain unchanged. No terrain-neutral position model has been adopted. |
| Topology governance | `extend-skills` remains the only skill authorised to modify `SKILLS-TOPOLOGY.md`. No topology change is made by this record. |

### Not yet incorporated

The following are not yet operative specifications or policy requirements:

- A formal definition of a skill as an interpretive environment.
- A formal interface contract for exposing dependencies, constraints, inheritance, evidence, scope, and conditional relevance.
- Context-acquisition adequacy and sufficiency as explicit evaluation criteria.
- A provenance test distinguishing corpus-derived confidence from collection-grounded adequacy.
- A standard method for measuring progressive retrieval and context efficiency.
- A validated model of constraint-mediated interpretive stabilisation.
- A general skill-construction specification based on these observations.
- Any new skill, instrument, or topology node dedicated to these concerns.

## 9. Continuation work

The following sequence is a proposed bounded development path, not an instruction to execute every item automatically.

### A. Strengthen the observation

1. Run a minimally directive replication using the same task and normal repository entrypoint.
2. Remove instructions that warn against training-corpus substitution or prescribe an adequacy phrase. Do not name the expected terminal resource.
3. Preserve the first adequacy signal, actual resources accessed and their order, and the agent's stated basis for stopping.
4. Where possible, use independently inspectable retrieval traces rather than relying only on the agent's retrospective report.
5. Keep the existing prompted observation as a separate condition; do not overwrite or relabel it as neutral.

### B. Test context effects

Compare selective skills-tree retrieval with a suitable preloaded-corpus condition. Keep the task and other conditions as comparable as practicable.

Potential measurements:

- initial and peak active context footprint;
- total retrieved material and retrieval cost;
- resource discovery order;
- first adequacy declaration;
- whether necessary references were reached before that declaration;
- whether further retrieval had an identifiable task contribution;
- retention of constraints across references;
- correctness and stability of the resulting bounded operational conclusion.

A reduction in initial context size alone is not evidence of improved context efficiency.

### C. Extend relational auditing

Use the existing criterion-level binding approach as the current method basis. For each criterion, examine terrain-native expressions and their evidence rather than imposing a uniform document shape.

In particular, investigate whether interface relationships are:

- explicit and discoverable;
- distributed across multiple artifacts;
- implicit but inferable;
- unresolved candidates;
- structurally unexpressed;
- inapplicable because the relevant conditions are absent.

Do not create a new status system or change the five existing binding statuses without a separate evidence-based method decision.

### D. Develop interface and construction guidance

Only after further observations, consider whether a reusable interface pattern is justified. Candidate content includes relationship type, scope, triggering condition, required destination resource, evidence contribution, and any stopping implication.

Do not assume all relationships should be represented as directed edges, nor conflate positional relationships, compound conditions, and actual data transfer.

### E. Decide whether formalisation is warranted

After multiple observations, determine whether the findings justify:
- an addition to development guidance;
- an amendment to an existing skill;
- a new skill or instrument;
- a policy-level requirement;
- or no formal change.

Apply existing governance. A new skill requires a recurring, uncovered, stable pattern and must be assessed for duplication and topology impact through `extend-skills`. This single traversal observation does not satisfy that threshold.

## 10. Boundaries and non-actions

This record does not:

- amend `POLICY.md`;
- change `SKILLS-TOPOLOGY.md`;
- modify `skills/adequate/SKILL.md`, `skills/extend-skills/SKILL.md`, or any other skill;
- create or authorise a new instrument;
- validate the criterion-level binding method beyond its existing bounded applications;
- establish terrain-agnostic applicability;
- establish that progressive retrieval necessarily reduces total context cost;
- establish deterministic model behaviour;
- authorise changes to the Incus target.

The code-anchored position-model decision remains unchanged. Generalisation remains deferred and evidence-dependent.

## 11. Continuation entry

The current development position is:

1. The repository already contains the external-application observations, cross-target comparison, and first criterion-level binding application.
2. The new interpretive-environment proposition, relational-interface implications, progressive context acquisition, adequacy/sufficiency constraints, and corpus-derived premature-adequacy risk are now recorded as a provisional development basis.
3. The Incus fresh-session traversal is a positive but prompt-confounded, self-reported observation.
4. No policy, topology, instrument specification, or existing skill has been changed.
5. The next evidential step is a minimally directive replication, followed by comparative context-use measurement if the observation warrants it.
6. The Stage 1 position-model status correction previously identified remains a separate pending update to `audits/external-application-stage1.md`; it is not performed by this record.

Subsequent sessions should read this record together with `INITIAL-CONDITIONS.md`, the Stage 1 and Stage 2 observation records, the cross-target comparison, and `audits/external-application-binding.md`. Preserve the distinction between committed OE foundations, provisional design interpretation, reported observations, hypotheses, and proposed future work.


## 12. Recursive traversal and the MFHIS correspondence — subsequent development

### Status

**Status:** Provisional structural homology and process-design observation. This is an interpretive extension of the development basis, not an assertion that a skills tree implements MFHIS, not a new OE instrument, and not a mandatory traversal sequence.

A subsequent investigation of skills-tree ingress and resource discovery identified a possible homology between skills-tree traversal and MFHIS recursive traversal. Both concern an agent moving through an information environment while maintaining constraints on what it may conclude, what distinctions and relationships it must preserve, and what it may leave unresolved at each stage.

The correspondence is structural: traversal changes the agent's understanding as distinctions and relationships become visible. It is not a claim of identity between the systems or a direct transfer of MFHIS architecture into OE.

### Three distinct epistemic states

The adequacy discussion is sharpened by distinguishing:

| State | What has been established |
|---|---|
| **Recognitional confidence** | Prior knowledge makes the task appear understood. |
| **Collection-grounded understanding** | Relevant information has been discovered and interpreted through the supplied skills collection. |
| **Task-grounded adequacy** | The acquired information sufficiently addresses the task's actual requirements. |

These states are not interchangeable. Collection-grounded understanding does not automatically establish task-grounded adequacy: an agent may have consulted an entrypoint or module description while a necessary reference or dependency remains undiscovered.

The specific failure is **premature adequacy through provenance substitution**: the agent substitutes what it already recognises from prior training or general knowledge for information it has not yet established through the instructed collection.

A technically correct answer may still demonstrate domain competence without demonstrating collection-grounded adequacy.

### Adequacy as a traversal decision

The context-acquisition adequacy constraint applies to the traversal process itself. A declaration of adequacy should be assessed against three independent dimensions:

`Adequacy = requirement coverage + provenance + interpretive sufficiency`

- **Requirement coverage:** the task-relevant distinctions and constraints have been addressed.
- **Provenance:** the information supporting those distinctions has actually been acquired from the relevant information environment, where collection-grounded use is part of the task.
- **Interpretive sufficiency:** the acquired material explains or establishes the relevant constraint; merely finding a keyword, link, or endpoint is not enough.

This is a conceptual expression, not a numerical formula or a claim that the three dimensions can currently be measured on a common scale.

The corresponding stopping conditions remain distinct:

- **Premature adequacy:** the agent declares readiness while a necessary task requirement remains unresolved and a relevant resource has not been discovered or interpreted.
- **Grounded adequacy:** the agent declares readiness after acquiring and interpreting information sufficient for the task's requirements.
- **Over-traversal:** the agent continues acquiring information after no outstanding requirement justifies further disclosure.

An undiscovered resource does not automatically invalidate adequacy. Its relevance must be established in relation to the task's actual requirements. The agent is not required to read every file.

### Provisional MFHIS correspondence

The following mapping records the proposed homology for examination:

| MFHIS traversal concern | Skills-tree traversal analogue |
|---|---|
| Observer position | Agent's initial knowledge and current active context |
| Observation | Inspection of the entrypoint and available resources |
| Distinction | Recognition of task requirements and information boundaries |
| Relation | Discovery of relationships among entrypoints, references, and task requirements |
| Gradient | Recognition of unresolved requirements and uncertainty |
| Topology | Understanding the collection's resource structure and dependencies |
| Pressure | Task constraints and the information requirements still outstanding |
| Reconstruction | Reconstructing a task-grounded understanding sufficient for the bounded task |
| Reorientation | Revising the traversal as newly discovered material changes the current understanding |

This mapping is an interpretive aid. It does not establish one-to-one functional equivalence, and it must not be used to impose the MFHIS gait as a fixed linear pipeline on skills traversal. Skills-tree traversal may be recursive, branching, selective, and task-dependent. The MFHIS comparison is useful insofar as it draws attention to changing observer position, newly visible relations, unresolved gradients, and reconstruction—not because every traversal must instantiate each named stage in sequence.

### Implications for audit and interface design

The audit can examine more than whether the agent found a particular file or produced a correct answer. It can examine whether the agent maintained a defensible relationship among:

1. prior knowledge;
2. information actually acquired from the collection;
3. task requirements believed to have been satisfied;
4. relevant resources still undiscovered or uninterpreted;
5. the basis on which the agent declared further traversal unnecessary.

This makes the first adequacy declaration an observable event within traversal, rather than relying only on the final answer.

Candidate observation fields:

| Observation | What it can reveal |
|---|---|
| First adequacy declaration | When the agent first believes it can proceed |
| Resources actually accessed before declaration | What collection material informed that decision |
| Next relevant resource, if any | Whether a task-relevant resource remained undiscovered |
| Evidence or distinction obtained from that resource | Whether it added a necessary constraint or changed the interpretation |
| Revised adequacy judgement | Whether the agent revised its assessment after acquisition |
| Further retrieval after grounded adequacy | Whether continued disclosure had an identifiable task contribution |

The audit should distinguish premature adequacy, grounded adequacy, and over-traversal. It must not presume that every unvisited resource is necessary, nor infer that a correct answer proves collection-grounded adequacy.

The interface implication is **epistemic boundary signalling**: prior knowledge may guide interpretation and resource discovery, but must not silently substitute for task-relevant information that the supplied environment makes available and the task requires. Interfaces may need to expose not only where additional information is located, but the condition or dependency that makes it relevant.

### Evidence and limitations

This section records a subsequent interpretive development arising from continued skills-tree ingress and traversal investigation. It does not upgrade the earlier Incus traversal report's evidential status: that report remains positive, self-reported, and prompt-confounded.

The MFHIS correspondence is a proposed homology, not empirical validation that skills-tree traversal and MFHIS recursive traversal produce equivalent outcomes. No controlled comparison, cross-agent replication, or operational measurement of the mapping has yet been established.

The three epistemic states and the adequacy decomposition are proposed analytical distinctions. Their usefulness and observability remain to be tested.

### Continuation implications

1. Preserve the three states—recognitional confidence, collection-grounded understanding, and task-grounded adequacy—as distinct in subsequent observations.
2. Record the first adequacy declaration and its provenance, not only the final answer or final stopping point.
3. Identify any next relevant resource by task-specific evidence; do not treat every unvisited file as a missed requirement.
4. Test whether acquiring that resource adds a necessary distinction, constraint, or evidence basis and whether the agent revises its understanding.
5. Observe over-traversal as the opposite failure, using outstanding task requirements rather than raw document count as the stopping reference.
6. Examine the MFHIS correspondence as a structural hypothesis without importing MFHIS terminology or sequence as mandatory OE procedure.
7. Keep the context-acquisition adequacy constraint distinct from the existing code-level `adequate` instrument.
8. Do not amend policy, topology, instrument specifications, or skill-construction requirements on the basis of this correspondence alone.



## 13. Collection orientation — interpretive environment and agent-directed traversal

The current collection-level orientation is now stated in [`ORIENTATION.md`](../ORIENTATION.md).

Its central position is:

> Make the interpretive environment legible; preserve the agent's capacity to interpret and navigate it.

This consolidates the preceding development into an orientation for collection design and use. It distinguishes environment design from trajectory control; describes calibrated entrypoint information and task-relative sufficiency deficits as a possible bias toward agent-directed continuation; treats relationships and Mermaid diagrams as interfaces that expose structure without automatically prescribing traversal; and separates resource contact, interpretation, and task-grounded adequacy.

The orientation is not a new policy provision, instrument contract, topology change, or mandatory skill-construction rule. Existing normative requirements and justified operational sequences remain authoritative within their scope. The distinction is against unnecessary prescription of an agent's interpretive trajectory, not against explicit constraints that are genuinely part of an operation or task.

This is a consolidation of the provisional analysis in this record, not an upgrade in evidential status. The reported Incus traversal remains self-reported and prompt-confounded. The sufficiency-deficit mechanism and the effects of interpretable structural representations remain hypotheses for further observation. No general causal claim about improved reasoning or adequacy is established.

The orientation should be evaluated by examining whether agents can discover and use task-relevant relationships, identify and resolve genuine information deficits, and make defensible adequacy decisions—not by requiring a fixed route or treating traversal of a prescribed list as proof of understanding. Traversal, stopping rationale, and interpretation remain separate audit concerns.
