# agent-skills

Portable AI-agent skills for common development workflows.

This repository keeps reusable skill definitions that can be installed into
different coding-agent environments. The top-level folders are skills; each
skill can contain agent-specific variants:

```text
.
+-- log-session/
|   +-- README.md
|   +-- codex/
|   |   +-- SKILL.md
|   +-- claude/
|       +-- SKILL.md
+-- repomix-read/
|   +-- README.md
|   +-- codex/
|   |   +-- SKILL.md
|   +-- claude/
|       +-- SKILL.md
+-- ...
```

Each agent variant contains its own `SKILL.md` with the metadata and
instructions expected by that agent.

## Current Examples

### `log-session`

Creates a structured, timestamped session log under `.agent_logs/` in the
current project.

Use this when you want an agent to record what happened during a coding,
debugging, investigation, or maintenance session. The generated log is designed
to be self-contained so another human or agent can understand the goal,
outcome, files changed, commands run, assumptions, and open items without
needing the original chat history.

### `repomix-read`

Guides an agent to use `repomix` to pack a repository or subdirectory into a
single structured output file before analyzing it.

Use this when asking an agent to understand an unfamiliar codebase, summarize a
repository, inspect project architecture, or answer broad questions like "what
does this repo do?" The skill encourages reading the packed repository overview
first, then opening individual files only after the important paths are known.

## Layout

- `codex/`: skill definitions formatted for Codex.
- `claude/`: skill definitions formatted for Claude Code.
- `<skill-name>/README.md`: short human-facing summary of the skill.
- `<skill-name>/<agent>/SKILL.md`: agent-specific skill definition.

## Usage

Copy or sync the relevant agent variant into the skill location used by your
agent:

- Codex skills: use `<skill-name>/codex/`.
- Claude Code skills: use `<skill-name>/claude/`.

For example, install the Codex `log-session` variant with:

```bash
mkdir -p ~/.codex/skills/log-session
cp log-session/codex/SKILL.md ~/.codex/skills/log-session/SKILL.md
```

Copy any companion files from the same agent variant directory if a skill has
them.

## Maintenance Notes

- Keep matching skills in `codex/` and `claude/` semantically aligned.
- Agent-specific frontmatter and tool names may differ between versions.
- Prefer updating both variants when changing the behavior of a shared skill.
