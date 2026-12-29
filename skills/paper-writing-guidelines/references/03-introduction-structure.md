# 3. Introduction Structure

> **Core Principle:** A strong Introduction is a logical argument, not a literature review or a method teaser. It moves the reader from *"this area matters"* to *"existing approaches share a specific structural limitation"* to *"this method is the natural next step"*. Once the limitation is clear, the proposed method should feel inevitable.

This guide defines a four-stage narrative structure for CS/ML paper Introductions (illustrated with the MaAS paper on agentic supernets). Treat the four stages as a narrative arc; do not add them as explicit subsection headings in the paper.

## 3.1 Stage 1: Establish the Research Background

**Purpose:** Show why the broader problem matters *before* introducing any idea of your own.

- Open with a widely recognized capability or trend, not with your method.
- State what current systems achieve, then point to the natural boundary they hit.
- Focus on the phenomenon or capability gap rather than individual papers.
- **Avoid:** Opening with *"We propose a new framework called X"* or diving immediately into technical details of your contribution.

**Example (MaAS):**
> Individual LLM agents can already handle question answering, data analysis, and code generation. Multiple agents, through collaboration or competition, can further expand those capability boundaries. This makes multi-agent systems a promising direction for pushing the frontier of autonomous problem-solving.

## 3.2 Stage 2: Trace the Research Trajectory

**Purpose:** Show how the field has tried to solve the problem, organized by the *logic of progress* rather than chronology or citation count.

- Group prior work into a clear developmental sequence that exposes a paradigm shift.
- Name a few representative systems or techniques so the trajectory is concrete.
- Emphasize the evolution of ideas (e.g., `manual design -> local automatic optimization -> overall workflow automatic search`).
- **Avoid:** Writing a flat list of 8–10 papers with one sentence each, or sorting prior work strictly by publication date.

**Example (MaAS):**
> Early multi-agent systems (CAMEL, AutoGen, MetaGPT) relied heavily on manual configuration. Research then moved toward automation, first through local optimizations (prompt optimization, inter-agent communication protocols, agent profiling) and later toward automatic search over entire workflows (ADAS, AgentSquare, AFlow).

## 3.3 Stage 3: Identify the Core Limitations of Existing Work

**Purpose:** Create the turning point. Surface a precise, structural limitation shared across prior approaches, even when they use different techniques.

- Go beyond generic complaints (*"prior work is not perfect"* or *"prior work is slower"*) to a deeper flaw in the paradigm.
- Use concrete, progressive examples that escalate the problem across difficulty levels, domains, or resource requirements.
- Name the resulting dilemma(s) explicitly.
- **Avoid:** Listing many minor, unrelated weaknesses or criticizing surface metrics without naming the underlying structural gap.

**Example (MaAS):**
> Despite using different search strategies, existing automated methods typically seek one fixed, complex multi-agent workflow for a given dataset. This creates two fundamental problems:
> - **Resource allocation dilemma:** A PhD-level abstract algebra problem may require complex multi-step reasoning and substantial token consumption, while a simple elementary arithmetic question needs only a single zero-shot call. Applying a uniformly complex architecture wastes resources on easy tasks.
> - **Task-domain dilemma:** Tasks involving different tools and procedures (e.g., file reading versus web search in the GAIA benchmark) cannot be optimally handled by a single fixed architecture.
>
> These examples escalate from task difficulty (resource needs) to task domain (architectural needs), showing that searching for a single fixed architecture cannot meet dynamic real-world demands.

## 3.4 Stage 4: Let the Method Emerge Naturally

**Purpose:** Present your method as the direct, logical response to the limitations established in Stage 3.

- Frame the method as the natural next step following the analysis.
- State the core mechanism briefly and link it directly to each named dilemma.
- Keep the exposition high-level; move algorithmic details to the Method section.
- **Avoid:** Introducing the method abruptly (*"In this paper, we propose X"*) without tying it back to the limitations, or burying the reader in technical details.

**Example (MaAS):**
> Since a fixed architecture cannot adapt to tasks of varying difficulty and domain, why not directly optimize a *distribution* over multiple architectures instead? We propose MaAS, which introduces an *agentic supernet*: a probabilistic, continuous distribution over many possible multi-agent architectures. A controller dynamically samples a query-dependent architecture according to the input, and the distribution is refined using environment feedback. This design resolves both the resource-allocation and task-domain dilemmas by allocating complexity on demand.

## 3.5 Additional Principles

- **Narrative continuity:** The four stages must read as one continuous argument. Readers should see why the method is necessary rather than being told it is novel.
- **One clear gap:** Prefer one well-defined structural limitation (or a tightly linked pair of dilemmas) over five minor issues.
- **Concrete contrasts:** Pair abstract claims with sharp simple-versus-complex or cross-domain examples.
- **Length:** Target 1–1.5 pages in standard CS/ML conference formats. Cut background text if it delays the core limitation.
- **Abstract alignment:** Mirror the same logical arc (`background -> prior approaches -> limitation -> our response`) in compressed form in the Abstract.
- **Best fit:** Works best when the contribution introduces a new paradigm or a clear problem reformulation rather than a purely incremental tweak.

## 3.6 Quick Checklist

- [ ] Background explains why the area matters without mentioning your method.
- [ ] Prior progress is organized by logical trajectory, not a flat chronological list.
- [ ] A specific, structural limitation is named and backed by concrete, escalating examples.
- [ ] The proposed method appears as a direct response to that limitation.
- [ ] The method overview stays high-level without leaking Method-section details.
- [ ] The overall narrative feels inevitable rather than abrupt.
