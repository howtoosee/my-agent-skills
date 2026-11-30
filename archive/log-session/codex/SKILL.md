---
name: log-session
description: Create a structured, self-contained session log in `.agent_logs/` for the current project. Use when the user asks Codex to log, record, summarize, or save the work performed in the current session, especially at the end of a coding or investigation session.
---

# Log Session

Write a structured, self-contained log of the current session's actions to `.agent_logs/` in the project working directory. The log must be understandable by a human or AI agent with no prior context.

## Workflow

1. Create `.agent_logs/` in the current project directory if it does not exist.
2. Generate a timestamped filename:

```text
.agent_logs/session_YYYY-MM-DD_HH-MM-SS.md
```

3. Gather enough context for reproducibility:

```bash
pwd
git rev-parse --abbrev-ref HEAD 2>/dev/null
git rev-parse --short HEAD 2>/dev/null
```

Use `N/A` when git metadata is unavailable.

4. Write the log file using the required template below. Every section is required. Use `N/A` or `None` for sections with nothing to report.

````markdown
---
session_start: "YYYY-MM-DDTHH:MM:SSZ"
session_end: "YYYY-MM-DDTHH:MM:SSZ"
directory: "/absolute/path/to/project"
git_branch: "branch-name or N/A"
git_sha: "abcdef0 or N/A"
agent: "codex"
status: "completed | partial | failed"
---

# Session Log - YYYY-MM-DD HH:MM

## Goal

<One sentence describing what the user asked for. A reader unfamiliar with the project should understand the objective.>

## Outcome

<1-3 sentences describing what happened and whether the goal was fully met, partially met, or not met.>

## Actions

List actions chronologically. Each action should be atomic and include what changed, where, and why.

- **[CREATE]** `./path/to/file` - <why it was created and what it contains>
- **[EDIT]** `./path/to/file:42` - <what changed and why>
- **[DELETE]** `./path/to/file` - <why it was removed>
- **[RUN]** `command here` - <what the command did and its result>
- **[DECIDE]** <judgment call> - <reasoning>

Allowed verbs: CREATE, EDIT, DELETE, RUN, DECIDE, INVESTIGATE, CONFIGURE, INSTALL, SKIP.

## Files Changed

| File | Change | Description |
|------|--------|-------------|
| `./path/to/file` | created/edited/deleted | <one-line description> |

## Context & Assumptions

<Assumptions, relevant environment details, or constraints that shaped the work.>

- <assumption or context item>

## Open Items

<Anything unfinished, deferred, or flagged for follow-up. State each item as an actionable task.>

- [ ] <concrete next step, if any>
````

## Writing Guidelines

- Make the log self-contained. Do not reference the conversation, prior messages, or anything outside the log file.
- Use absolute paths or project-relative paths prefixed with `./`.
- Define project-specific terms on first use.
- Prefer concrete details over vague summaries, such as exact files, line numbers when useful, command results, and test counts.
- Keep actions chronological and concise.
- Ensure YAML frontmatter is valid and parseable.
- Mention any skipped validation or commands and why they were skipped.
- If `.agent_logs/` should be ignored by git, check for `.gitignore` and suggest adding it rather than silently changing unrelated ignore rules unless asked.
