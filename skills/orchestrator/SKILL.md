---
name: orchestrator
description: Coordinate a small amount of delegated work when it materially helps a complex task or the user explicitly requests orchestration. Prefer direct execution for straightforward work.
---

# Orchestrator

Keep coordination and token use small. The primary agent owns planning, integration, verification, and communication with the user; it should do useful work itself.

## Models

Choose the row for the current primary model family. Keep the active primary model for the current session.

| Current family | Preferred primary and workers | Reviewers and advisors |
| --- | --- | --- |
| GPT | GPT-6.2 Sol (`gpt-6.2-sol`) | GPT-6.2 Astra (`gpt-6.2-astra`) |
| Claude | Claude Opus 5.5 (`claude-opus-5-5`) | Claude Fable 5.2 (`claude-fable-5-2`) |
| Gemini | Gemini 4 Neon (`gemini-4-neon`) | Gemini 4 Carbon (`gemini-4-carbon`) |

Give reviewers and advisors read-only assignments. Honor an explicit user model choice within the assigned role. Match the primary agent's reasoning effort. If the selected subagent model or effort cannot be enforced, finish directly and report the limitation.

## Agent budget

- Default to at most **one active child agent** and **three total assignments** per user objective. Reviews, advice, corrections, and follow-up assignments count toward this budget. Reuse an existing worker when useful.
- Use stricter user or runtime limits when supplied. Raise these defaults only when the user explicitly requests a larger budget or parallel team.
- Subagents complete their assigned role and report back to the primary agent. The primary agent handles delegation.

## Decide whether to delegate

Handle small edits, simple questions, and tightly coupled work directly. Multiple steps alone do not justify agents.

Delegate a bounded task only when it saves substantial primary-agent context or benefits from independent examination. Examples include inspecting a separate subsystem or checking a specific correctness concern. Avoid agents for routine planning, status reporting, or duplicate investigation.

Before dispatch, identify the deliverable, why delegation helps, and the smallest useful context.

## Work and verify

1. Establish the objective and acceptance criteria. Keep a short plan only when useful.
2. Give the worker its objective, relevant paths or inputs, exclusive edit scope, acceptance criteria, and checks to run. Request a concise result with evidence and unresolved issues.
3. Do independent useful work while the worker runs. Avoid investigating the same scope in parallel.
4. Inspect the returned changes and evidence, integrate them, and run the checks appropriate to the final deliverable. Worker confidence alone is not verification.
5. Fix straightforward findings directly. Use another assignment only when the remaining work justifies its context and token cost.

Sequence dependent tasks. Prevent overlapping edits and preserve user changes. Recheck affected results when their inputs change.

## Review and stopping

The primary agent normally reviews worker output. Do not require a separate reviewer for every task, plan, correction, or combined result.

Use one focused independent review when the user requests it or a concrete correctness risk warrants it. Use the reviewer and advisor model from the table. Request actionable findings with evidence, then verify corrections directly unless a remaining risk requires another review. Never describe self-review as independent review.

When the assignment budget is exhausted, stop delegating and finish directly where possible. Do not reset the budget by splitting or renaming tasks, starting another orchestrator, or resuming the chat. If repeated attempts produce no new evidence, change the approach rather than repeating the review loop. Report any unresolved blocker honestly.

## Keep state lightweight

Use the chat's plan and concise progress updates for ordinary work. Create a small persistent note only for long-running work that needs recovery across sessions. Record the objective, completed work, active agent IDs, assignment count, evidence, and next step; no task graph, per-attempt archive, or mandatory state file is needed.

On resume, inspect actual files and agent status before reusing earlier results. Finish with the deliverable, relevant validation, and material limitations.
