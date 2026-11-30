# agent-skills

Portable collection of the AI-agent skills I use across Antigravity, Claude Code, Codex, Gemini CLI, GitHub Copilot, and OpenCode.

## Layout

```text
.
├── skills/                     # Active first-party skills (installed by ./install.sh)
│   ├── anti-defensive-writing/
│   ├── fable5/
│   ├── orchestrator/
│   ├── repomix-read/
│   └── research-paper-writing/
├── archive/                    # Retired first-party skills (NOT on the install path)
│   └── log-session/
├── EXTERNAL-SKILLS.md          # Curated third-party skills managed via `npx skills`
├── install.sh                  # Symlinks skills/* into .agents, Claude Code, and Codex
├── update.sh                   # Updates third-party skills via `npx skills update -g`
└── tests/install.sh            # Sandbox verification suite for install.sh
```

## Active First-Party Skills

- **`anti-defensive-writing`** — Removes unnecessary caveats, hedges, and apology framing while preserving real scope and methodological limits.
- **`fable5`** — Operating discipline for hard, multi-step tasks: decomposition, evidence-based verification, and step-boundary decisions.
- **`orchestrator`** — Lightweight delegation, model-family pairing (GPT / Claude / Gemini), and agent-budget guardrails.
- **`repomix-read`** — Guides agents to inspect whole repositories via `repomix` before diving into individual files.
- **`research-paper-writing`** — Section structure, paragraph flow, and reviewer-facing polish for ML/CV/NLP papers.

## Install

```sh
./install.sh
```

`install.sh` symlinks every directory under `skills/` into:

- `~/.agents/skills` (shared discovery root for Antigravity, Gemini CLI, GitHub Copilot, OpenCode)
- `~/.claude/skills` (Claude Code)
- `~/.codex/skills` (Codex)

It is idempotent, ignores `archive/`, and refuses to replace real (non-symlink) files or directories.

To also mirror real third-party skill directories from `~/.agents/skills` into `~/.claude/skills` and `~/.codex/skills`:

```sh
./install.sh --sync-external
```

## External Skills

Third-party skills (`mattpocock/skills`, `microsoft/ResearchStudio`, `SimpleEnglish`, `STC`, `i-have-adhd`, `find-skills`) are not vendored here — see [EXTERNAL-SKILLS.md](./EXTERNAL-SKILLS.md) for curated install commands and run `./update.sh` to keep them updated.

## Test

```sh
./tests/install.sh
```
