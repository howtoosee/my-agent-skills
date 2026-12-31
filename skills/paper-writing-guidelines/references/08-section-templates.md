# 8. Section Drafting Templates, Flow Check, and Examples

> **Precedence:** Guides `01`–`06` are authoritative and override these templates whenever they differ.
> - **Overall paper structure and preliminary-study flow:** follow [02-paper-structure.md](02-paper-structure.md) (the module triad below is an optional pattern for writing component subsections inside Section 3).
> - **Prose style, punctuation, and banned words:** follow [04-prose-style.md](04-prose-style.md).
> - **Figures, tables, and captions:** follow [05-figures-and-tables.md](05-figures-and-tables.md) (conflicting table rules such as top captions and `colortbl` cell colors are intentionally omitted here).
> - **Editing workflow:** follow plan-first and show-first editing in [01-latex-and-editing-workflow.md](01-latex-and-editing-workflow.md); there is no mandatory 4-part output contract.

Use this file on demand for concrete sentence skeletons, pre-writing questions, reverse-outline diagnostics, and worked examples. Reuse the sentence logic, not exact wording.

---

## 8.1 Paragraph Flow and Reverse-Outline Diagnostic

Use this quick check whenever a section or paragraph feels unclear or choppy.

### Reader-Perspective Check

1. Does this paragraph carry one explicit message?
2. Does the first sentence state what this paragraph does?
3. Are all key nouns and terms self-contained (defined before reuse) without hidden context?
4. Does each sentence connect to the previous one through a clear logical relation (cause, contrast, consequence, refinement, or example)?

### Reverse-Outlining Steps

1. Write down the section's thesis or main claim.
2. Write down the topic sentence (first sentence) of each paragraph.
3. List the main evidence or explanation points inside each paragraph.
4. Check mapping: every topic sentence links cleanly to the thesis, and every evidence point supports its topic sentence.
5. Revise, split, or remove any paragraph that does not map cleanly.

If flow is still weak, add temporary drafting headers and explicit logical transitions during revision, then remove unnecessary headers before finalizing.

### Transition Words (Subject to `04-prose-style.md` §4.5)

Use a transition only when its logical relation is real. Note that [04-prose-style.md](04-prose-style.md) §4.5 bans filler transitions such as `Moreover`, `Furthermore`, `Additionally`, `Notably`, and `Crucially`, so they are omitted below:

- **Cause and effect:** `because`, `as a result`, `therefore`, `thus`, `hence`, `consequently`, `so`
- **Comparison:** `similarly`, `likewise`, `in the same way`
- **Contrast or exception:** `however`, `in contrast`, `although`, `even though`, `instead`, `nevertheless`, `still`, `yet`
- **Example:** `for example`, `for instance`, `such as`
- **Sequence / time:** `first`, `next`, `then`, `before`, `after`, `simultaneously`, `eventually`, `finally`
- **Summary:** `in short`, `to summarize`, `in other words`

---

## 8.2 Abstract Templates

### Pre-Writing Questions

1. What technical problem do we solve, and why is there no well-established solution?
2. What is our technical contribution?
3. Why can our method work in essence?
4. What technical advantage and new insight do we provide?

### Version 1: Challenge -> Contribution

1. Task.
2. Technical challenge for previous methods.
3. One to two sentences introducing the technical contribution that solves the challenge (mention the clean term/name; skip step-by-step details).
4. Benefits of the technical contribution.
5. Experiment summary.

Example: [examples/abstract/template-a.md](examples/abstract/template-a.md)

### Version 2: Challenge -> Insight -> Contribution

1. Task.
2. Technical challenge for previous methods.
3. One sentence introducing the insight for solving the challenge.
4. One to two sentences introducing the technical contribution that implements the insight.
5. Benefits of the technical contribution.
6. Experiment summary.

Example: [examples/abstract/template-b.md](examples/abstract/template-b.md)

### Version 3: Multiple Contributions

When there are multiple technical contributions, pair each contribution with its technical advantage in one sentence.

1. Task.
2. Optional contrast sentence about prior methods.
3. Contribution 1 + technical advantage.
4. Contribution 2 + technical advantage.
5. Contribution 3 + technical advantage.
6. Experiment summary.

Example: [examples/abstract/template-c.md](examples/abstract/template-c.md)

### Abstract Quick Check

- Can a reader identify task, challenge, insight/contribution, and results in one pass?
- Are all major claims supported by experiments?
- Are technical names self-contained and readable?
- Does every sentence carry 1–2 linked ideas instead of mixing too many messages?

---

## 8.3 Introduction Templates

(Follow [03-introduction-structure.md](03-introduction-structure.md) as the primary four-stage narrative arc; use these variants when drafting individual parts.)

### Backward First, Then Forward

Answer before drafting:

1. What technical problem do we solve, and why is there no well-established solution?
2. What are our contributions (new task, metric, problem formulation, or technique)?
3. What are their benefits, why do they solve the challenge, and what new insight do they bring?
4. How do prior methods lead readers to the exact challenge we solve and our insight?

Then write forward: task -> prior methods leading to the technical challenge -> contributions solving that challenge -> advantages and new insight.

### Logic Map

```mermaid
graph LR
  L1[What task are we solving] --> L2[Which metrics should improve]
  L2 --> L3[Prior methods fail target metrics]
  L3 --> L4[Root technical issue]
  L4 --> L5[Our technical solution]
  L5 --> L6[Why the solution works]
  L6 --> L7[Additional contributions]

  R1[Part 1: Task and target metrics] --> R2[Part 2: Prior failure and root issue]
  R2 --> R3[Part 3: Proposed solution and mechanism]
  R3 --> R4[Part 4: Additional contributions and impact]
  R4 --> R5[Part 5: Experiments]

  L1 --> R1
  L3 --> R2
  L5 --> R3
  L7 --> R4
```

### Part A: Task and Application Variants

- **Version 1 (Task then application — niche tasks):** Define `[output]` from `[input]` in one sentence, clarify scope if needed, then give 2–3 applications. Example: [examples/introduction/version-1-task-then-application.md](examples/introduction/version-1-task-then-application.md).
- **Version 2 (Application first — familiar tasks):** Skip formal task definition; open with application importance and optional target requirements. Example: [examples/introduction/version-2-application-first.md](examples/introduction/version-2-application-first.md).
- **Version 3 (General to specific — new setting):** Introduce general-task applications first, then narrow to the specific input/output setting. Example: [examples/introduction/version-3-general-to-specific-setting.md](examples/introduction/version-3-general-to-specific-setting.md).
- **Version 4 (Open with challenge — familiar task, right fit):** State task importance, summarize representative prior methods, and immediately expose the failure case and technical reason in paragraph 1. Example: [examples/introduction/version-4-open-with-challenge.md](examples/introduction/version-4-open-with-challenge.md).

### Part B: Technical Challenge Variants

Warning: **Do not present a naive baseline first and then describe our tweak on top of it.** That reads like an incremental patch and erases reader curiosity.

- **Version 1 (Existing task):** General challenge -> traditional methods and limitation -> recent methods (1) and limitation with technical reason -> recent methods (2) ending on the exact challenge your method solves. Example: [examples/introduction/technical-challenge-version-1-existing-task.md](examples/introduction/technical-challenge-version-1-existing-task.md).
- **Version 2 (Existing task, insight rooted in classical work):** Mainstream methods and limitation -> classical line sharing similar insight -> why the classical line still falls short -> modern methods and unresolved technical reason -> bridge to your method. Example: [examples/introduction/technical-challenge-version-2-existing-task-insight-backed-by-traditional.md](examples/introduction/technical-challenge-version-2-existing-task-insight-backed-by-traditional.md).
- **Version 3 (Novel task, no direct baselines):** State the goal, say the problem is challenging for `N` reasons, separate points (`First` / `Second` / `Finally`) with both limitation and technical reason, then transition to your pipeline. Example: [examples/introduction/technical-challenge-version-3-novel-task.md](examples/introduction/technical-challenge-version-3-novel-task.md).

### Part C: Presenting the Pipeline Variants

- **Version 1 (One contribution, multiple advantages):** Introduce one framework/representation -> point to Figure 1 -> state core idea in one sentence -> describe concrete steps -> contrast multiple advantages. Example: [examples/introduction/pipeline-version-1-one-contribution-multi-advantages.md](examples/introduction/pipeline-version-1-one-contribution-multi-advantages.md).
- **Version 2 (Two contributions):** Introduce framework and Figure 1 -> Contribution 1 and advantage -> remaining challenge (`However, ...`) -> Contribution 2 addressing it. Example: [examples/introduction/pipeline-version-2-two-contributions.md](examples/introduction/pipeline-version-2-two-contributions.md).
- **Version 3 (New module on existing pipeline):** Start from prior pipeline setup -> introduce new module -> state motivating observation -> explain mechanism -> contrast against generic alternatives. Example: [examples/introduction/pipeline-version-3-new-module-on-existing-pipeline.md](examples/introduction/pipeline-version-3-new-module-on-existing-pipeline.md).
- **Version 4 (Observation-driven):** State key innovation first -> intuitive observation as motivation -> concrete implementation -> technical advantage and empirical gain. Example: [examples/introduction/pipeline-version-4-observation-driven.md](examples/introduction/pipeline-version-4-observation-driven.md).
- **Not Recommended (Abstract-only hiding):** Do not hide concrete mechanism design behind abstract insight words to make a simple method sound bigger. Reviewers read that as shallow or incremental. Example: [examples/introduction/pipeline-not-recommended-abstract-only.md](examples/introduction/pipeline-not-recommended-abstract-only.md).

---

## 8.4 Method Module Templates (Optional Pattern Inside Section 3)

While [02-paper-structure.md](02-paper-structure.md) defines the overall Section 2 -> Section 3 derivation, this triad is a useful optional pattern for drafting each component subsection inside Section 3.

### Pre-Writing Questions

1. What modules exist in the method?
2. For each module:
   - How does it run?
   - Why is it needed (mapped back to a requirement or failure mode)?
   - Why does it work?

### Workflow

1. Sketch the pipeline figure.
2. Map Method subsections from the sketch.
3. For each subsection, plan **Motivation -> Module Design -> Technical Advantages**.
4. Draft Module Design first (concrete backbone), then add Motivation and Technical Advantages.

### Overview Subsection Pattern

1. One to two sentences for task setting.
2. One to two sentences for core contribution.
3. Pointer to the overview/method figure (when helpful).
4. Brief map of what Sections 3.1, 3.2, 3.3 cover.

Example: [examples/method/overview-template.md](examples/method/overview-template.md)

### Three Elements of a Module Subsection

```mermaid
flowchart TB
    M1["State module motivation (challenge / requirement)"] --> M2["Define module design (representation / data structure)"]
    M2 --> M3["Describe forward process (input -> steps -> output)"]
    M3 --> M4["Explain technical advantages and verifiable gains"]
```

1. **Motivation:** Problem-driven opening (`A remaining problem is ...`, `Previous methods struggle with ...`). See [examples/method/module-motivation-patterns.md](examples/method/module-motivation-patterns.md).
2. **Module Design:** Define key representations/structures first, then write the forward pass in strict execution order (`Given [input], we first ... then ... finally ...`), ending with output purpose. See [examples/method/module-design-instant-ngp.md](examples/method/module-design-instant-ngp.md).
3. **Technical Advantages:** Explain why this design beats alternatives and tie advantages to measurable behavior.

See [examples/method/example-of-the-three-elements.md](examples/method/example-of-the-three-elements.md) and [examples/method/method-writing-common-issues-note.md](examples/method/method-writing-common-issues-note.md).

Put practical hyperparameters, normalization, and transforms in a concise Implementation Details block near the end of Method or Experiments (or in the Appendix).

---

## 8.5 Experiments Planning and Ablation Checklist

(For table and figure formatting, caption placement, and highlighting, follow [05-figures-and-tables.md](05-figures-and-tables.md).)

### Three Core Questions

1. **Is the method better than strong baselines?** Use strong and recent baselines, standard metrics, and fair protocols (same data split, preprocessing, and evaluation settings).
2. **Which modules or design choices drive the gain?** Run remove/replace/disable ablations for each key choice, report delta to the full model, and include interaction ablations when modules are coupled.
3. **How far does the method generalize under harder settings?** Test out-of-distribution or stress-test settings (stricter constraints, rarer cases, noisier inputs) and report failure modes honestly.

### Experiment Planning Map

```mermaid
flowchart TB
    A["Key Paper Claims"] --> B["What Contributions Are Claimed?"]
    B --> C1["Contribution 1"]
    B --> C2["Contribution 2"]
    B --> C3["Contribution 3"]
    C1 --> D1["Validation Experiment 1"]
    C2 --> D2["Validation Experiment 2"]
    C3 --> D3["Validation Experiment 3"]

    E["Method Pipeline Figure"] --> F["What Modules and Parameters Matter?"]
    F --> G1["Technical Module 1"]
    F --> G2["Technical Module 2"]
    F --> G3["Key Parameter 1"]
    F --> G4["Key Parameter 2"]
    G1 --> H1["Ablation Study 1"]
    G2 --> H2["Ablation Study 2"]
    G3 --> H3["Ablation Study 3"]
    G4 --> H4["Ablation Study 4"]
```

### Recommended Ablation Package

1. One core ablation table covering all major contributions.
2. Focused mini-ablations for module-level design choices.
3. Matching qualitative visual results for each important ablation.

### Experimental Rigor Checklist

- [ ] Are baselines recent and relevant?
- [ ] Are metrics sufficient and standard for this task?
- [ ] Is an ablation tied to every key design claim?
- [ ] Are claims in Abstract and Introduction supported by reported numbers?
- [ ] Are evaluation-scope limitations explicitly stated?

---

## 8.6 Related Work Template

### Workflow

1. List directly competing and recent baseline papers first.
2. Group literature by technical topic (not by publication year alone).
3. Use 2–4 focused topics (task-specific mainstream methods, methods closest to your core idea, auxiliary techniques you build on).
4. Use `\paragraph{}` headings rather than `\subsection{}` (per [01-latex-and-editing-workflow.md](01-latex-and-editing-workflow.md) and [02-paper-structure.md](02-paper-structure.md)).

### Paragraph Pattern

1. Topic sentence defining scope.
2. Compact summary of representative methods.
3. Key limitation tied to your target technical challenge.
4. Transition clarifying your distinction in technical (not marketing) terms.

---

## 8.7 Conclusion Template

### Structure

1. Restate the solved problem and core technical idea.
2. Summarize the strongest experimental evidence.
3. State practical impact or new insight.
4. Add a limitation paragraph (placed once here, per [04-prose-style.md](04-prose-style.md) §4.6).
5. End with a concrete future direction.

### Limitation Types

Prefer **scope limitations** (data regime, assumption boundary, deployment setup) rather than fixable implementation flaws, unless a defect defines the method's boundary. Distinguish:

- **Technical defect:** underperforms strong baselines on key metrics or causes an unacceptable trade-off.
- **Scope limitation:** bounded by the current task setting while remaining competitive against prior work.

### Skeleton

1. `This paper addresses [problem] by proposing [method].`
2. `The key idea is [core insight], which enables [main benefit].`
3. `Experiments show [main gains] across [datasets/settings].`
4. `A current limitation is [scope boundary], and extending to [future setting] is an important next step.`

---

## 8.8 Example Bank

Browse all worked examples and templates in [examples/index.md](examples/index.md).
