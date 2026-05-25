# agent-skills

Portable AI-agent skills for common development workflows.

This repository keeps reusable skill definitions that can be installed into
different coding-agent environments. Skills are maintained in parallel for
Codex and Claude Code:

```text
.
+-- claude/
|   +-- log-session/
|   +-- repomix-read/
|   +-- ...
+-- codex/
    +-- log-session/
    +-- repomix-read/
    +-- ...
```

Each skill directory contains a `SKILL.md` file with agent-specific metadata
and instructions.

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
- `*/<skill-name>/SKILL.md`: one reusable skill definition.

## Usage

Copy or sync the relevant skill directories into the skill location used by
your agent:

- Codex skills: use the directories under `codex/`.
- Claude Code skills: use the directories under `claude/`.

For example, the Codex versions can be installed into a Codex skills directory
such as:

```bash
cp -R codex/log-session codex/repomix-read ~/.codex/skills/
```

The Claude Code versions can be copied into the appropriate Claude skills
location for your setup.

## Maintenance Notes

- Keep matching skills in `codex/` and `claude/` semantically aligned.
- Agent-specific frontmatter and tool names may differ between versions.
- Prefer updating both variants when changing the behavior of a shared skill.
