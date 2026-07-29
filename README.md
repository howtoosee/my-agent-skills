# my-agent-skills
Portable collection of the agent skills I use daily.

## Install

```sh
./install.sh
```

The installer symlinks every directory under `skills/` into:

- `~/.agents/skills`
- `~/.claude/skills`
- `~/.codex/skills`

It is idempotent and refuses to replace real files or directories.
It does not scan for frameworks: Gemini CLI, GitHub Copilot, and OpenCode discover the shared `~/.agents/skills` location, while Claude Code and Codex use their explicit compatibility links.

## Add a skill

Add a directory containing `SKILL.md` under `skills/`, then rerun `./install.sh`.

Only skills authored here belong under `skills/`. Third-party skills (from
`mattpocock/skills`, `microsoft/ResearchStudio`, `vercel-labs/skills`,
`ayghri/i-have-adhd`, …) are installed and kept current through their official
CLIs instead of being copied in — see [EXTERNAL-SKILLS.md](./EXTERNAL-SKILLS.md).

## Update external skills

```sh
./update.sh   # npx -y skills update -g — pulls latest for every installed source
```

## Test

```sh
./tests/install.sh
```
