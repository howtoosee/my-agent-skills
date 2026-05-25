---
name: log-session
description: "Log the current session's actions to .agent_logs/ in the project directory. Creates a timestamped log file summarizing what was done. Use at the end of a session or when the user asks to log/record actions."
allowed-tools: [Bash, Write, Read]
---

# Log Session

Write a structured, self-contained log of the current session's actions to `.agent_logs/` in the project working directory. The log must be understandable by any reader — human or AI agent — with zero prior context about this session.

## Instructions

1. Create the `.agent_logs/` directory if it doesn't exist:

```bash
mkdir -p .agent_logs
```

2. Generate a filename using the current timestamp:

```
.agent_logs/session_YYYY-MM-DD_HH-MM-SS.md
```

3. Gather context to include in the log. Run these as needed:

```bash
# git branch and short SHA (if in a repo)
git rev-parse --abbrev-ref HEAD 2>/dev/null
git rev-parse --short HEAD 2>/dev/null
# working directory
pwd
```

4. Write the log file using **exactly** this template. Every section is required. Use `N/A` or `None` for sections with nothing to report — never omit a section.

````markdown
---
session_start: "YYYY-MM-DDTHH:MM:SSZ"
session_end: "YYYY-MM-DDTHH:MM:SSZ"
directory: "/absolute/path/to/project"
git_branch: "branch-name or N/A"
git_sha: "abcdef0 or N/A"
agent: "claude-code"
status: "completed | partial | failed"
---

# Session Log — YYYY-MM-DD HH:MM

## Goal

<What the user asked for, stated as a clear objective. One sentence.
 A reader who knows nothing about this project should understand
 the intent from this sentence alone.>

## Outcome

<What actually happened. 1-3 sentences. State whether the goal was
 fully met, partially met, or not met, and why.>

## Actions

Each action is one atomic thing that was done. Use this format:

- **[CREATE]** `path/to/file` — <why it was created and what it contains>
- **[EDIT]** `path/to/file:42` — <what changed and why (line number optional but preferred)>
- **[DELETE]** `path/to/file` — <why it was removed>
- **[RUN]** `command here` — <what the command did and its result>
- **[DECIDE]** <a judgment call that was made> — <the reasoning>

Action verbs: CREATE, EDIT, DELETE, RUN, DECIDE, INVESTIGATE, CONFIGURE, INSTALL, SKIP.

## Files Changed

| File | Change | Description |
|------|--------|-------------|
| `path/to/file` | created/edited/deleted | <one-line description> |

## Context & Assumptions

<List any assumptions made, environment details that mattered,
 or constraints that shaped decisions. Another agent picking up
 this work should know what was taken for granted.>

- <assumption or context item>

## Open Items

<Anything unfinished, deferred, or flagged for follow-up.
 State each item as an actionable task, not a vague note.>

- [ ] <concrete next step, if any>
````

## Writing guidelines

These rules make the log useful to any reader:

- **Self-contained**: Never reference "the conversation", "above", "as discussed", or anything outside this file. A reader has only this file.
- **Absolute paths**: Always use absolute paths for files, or paths relative to the project root prefixed with `./`.
- **No jargon without definition**: If a project-specific term is used (a class name, config key, custom script), briefly explain what it is on first mention.
- **Action-oriented**: Each action bullet should answer *what*, *where*, and *why*. "Edited config" is bad. "**[EDIT]** `./src/config.yaml:15` — added `retry_count: 3` to fix timeout failures on slow connections" is good.
- **Concrete over vague**: Prefer "added 12 lines to `utils.py` implementing LRU cache" over "updated utils". Prefer "tests pass (14/14)" over "tests pass".
- **Chronological**: Actions are listed in the order they happened.
- **Parseable frontmatter**: The YAML frontmatter block must be valid YAML so agents can programmatically read session metadata.

## Tips

- Keep the log concise — it's a reference, not a transcript.
- If `.agent_logs/` should be git-ignored, check if `.gitignore` exists and suggest adding it.
- Focus on *what* was done and *why*, not every intermediate step.
- If a single logical change touched many files, group them under one action bullet and list files in the table.
