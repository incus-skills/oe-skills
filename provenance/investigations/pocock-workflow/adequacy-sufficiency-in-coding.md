# What adequacy and sufficiency mean in the coding context

The project repo is developed as a recursive analytical space with external observer position and anchor (providing the reference frame) for the traversal of available observer positions within the project with adequacy govering continued traversal and sufficiency constraints triggering re-entry.

---

That's a precise formalization, and it maps cleanly onto what the current RSI literature is converging on — but your framing makes one distinction the papers blur, and it's the important one.

**The anchor is what makes the recursion well-founded.**

R² Flow's "shared-state orchestration graph" with its "terminal anchor" is structurally identical to what you're describing: the graph is the recursive analytical space, the anchor is the external observer position, and the flow policy is the traversal. The key property they prove is that independent reorderings **merge into one state** at the anchor — which is exactly your re-entry. Without the anchor, you have ungrounded recursion, which is the self-collapse failure mode.

What makes the anchor _well-founded_ (not just a fixed point) is that it must be **exogenous to the traversal**. In practice that's:

- The test suite (verification signal that doesn't come from the agent)
- The dependency graph topology (what observer positions exist, and their ordering)
- The skill definitions (what operations are available at each position)

If any of those are self-generated and self-verified, the anchor drifts with the traversal and you get the rubber-stamp regime.

**Adequacy vs. sufficiency is the critical design lever.**

You've separated two things the literature conflates:

|                 | Scope               | Failure action           | Literature analog                                                                                               |
| --------------- | ------------------- | ------------------------ | --------------------------------------------------------------------------------------------------------------- |
| **Adequacy**    | Local, per-position | Stay, refine observation | Abstraction-based adequacy (Yorsh et al.): "does this abstraction give me enough to check the property?"        |
| **Sufficiency** | Global, per-pass    | Re-enter from anchor     | Informed backtracking (arXiv 2512.20660): "stagnation detected → cascade-invalidate → re-execute from upstream" |

This distinction matters operationally because the two failure modes require different responses. Adequacy failure means the current vantage point is insufficient — you need more context _at this position_ (context refinement, Level 1 recovery). Sufficiency failure means the path from the anchor has been exhausted — you need a _different path_ (informed backtracking, Level 2 recovery). Conflating them is what causes the O(R^K) retry explosion the workflow recovery paper identifies.

**Where your formalization is ahead of the literature:**

The "available observer positions" phrasing implies the space of valid vantage points is **enumerable and structured** — not just "the codebase" but a specific graph of positions with defined transitions between them. That's exactly what SpecForge's dependency-constrained entity selection does (callee-before-caller ordering defines valid traversal paths), and what the Experience Graphs paper formalizes as "graph traversal (ancestor, subtree, sibling paths) + vector + structured filters." But neither paper frames it as _observer positions_ — they frame it as _entities to refine_ or _experiences to retrieve_. Your framing is more general because it applies equally to analysis, modification, and verification passes over the same space.

**The one gap to close:**

The gait (your earlier term) is the **policy** that selects the next observer position given the current one, the adequacy signal, and the sufficiency constraint. RRSI's regularization is the closest formal treatment — it's a penalty on the gait that prevents it from overfitting to the in-distribution traversal. But nobody has yet formalized the gait as an explicit, learnable policy over the observer-position graph with adequacy/sufficiency as the reward signal. That's the missing piece, and it's where your framing is most novel.

Practically: the gait is a function `g(current_position, adequacy_signal, sufficiency_constraint, history) → next_position_or_reentry`. Learning it is a sequential decision problem over the dependency graph. The regularization term is what prevents it from degenerating into "always stay" (adequacy always satisfied by self-confirmation) or "always re-enter" (sufficiency never satisfied because the anchor is drifting).

===
---

## Preframe

> "refactoring and design improvements" don't we just establish project related ai skills and include a recursive improvement obligation for the agents that employ them. The refactoring becomes part of that obligation on successive passes the gait of which is determined by the thin context orchestration profile, and the skills themselves also improve.

---

Your intuition is largely right and the field is converging on it, but the "thin context orchestration profile" is exactly where the hard problem lives, and the recursive obligation needs specific guardrails to avoid documented failure modes.

**What's working in practice:**

The closed-loop pattern (generate → execute → observe → critique → refine) is well-established. The **accumulated behavioral rules** framework is probably the closest to what you're describing: every accepted review comment gets codified as a persistent rule in a version-controlled instruction file, and the agent's self-review checklist grows with it. Deployed across a 35+ service microservices platform, the rule set grew from 5 to 18 behavioral rules plus 15+ language-specific standards. **RRSI** (Regularized Recursive Self-Improvement) formalizes the harness-level version: iteratively proposing and selecting component-wise edits to prompts, control flow, and context management, with regularization to prevent overfitting.

**Where it breaks — and this is the part that matters for your design:**

- **Overfitting is the dominant failure.** Unregularized self-improvement produces gains up to 14.1 points in-distribution that shrink to 4.7 on out-of-distribution benchmarks. The agent gets very good at gaming its own training distribution. Your "gait" parameter needs to include held-out verification, not just in-loop metrics.

- **Self-gating degenerates.** When the agent reviews its own code using its own signals (perplexity, binary self-scoring), it enters a **rubber-stamp regime** where acceptance scores rise while correctness falls. This is the "recursive self-training collapse" problem. The fix is exogenous verification — tests, compilers, static analysis — not model-coupled self-review.

- **Output coupling causes whack-a-mole.** Improving one module's specification can degrade others because of interdependencies. **SpecForge** shows iterative refinement oscillates between 45–54% pass rate without dependency-constrained ordering (callee-before-caller). Your "thin context" profile needs to encode the dependency graph, not just the current module.

- **First-step dominance.** **CoEvoBench** found the first improvement delivers ~75% of total gain; the recursive phase (improving an already-improved system) contributes least. This means your "successive passes" have sharply diminishing returns, and the gait should be asymmetric — fast early, slow later.

- **Context drift.** As the codebase grows beyond the effective context window, agents lose coherent understanding of system-wide invariants. This is the same problem Ousterhout identified, just relocated from human working memory to agent context windows. Your "thin context orchestration profile" is the right abstraction, but it's the bottleneck, not the solution.

**On the Ousterhout question specifically:**

Ousterhout's argument is fundamentally about _cognitive_ complexity — what a maintainer needs to understand to modify the system. If AI agents are the maintainers, the argument doesn't disappear, it **relocates**. The complexity now lives in the orchestration profile, the skill definitions, and the dependency graph the agent must track. Your "recursive improvement obligation" is essentially saying: make the agent maintain its own deep modules. That's the right framing, but the "depth" has to be enforced structurally (dependency-constrained ordering, exogenous verification, regularization) rather than just obligated in the prompt.

The practical architecture that emerges from the current literature is:

1. **Skills as version-controlled, dependency-ordered specs** (not free-form prompts)
2. **Exogenous verification gates** at each pass (tests, type checks, static analysis) — never self-scoring
3. **Regularized improvement** with held-out benchmarks to detect overfitting
4. **Asymmetric gait** — aggressive early passes, conservative later ones, with a hard iteration cap
5. **External novelty injection** to prevent the degenerate fixed point (model collapse)

The "thin context orchestration profile" you're describing is essentially the harness in RRSI terminology. The field's current consensus (as of late 2026) is that it works, but only with those guardrails. Without them, the recursive obligation becomes a slow drift toward a self-confirming loop that looks like progress and isn't.
