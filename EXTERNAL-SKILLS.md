# External skills & plugins

Third-party skills are **not vendored** under `skills/` — a copy goes stale the
moment upstream changes. Instead they are installed and updated through their
official CLIs. The [`skills` CLI](https://github.com/vercel-labs/skills) records
each skill's source repo in `~/.agents/.skill-lock.json` and pulls the latest on
update, so a single command keeps every source current.

Only skills authored in this repo live under `skills/`:
`fable5`, `repomix-read`, `research-paper-writing`. Everything else comes from
the sources below.

## Keep everything updated

```sh
./update.sh              # thin wrapper around the command below
npx -y skills update -g  # update every globally-installed skill to latest
```

`update -g` walks the lockfile and updates all four sources at once — including
`i-have-adhd`. Run it whenever you want the latest upstream versions.

## Install on a fresh machine

Requires Node (`npx`). All commands install **globally** (`-g`, user-level) so the
skills are available to every project.

### Skills — via the `skills` CLI

| Source | Skills | Install command |
| --- | --- | --- |
| `mattpocock/skills` | codebase-design, diagnosing-bugs, tdd, implement, code-review, domain-modeling, prototype, research, grilling, grill-me, grill-with-docs, handoff, improve-codebase-architecture, resolving-merge-conflicts, ask-matt, teach, triage, wayfinder, to-spec, to-tickets, to-issues, to-prd, review, loop-me, decision-mapping, setup-matt-pocock-skills, writing-great-skills | `npx -y skills add mattpocock/skills -g --all` |
| `microsoft/ResearchStudio` | idea-quality, idea-spark, paper-search, scoop-check, paper2blog, paper2poster, html2pptx, paper2reel, paper2video | `npx -y skills add microsoft/ResearchStudio -g --full-depth --all` |
| `vercel-labs/skills` | find-skills | `npx -y skills add vercel-labs/skills -g -s find-skills -a '*' -y` |
| `ayghri/i-have-adhd` | i-have-adhd | `npx -y skills add ayghri/i-have-adhd -g --all` |

Flags: `-g` global · `--all` = every skill, every agent, no prompts · `-s <name>`
one skill · `-a '*'` all agents · `--full-depth` search nested dirs · `-l` list
without installing · `-y` skip prompts.

Useful:

```sh
npx -y skills list -g            # what's installed
npx -y skills add <repo> -l      # preview a repo's skills without installing
npx -y skills remove <name> -g   # uninstall
```

### i-have-adhd as a Claude Code plugin (alternative)

`i-have-adhd` is also a native Claude Code / Codex plugin. Use this **instead of**
the `skills` CLI row above if you prefer plugin management:

```sh
# Claude Code
claude plugin marketplace add ayghri/i-have-adhd
claude plugin install i-have-adhd@i-have-adhd
claude plugin marketplace update i-have-adhd     # update

# Codex
codex plugin marketplace add ayghri/i-have-adhd --ref main
codex plugin add i-have-adhd@i-have-adhd
```

Activate per session with `/i-have-adhd`; turn it off with "stop adhd mode".
For always-on, add an "Output style" note to `~/.claude/CLAUDE.md`
(see the upstream INSTALL.md).
