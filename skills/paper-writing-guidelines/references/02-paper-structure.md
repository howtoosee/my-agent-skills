# 2. Paper Structure and Packaging

> **Golden Rule:** Discover bottom-up (experiment -> cheap signal -> working method), but write top-down (ideal objective -> empirical diagnostic -> principled approximation -> practical gain). Do not introduce *how* a method works until the reader knows *why* its exact properties must exist.

## 2.1 High-Level Framing Principles

- **Write for the reader, not for yourself.** Make the main message easy to extract on a first pass.
- **Minimize new terms.** Introduce at most one new name (typically the method name) unless another term is strictly necessary.
- **Tell a story with a real conflict.** Build an unavoidable tension in the abstract and introduction: an existing paradigm that fails under real constraints, two goals that appear incompatible, or a common assumption contradicted by evidence. Present the paper as the resolution.
- **State core contributions directly.** A reader should summarize the contributions in 2–3 sentences without guessing. Repeat and paraphrase them consistently across the abstract, introduction, and conclusion.
- **Keep experiments aligned with core claims.** Most experiments must directly verify the claimed contributions across diverse settings and strong baselines, rather than drifting into side analyses.
- **Do not overclaim.** Prefer smaller, well-supported claims with clear scope conditions over broad, fragile claims.

## 2.2 Title and Positioning

Name the conceptual shift or structural insight. Never write an engineering-outcome title such as "Making X Faster/Smaller".

- **Pattern A (Breaking a trade-off):** *Beyond [Flawed Dichotomy]: [Conceptual Mechanism] for [Problem Domain]*
- **Pattern B (Reframing the lens):** *[Problem] as [Clean Abstraction]: [Constraint/Property] via [Core Signal]*
- **Litmus test:** From the title alone, can a reader tell what is broken in prior work and what lens replaces it?

## 2.3 Abstract (5-Sentence Arc)

Keep the abstract under 18 lines in single-column format (shorter is better). Exclude symbols, table references, and secondary results.

1. **Concrete bottleneck:** State the real problem and the strict operational constraint (e.g., zero retraining, fixed memory budget, latency bound).
2. **Paradigm tension:** Group prior work into two flawed extremes (Approach A gets Property 1 at the cost of Failure Mode X; Approach B keeps Property 2 at the cost of Unacceptable Overhead Y).
3. **Unifying insight:** Reframe the problem around one principle (*"We show that [expensive goal] is governed by [underlying structure], which can be captured directly via [cheap natural signal]."*).
4. **Method as instantiation:** Introduce `\ourmethod` in one sentence as the lightweight realization of that principle, not a list of steps.
5. **Proof:** State headline trade-off numbers, breadth of validation, and real-world overhead.

## 2.4 Standard Section Order

Use this narrative arc by default:

1. **Introduction**
2. **Problem Formulation and Preliminary Study** (must precede the method)
3. **Method** (use a short, specific section title when helpful)
4. **Experiments**
5. **Related Work** (default before Conclusion to preserve motivation-to-method flow; move after Introduction only if readers truly need that background first)
6. **Conclusion and Discussion**
7. **Appendix**

### Section 1: Introduction (4 Paragraphs)

See [03-introduction-structure.md](03-introduction-structure.md) for the dedicated four-stage Introduction narrative guide, examples, and checklist.

Do not put method-level details (dataset versions, tools, hyperparameters) in the introduction. If a phrase needs context not yet introduced, move it later.

- **Paragraph 1 (Operational reality):** Define the practical bottleneck and explain why the constraint (simplicity, low compute, drop-in use) is a strict requirement in practice. Frame the constraint as a feature, not an apology.
- **Paragraph 2 (Structural critique of prior work):** Do not write a chronological laundry list (*"Paper A did X, Paper B did Y"*). Group prior work along two axes—ideally mirrored by Figure 1—to expose an empty quadrant current assumptions cannot reach.
- **Paragraph 3 (Core observation and principle):** State the empirical or mathematical insight *before* describing the algorithm. Preview the key diagnostic finding that explains why prior heuristics break down.
- **Paragraph 4 (Contributions):** State 3 crisp contributions (bullet list optional, but must be explicit and structured):
  1. *Insight / Formulation:* Unified view and diagnostic analysis of the problem.
  2. *Principled Mechanism:* `\ourmethod`, a lightweight operator derived directly from the formulation with minimal overhead.
  3. *Empirical & Practical Impact:* Consistent gains across diverse settings, verifying both benchmark performance and real hardware/system efficiency.

### Section 2: Problem Formulation and Preliminary Study

Do not jump straight from the introduction to the method. Earn the reader's trust first so design choices read as inevitable requirements.

- **2.1 Ideal Objective:** Write down the exact (even if intractable) objective $\min \mathcal{L}(\cdot)$ that any method in this domain implicitly optimizes. Show briefly how existing paradigms approximate $\mathcal{L}$ poorly.
- **2.2 Preliminary Study and Insights:** Define 1–2 simple, measurable diagnostic quantities on real data or models. Present clean visual evidence that establishes explicit **Requirements (R1, R2, ...)** any effective solution must satisfy.
- **Natural handoff:** Every preliminary study must flow directly into the method and tell the same story. Do not introduce method details before they are defined.

### Section 3: Method (Derived, Not Stitched)

Map every component 1-to-1 back to Section 2. Give the core contribution enough length and detail unless simplicity itself is the point.

- **3.1 From Ideal Objective to Tractable Surrogate:** Show how the signal or operator emerges naturally as a bound, relaxation, or greedy step toward the ideal objective.
- **3.2 Core Components (Mapped to Diagnostics):** Present each component by the failure mode it solves rather than arbitrary code order (*Component 1 -> Requirement 1*, *Component 2 -> Requirement 2*).
  - Replace bottom-up wording (*"we empirically add"*, *"trick"*, *"heuristic weight"*) with top-down wording (*"to preserve [property]"*, *"accounting for [term]"*).
  - Include concise pseudocode (or PyTorch-like code) when it clarifies the core algorithm.
- **3.3 Overhead and Deployment Footprint:** Quantify compute complexity, memory cost, and integration friction explicitly so readers cannot assume hidden costs.

### Section 4: Experiments (Hypothesis-Driven)

- **4.1 Main Trade-off Frontier:** Show full Pareto curves (cost vs. performance) across diverse settings rather than cherry-picked points.
- **4.2 Real-World Cost Breakdown:** Isolate method overhead alongside end-to-end runtime/memory gains.
- **4.3 Diagnostic Verification and Ablations:** Tie ablations back to Section 2. Show that removing Component 1 degrades Diagnostic Metric 1, confirming that the framing explains *why* the method works.
- **4.4 Failure Cases:** Show concrete failure cases (in the main body or appendix), especially for VLM, VQA, and generation tasks.

### Section 5: Related Work

- Place before Conclusion by default.
- Keep it tight: 2–3 solid paragraphs (4 at most), 6–8 lines each excluding citations.
- Start each topic with `\paragraph{}` instead of `\subsection{}`.

### Section 6: Conclusion and Discussion

- **Go beyond the abstract.** Restate the headline takeaway briefly, then add implications, interpretation, or forward-looking discussion.
- **State limitations explicitly and once.** Put real limitations here (or in a dedicated Limitations subsection), without repeating defensive caveats throughout the paper.

### Section 7: Appendix

- Apply the exact same writing, figure, and layout standards as the main body.
- Give every appendix section/subsection real explanatory prose—never a bare table or figure.
- Add a table of contents at the start if the appendix exceeds 5 pages.
- Avoid sparse pages with one small table/figure and large empty space. Use `\newpage` at section boundaries only when it does not leave the prior page more than half empty.
- Start the appendix cleanly (e.g., `\section*{\Large Appendix}`) and follow venue naming (`App.~\ref{...}` or `Supp.~\ref{...}`).

## 2.5 Integrating New Results Seamlessly

When adding new experiments to an existing draft:

1. Draft a short integration plan first and clarify open questions before editing.
2. Place new results where they fit the existing narrative rather than appending them at the end.
3. Match the surrounding writing style, select the highlight result cleanly, and cross-reference all new figures and tables.
