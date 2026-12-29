# External Skills

Third-party skills are **not vendored** under `skills/` so they don't go stale.
Instead, they are installed and updated through the [`skills` CLI](https://github.com/vercel-labs/skills), which tracks each skill's source repo in `~/.agents/.skill-lock.json`.

Only first-party skills authored/maintained here live under `skills/`:
`anti-defensive-writing`, `paper-writing-guidelines`, `papervizagent`, and `research-paper-writing` (retired skills live under `archive/`).

## Keep Everything Updated

```sh
./update.sh              # runs: npx -y skills update -g
./install.sh --sync-external
```

## Curated Install on a Fresh Machine

Requires Node (`npx`). All commands install **globally** (`-g`) across agents (`-a '*'`).

| Source | Kept Skills | Install Command |
| --- | --- | --- |
| `mattpocock/skills` | `code-review`, `codebase-design`, `diagnosing-bugs`, `grill-me`, `grilling`, `handoff`, `prototype`, `research`, `resolving-merge-conflicts`, `tdd`, `writing-great-skills` | `npx -y skills add mattpocock/skills -g -a '*' -y -s code-review -s codebase-design -s diagnosing-bugs -s grill-me -s grilling -s handoff -s prototype -s research -s resolving-merge-conflicts -s tdd -s writing-great-skills` |
| `microsoft/ResearchStudio` | `paper-search`, `scoop-check`, `idea-spark`, `idea-quality`, `paper2blog` | `npx -y skills add microsoft/ResearchStudio -g --full-depth -a '*' -y -s paper-search -s scoop-check -s idea-spark -s idea-quality -s paper2blog` |
| `AminBlg/SimpleEnglish` | `simple-english` | `npx -y skills add AminBlg/SimpleEnglish -g -a '*' -y -s simple-english` |
| `daimonia-ai/STC-Simplified-Technical-Chinese` | `stc` | `npx -y skills add daimonia-ai/STC-Simplified-Technical-Chinese -g -a '*' -y` |
| `ayghri/i-have-adhd` | `i-have-adhd` | `npx -y skills add ayghri/i-have-adhd -g -a '*' -y` |
| `vercel-labs/skills` | `find-skills` | `npx -y skills add vercel-labs/skills -g -a '*' -y -s find-skills` |
| `uditgoenka/autoresearch` | `autoresearch` | `npx -y skills add uditgoenka/autoresearch -g -a '*' -y -s autoresearch` |

After installing external skills, run `./install.sh --sync-external` to ensure every skill in `~/.agents/skills` is linked into both `~/.claude/skills` and `~/.codex/skills`.

## Archived / Optional External Skills

These third-party skills were previously installed locally and have been moved out of active agent paths (archived locally in `~/.agents/skills-archive/`). Reinstall any of them on demand with `-s <name>`:

- **`mattpocock/skills` (issue-tracker / extra workflow):** `ask-matt`, `domain-modeling`, `grill-with-docs`, `implement`, `improve-codebase-architecture`, `loop-me`, `setup-matt-pocock-skills`, `teach`, `to-spec`, `to-tickets`, `triage`, `wayfinder`
- **`microsoft/ResearchStudio` (paper-to-media pipeline):** `paper2poster`, `html2pptx`, `paper2video`, `paper2reel`
- **Superseded upstream (do not reinstall):** `review` (→ `code-review`), `to-prd` (→ `to-spec`), `to-issues` (→ `to-tickets`), `decision-mapping` (→ `wayfinder`)

## Useful `skills` CLI Commands

```sh
npx -y skills list -g            # list globally installed skills
npx -y skills add <repo> -l      # preview a repo's skills without installing
npx -y skills remove <name> -g   # uninstall a skill
```
