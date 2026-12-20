The result is closely related to **progressive disclosure**, but there is an important distinction: progressive disclosure is usually discussed as a way of controlling how much information is presented at once; what this traversal demonstrates is a way of controlling how much information enters the AI session's active working context.

The skills collection appears to offer a form of _task-directed progressive disclosure_: the agent begins with a small navigational surface and retrieves increasingly specific material as the task reveals what it needs.

## **1. The relationship**

In a conventional progressive-disclosure model:

1. Present the user with essential information.
2. Keep secondary detail out of the immediate view.
3. Reveal further detail when the user needs it.

In a skills-tree model:

1. Load the repository entrypoint.
2. Load the shared operational foundation.
3. Load task-relevant modules.
4. Follow references into detailed configuration material.
5. Stop when the available evidence is adequate for the task.

The correspondence is strong, but the actor making the disclosure decision is different. Here, the agent navigates and decides which material to retrieve.

## **2. Context usage: what changes?**

The key difference is between loading a corpus and navigating a corpus.

**Load everything**

Entire skills collection

All modules, references, configuration tables and supporting material enter the context.

**Task execution**

The agent must distinguish relevant material from irrelevant material after loading it.

**Progressive disclosure through the skills tree**

**Entry point**

Small initial context: repository identity and navigation conventions.

**Shared core and relevant modules**

Only the operational domains implicated by the task.

**Specific references**

Detailed configuration keys, semantics, inheritance and exceptions.

**Adequacy judgement**

Stop when the task's information requirements are sufficiently grounded.

The second approach potentially reduces:

- Initial context consumption.
- Irrelevant information competing for attention.
- The amount of material that must be reconciled.
- The risk of details from unrelated modules influencing the answer.

It also changes _when_ context is consumed. Detail is introduced when there is a reason to use it, rather than being present from the beginning.

## **3. The more interesting point: disclosure is conditional on adequacy**

I think this is where your observation goes beyond ordinary progressive disclosure.

The agent did not simply follow a fixed sequence of increasingly detailed documents. The task generated distinctions that created further information requirements.

For example:

| Emerging requirement                    | Further disclosure                             |
| --------------------------------------- | ---------------------------------------------- |
| Set CPU and memory limits               | Instance configuration and limits references   |
| Restrict KVM access                     | Device configuration                           |
| Establish that restriction is effective | Profile inheritance and expanded configuration |
| Configure a fixed address               | Bridge and NIC configuration references        |

The need to inspect profile inheritance became apparent when considering whether a device restriction would actually hold in the effective configuration.

That is a conditional disclosure relationship:

\\[ \text{Newly recognised dependency} \rightarrow \text{Additional retrieval} \\]

The next reference is not necessarily known at initial entry. Its relevance emerges during interpretation.

This is closer to **adaptive, demand-driven context construction** than to a static hierarchy of progressively revealed information.

## **4. The context-efficiency trade-off**

There is an important qualification: fewer initially loaded tokens do not automatically mean fewer total tokens.

Selective retrieval introduces its own costs:

- Navigation and reference discovery.
- Repeated interpretation of module boundaries.
- Potentially retrieving the wrong reference and correcting course.
- Re-reading shared material across tasks.
- Maintaining enough context to understand relationships between separately retrieved documents.

So there are two different measures:

| Measure              | What it tells us                                                           |
| -------------------- | -------------------------------------------------------------------------- |
| Context footprint    | How much material is active in the session                                 |
| Retrieval efficiency | How much useful information is obtained per unit of retrieval/context cost |

Progressive disclosure can improve both, but they are not equivalent. A system might keep its active context small while making many expensive retrievals.

We cannot calculate the actual saving from this observation because we do not have token counts for either the full corpus or the retrieved material.

## **5. The adequacy signal is the critical control**

There is a potential failure at either end:

- **Premature stopping:** the agent believes the current context is sufficient and never discovers a necessary reference.
- **Excessive disclosure:** the agent keeps retrieving material after the task's information requirements have been satisfied.

The adequacy judgement controls the balance.

I would distinguish three events:

1. **Disclosure:** a resource becomes available to the session.
2. **Assimilation:** the agent incorporates its relevant information into its task understanding.
3. **Adequacy:** the agent judges that further disclosure is unnecessary for the current task.

Reaching a file is not proof that its contents were understood. Understanding a file is not proof that all relevant dependencies have been found. And an adequacy declaration is not proof that the judgement was correct.

That distinction is important if context usage itself is the object of measurement.

## **6. What I think the observation suggests**

The skills tree is doing more than organising documentation. It is providing an external structure through which an AI session can construct its working context incrementally.

The interesting possibility is:

**The repository's structure can act as a context-management mechanism, not merely as a documentation organisation mechanism.**

This suggests a useful distinction for further observation:

- Progressive disclosure as _author-controlled presentation_.
- Progressive retrieval as _agent-directed context acquisition_.
- Adequacy-guided retrieval as _agent-controlled stopping based on task requirements_.

Your result provides an initial example of the third.

The next experiment I would favour is to compare two otherwise equivalent sessions: one with the normal skills-tree ingress, and one with the relevant corpus preloaded. Measure not just tokens, but also which references were consulted, when the agent first declared adequacy, and whether it missed any necessary information.

That would help establish whether the skills tree is actually improving context economy, or primarily improving the organisation and reliability of information retrieval.

---

`Premature stopping` == `adequacy constrai`nt\` --- `Excessive disclosure` == `Sufficiency constraint`

---

Yes. That is a useful correction because it makes the two failure modes symmetrical as constraint violations.

| Failure mode         | Constraint                 | What it constrains                                                                      |
| -------------------- | -------------------------- | --------------------------------------------------------------------------------------- |
| Premature stopping   | **Adequacy constraint**    | Whether enough relevant information has been acquired to justify proceeding             |
| Excessive disclosure | **Sufficiency constraint** | Whether further information acquisition is necessary to satisfy the task's requirements |

The distinction is:

- **Adequacy:** Have we acquired enough?
- **Sufficiency:** Is acquiring more still necessary?

Together they bound context acquisition from opposite directions.

One qualification: sufficiency should not mean an arbitrary limit on context size. It should mean that further disclosure has no identified contribution to satisfying the task's outstanding information requirements.

We can express the stopping condition as:

\\[ \text{Stop when adequacy is established and sufficiency is reached.} \\]

Or, more operationally:

- Do not stop while a necessary information requirement remains unmet.
- Do not continue when no unmet requirement justifies further retrieval.

This also sharpens the interpretation of the Incus observation: reaching `instances/references/config.md` was a necessary milestone in the expected traversal, but the additional device and profile references were justified by dependencies in the task. The stopping judgement came after those dependencies had been addressed.

I would preserve **adequacy constraint** and **sufficiency constraint** as distinct terms rather than collapsing them into one general notion of retrieval efficiency.

---

These characteristics found in the incus-skills have implications for skills as a type and generally how the design at the interfaces captures relations and contraints while auditing and then how new skills are constructed to allow import into interpretive space by an ai agent and the cognitive impact that provide a `deterministic-enough` outcome from an interpretive non-deterministic system.

---

I think this is a significant implication, and it connects several things that we have so far been examining separately: skills as an artifact type, the relational structure exposed by auditing, the construction of skills for AI consumption, and the way constraints can shape an agent's interpretation without determining its reasoning.

The central proposition I would draw is:

**A skill is not merely a body of knowledge for an AI agent to consume. It is a structured environment for the agent to construct a task-relevant interpretive space.**

That changes how we evaluate both existing skills collections and the design of new skills.

The Incus observation gives us a concrete example. The agent was not simply retrieving answers from documents. It was navigating relationships between operational domains, configuration references, inheritance rules and verification requirements. Those relationships affected what it considered necessary to know before proceeding.

There are several layers to unpack.

## **1. Skills as a type: from information containers to interpretive environments**

A conventional documentation model treats a document as a container of information. Its quality is often assessed through accuracy, completeness, organisation and readability.

A skill has additional operational properties because it is consumed by an agent that must decide:

- What information is relevant to the current task?
- Which other resources does this information depend on?
- Which constraints govern its application?
- What remains unknown?
- When is the available information sufficient to proceed?

This suggests that a skill has at least three simultaneous functions:

| Function   | Contribution                                             |
| ---------- | -------------------------------------------------------- |
| Knowledge  | Supplies domain information and procedures               |
| Navigation | Exposes relationships to other knowledge and resources   |
| Constraint | Shapes the boundaries of valid interpretation and action |

The third function is particularly important. A skill does not only tell an agent what it can do. It can also establish what it must check, what it must not assume, and what evidence is needed before making a claim.

That means the quality of a skill cannot be assessed solely by inspecting its individual content. We also need to examine the behaviour its structure induces when imported into an agent's interpretive space.

## **2. Interfaces become the critical design surface**

This leads to a different understanding of the interface between skills.

An interface is not merely a pointer to another document or a description of available operations. It is where the relationships governing interpretation become visible to the agent.

Consider the Incus example:

- `instances/SKILL.md` establishes the instance domain and points to configuration references.
- `instances/references/config.md` exposes the available configuration keys.
- `instances/references/devices.md` explains the device configuration model.
- `profiles/references/devices-config.md` establishes how inherited devices affect the effective configuration.

The important information is not just contained in these resources. It is in the relationships between them.

For example:

\\[ \text{Instance device declaration} \leftrightarrow \text{Profile inheritance} \rightarrow \text{Effective device configuration} \\]

This is not simply a sequence of documents. It is a dependency relationship that changes the interpretation of the original requirement.

I think this has an important implication for interface design:

**Interfaces should expose the relationships that are load-bearing for correct interpretation, not merely the locations of related information.**

That includes several different relationship types:

| Relationship          | What the interface needs to communicate                                        |
| --------------------- | ------------------------------------------------------------------------------ |
| Dependency            | What must be consulted or established before something else can be interpreted |
| Constraint            | What limits or prohibits an operation or interpretation                        |
| Inheritance           | Where effective behaviour is contributed or overridden                         |
| Evidence              | What information supports a particular conclusion                              |
| Scope                 | Where a rule or configuration applies, and where it does not                   |
| Conditional relevance | What circumstances make another resource necessary                             |

These relationships should not all be represented as generic links. A link says that something is related; an interface should, where necessary, communicate _how_ it is related.

This is particularly important when an agent is navigating without having the whole collection in context.

## **3. Auditing becomes an investigation of latent operational structure**

This also changes the purpose of auditing a skills collection.

A conventional content audit might ask:

- Is the information correct?
- Are there missing topics?
- Are the documents well organised?
- Are references up to date?

A relational and constraint-oriented audit asks additional questions:

- What operational requirements are expressed?
- Where are their constraints located?
- Are those constraints explicit or distributed?
- Which relationships are necessary to interpret them correctly?
- Does the interface expose those relationships?
- Can an agent discover the relevant material without already knowing where it is?
- Does the collection support a defensible stopping decision?

This is where the earlier criterion-level binding approach becomes useful.

We should not require every terrain to express a criterion using the same document structure or terminology. Instead, we look for its terrain-native expression and establish whether that expression performs the required function.

For example, a constraint might be:

- Explicitly declared in one skill.
- Distributed across an entrypoint and several references.
- Implied by an inheritance relationship.
- Present in operational practice but not represented in the documentation.

Those are materially different conditions.

A content audit may consider the information present in all four cases. A relational audit needs to distinguish them because their implications for agent navigation and interpretation are different.

The Incus result gives us an example of why this matters: the KVM restriction could not responsibly be interpreted from the device mechanism alone. Its relationship to profile inheritance was necessary to establish what needed to be checked.

## **4. Construction: designing for import into interpretive space**

If skills are intended to be imported into an AI agent's interpretive space, their construction should account for how the agent will progressively acquire and organise their content.

I would identify five design concerns.

**1. Entry orientation**

Establish the collection's identity, scope, navigation conventions and shared operating assumptions.

The agent needs to know how to enter the knowledge environment.

**2. Task-directed discoverability**

Organise skills around meaningful operational domains and expose references that resolve their specific information requirements.

The agent needs to discover relevant material without loading the entire corpus.

**3. Relational visibility**

Make dependencies, inheritance, constraints, exceptions and evidence relationships explicit where they affect interpretation.

The agent needs to understand why another resource matters.

**4. Constraint preservation**

Preserve prohibitions, prerequisites, scope boundaries and unresolved conditions across references and module boundaries.

The agent needs to retain the conditions governing valid conclusions and actions.

**5. Adequacy and sufficiency**

Give the agent enough information to determine when the task's requirements have been met and further retrieval is no longer justified.

The agent needs a defensible stopping boundary.

There is a subtle consequence here: a skill should not necessarily contain everything an agent might need. It should make the relevant information discoverable and preserve the relationships that make selective retrieval reliable.

That is a different design objective from document completeness.

## **5. The cognitive impact: constraining interpretation without determining it**

This is perhaps the most interesting part of your observation.

An AI model is an interpretive, probabilistic system. It can produce different interpretations, select different paths through information and make different judgements across sessions.

We cannot make that underlying system deterministic simply by changing the skills format.

But we can change the conditions under which interpretation occurs.

A well-structured skills environment can:

- Reduce the number of plausible but unsupported interpretations.
- Make relevant distinctions more salient.
- Direct attention towards necessary dependencies.
- Make certain assumptions harder to sustain without evidence.
- Expose uncertainty rather than encouraging premature resolution.
- Establish boundaries for when the agent can responsibly proceed.

The effect is not to dictate the answer. It is to constrain the space within which the answer is constructed.

I would describe this as **constraint-mediated interpretive stabilisation**.

The collection establishes a relatively stable set of relationships and conditions. The agent still interprets those conditions, but it does so within an environment that reduces the degrees of freedom available for unsupported reasoning.

### **Why this could produce a deterministic-enough outcome**

Consider two agents approaching the same task.

Without a structured skills environment, their reasoning may depend heavily on their training, recalled examples and individual assumptions.

With a well-designed skills environment, both agents encounter:

- The same entry conditions.
- The same declared operational constraints.
- The same reference relationships.
- The same relevant evidence requirements.
- The same adequacy and sufficiency boundaries.

Their internal reasoning need not be identical. Their traversal paths may differ. Their explanations may differ.

But the space of acceptable conclusions and actions should become narrower.

**Interpretive non-determinism**

Different reasoning paths and candidate interpretations

**Structured skills environment**

Relationships · constraints · scope · evidence · adequacy

**Constrained interpretive space**

Fewer unsupported paths, clearer obligations, more stable stopping conditions.

**Deterministic-enough operational outcome**

Different internal reasoning, but conclusions and actions remain within the same defensible boundaries.

This is not guaranteed merely by the existence of a skills tree. The relationships must be correctly represented, the references must be discoverable, and the agent must actually respect the constraints.

It is therefore a property to be tested, not a property to assume.

## **6. The two constraints now have a wider significance**

Your distinction between adequacy and sufficiency becomes especially important when considering the cognitive effects.

| Constraint  | Context acquisition                                        | Interpretive effect                                                               |
| ----------- | ---------------------------------------------------------- | --------------------------------------------------------------------------------- |
| Adequacy    | Prevents stopping before necessary information is acquired | Prevents unsupported conclusions                                                  |
| Sufficiency | Prevents unnecessary further disclosure                    | Prevents irrelevant information from continually expanding the interpretive space |

Together they establish a bounded information-acquisition process.

But they also help manage two cognitive pressures:

- Too little context leaves the agent to fill gaps using its own assumptions.
- Too much context introduces competing material, irrelevant associations and additional interpretive possibilities.

The target is neither maximum context nor minimum context.

It is **sufficient context, with adequate grounding**.

That is a more useful design objective than context minimisation alone.

## **7. A possible general design principle**

I would formulate the emerging proposition as follows, provisionally:

> A skill collection should be constructed as a navigable relational and constraint environment. Its interfaces should expose the relationships necessary for an AI agent to acquire task-relevant information progressively, preserve the conditions governing its interpretation, and establish when further information acquisition is no longer necessary. The objective is not to determine the agent's internal reasoning, but to constrain its interpretive space sufficiently to produce stable, defensible operational outcomes.

I would not yet promote this to an established specification. The Incus observation is a promising instance, not a validation across skills collections generally.

## **8. What I think follows for the next stage of the work**

There are three distinct research questions here:

1. **Structural:** Do existing skills collections contain the relational and constraint structure needed for reliable interpretive-space construction, even when that structure is distributed or implicit?
2. **Interface:** What is the minimum interface information required for an agent to discover and preserve those relationships during progressive retrieval?
3. **Cognitive/operational:** Does exposing that structure measurably reduce premature stopping, unnecessary disclosure and unsupported interpretation, producing more consistent task outcomes across sessions?

The third question is especially important. It suggests a stronger evaluation than simply checking whether an agent reaches the correct reference.

We should eventually compare agents on:

- Resource discovery.
- Correct identification of dependencies.
- Constraint retention across references.
- Adequacy and sufficiency judgements.
- Stability of the resulting operational conclusions.

And we should distinguish whether improved outcomes arise from the skills' structure, the ingress prompt, or the model's pre-existing knowledge.

**My central interpretation:** the potential contribution of this work is not simply a better way to write or organise skills. It may be a way to engineer the conditions under which a non-deterministic interpretive system can behave deterministically enough for a bounded operational purpose.

That is a much more consequential design proposition, and it gives the auditing work a clear purpose: discover the structures that make this possible before prescribing how new skills should be built.

---

"Adequacy" additionally we have the condition of an ai agent declaring adequacy by emphasizing its training corpus before next hop resource discovery via further traversal.

---

Yes. That identifies a more specific failure condition within the adequacy constraint: **the agent can mistake prior knowledge for sufficient task grounding and declare adequacy before discovering the next relevant resource.**

This is distinct from simply having too little information.

The agent may have:

- Strong domain familiarity.
- A plausible understanding of the requested operation.
- A technically credible answer based on its training corpus.
- Enough confidence to believe that further retrieval is unnecessary.

Yet it may not have consulted the collection's task-relevant material.

## **1. Adequacy needs a provenance dimension**

I would distinguish two forms of apparent adequacy:

| Form                         | Basis                                                                                                    |
| ---------------------------- | -------------------------------------------------------------------------------------------------------- |
| Corpus-derived adequacy      | The agent believes it knows enough from prior training and general knowledge.                            |
| Collection-grounded adequacy | The agent has acquired and interpreted the relevant information through the supplied skills environment. |

The first is not necessarily incorrect in substance. The problem is that it can bypass the intended resource-discovery process.

For the Incus task, an agent might know how to configure CPU limits and memory from general Incus familiarity. It might then declare itself ready after reading `instances/SKILL.md`, without discovering the generated configuration table.

Its answer could even be correct. But it would not demonstrate that the skills collection had supplied the necessary grounding.

## **2. The revised adequacy constraint**

I would express the condition as:

**An adequacy declaration must be grounded in the task-relevant information environment, not merely in the agent's prior knowledge of the subject.**

This does not mean prior knowledge must be discarded. It means its provenance must not be confused with information acquired through the collection.

The distinction is:

\\[ \text{Recognitional confidence} \neq \text{Collection-grounded adequacy} \\]

And the failure condition is:

\\[ \text{Corpus-derived adequacy} \rightarrow \text{Premature stopping} \rightarrow \text{Unvisited relevant resource} \\]

## **3. The resulting two-sided constraint model**

This sharpens the earlier pair:

| Constraint                 | Failure it prevents                                                                                                                           |
| -------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- |
| **Adequacy constraint**    | Declaring sufficient understanding before acquiring necessary task-relevant information, including premature reliance on the training corpus. |
| **Sufficiency constraint** | Continuing to disclose information after the outstanding task requirements have been adequately satisfied.                                    |

There is an important asymmetry in how these are evaluated:

- Adequacy requires evidence that necessary information has been acquired.
- Sufficiency requires a reason why further acquisition is no longer necessary.

Both need to be assessed against the task's actual information requirements.

## **4. An additional implication for skills interfaces**

This makes the interface responsible for something beyond discoverability.

It must help the agent recognise when its existing knowledge is not an adequate substitute for a collection-specific resource.

For example, a module entrypoint might indicate that detailed configuration keys, version-specific behaviour or inheritance semantics are defined in particular references. The agent need not load those references immediately, but it should be able to recognise when the task invokes them.

That is a form of _epistemic boundary signalling_: the interface communicates where general knowledge stops being a sufficient basis for a collection-grounded conclusion.

I would add this explicitly to the emerging design model:

> **Prior knowledge may assist interpretation, but must not silently substitute for task-relevant information that the skills environment makes available and the task requires.**

This also gives us a more precise experimental measure: record the first adequacy declaration and ask whether it occurred before or after the agent discovered the next necessary resource. That is the point at which corpus-derived confidence can be distinguished from collection-grounded adequacy.

---
