---
name: repomix-read
description: Read a repository's code structure via repomix instead of reading many files directly. Use when Codex needs to understand, overview, or analyze an entire repo or large subdirectory, especially external repos, unfamiliar codebases, or when a holistic view is needed before diving into specifics. Trigger on requests like "read the repo", "understand this codebase", "give me an overview", "what does this project do", "analyze the code structure", "repomix", or "pack the repo".
---

# Repomix Read

Pack a repository or subdirectory into a single structured file with `repomix`, then read that output to understand the codebase holistically before opening individual files.

## Use This Workflow

1. Confirm the target directory or remote repository from the user's request.
2. Check whether a recent `repomix-output.xml` already exists. If it does and reuse is ambiguous, ask whether to regenerate it.
3. Run `repomix` on the target, scoping includes and ignores to keep the pack readable.
4. Inspect the output summary and file tree first.
5. Read specific `<file path="...">` sections as needed, then answer the user's question.
6. Open source files directly only after the repomix pass identifies the important paths.

## Running Repomix

Use the repo's local command conventions first. If local instructions require a command wrapper, such as `rtk`, keep using it.

```bash
# Pack the current repo into XML
repomix -o repomix-output.xml

# Pack a specific subdirectory
repomix src/engine -o repomix-output.xml

# Include only specific file types
repomix --include "src/**/*.py,src/**/*.rs" -o repomix-output.xml

# Exclude tests, vendored code, or generated dependencies
repomix -i "**/*test*,**/vendor/**,**/node_modules/**" -o repomix-output.xml

# Include recent git history for context
repomix --include-logs --include-logs-count 20 -o repomix-output.xml

# For very large repos, scope to what matters
repomix --include "src/**/*.py" -i "**/*test*,**/__pycache__/**" -o repomix-output.xml
```

Useful flags:

| Flag | Purpose |
| --- | --- |
| `-o <file>` | Output path, defaulting to `repomix-output.xml` |
| `--include <globs>` | Include only matching files, comma-separated |
| `-i, --ignore <globs>` | Add exclusion patterns |
| `--style <type>` | Output format: `xml`, `markdown`, `json`, or `plain` |
| `--include-logs` | Include recent git commit history |
| `--include-logs-count <n>` | Control how many commits are included |
| `--token-count-tree` | Show file tree token counts for sizing |
| `--quiet` | Suppress non-error console output |
| `--remote <url>` | Clone and pack a remote repository directly |

If `repomix` is unavailable, check whether the repo already documents how to run it. Installing it with `npx`, `npm`, or another package manager may require network access and user approval.

## Reading The Output

Start with the beginning of the file to capture metadata, tree, and organization:

```bash
sed -n '1,220p' repomix-output.xml
```

Then search for likely files or symbols before reading chunks:

```bash
rg -n '<file path=|class |def |function |export |fn ' repomix-output.xml
rg -n '<file path="src/main.rs"|<file path="src/app.py"' repomix-output.xml
sed -n '500,900p' repomix-output.xml
```

For large outputs, avoid loading the whole file into context. Use `wc -l`, `rg`, and bounded `sed -n` ranges to navigate.

The XML output usually contains:

1. Summary and metadata, including token counts and generation settings.
2. File tree showing repository structure.
3. File contents under `<file path="...">` tags.

## Analysis Pattern

- Identify the project type, build system, entry points, main packages, and generated or vendored areas.
- Map the top-level architecture before explaining details.
- Cite important paths in the final answer.
- If the user asked for a review or implementation change, switch from holistic reading to direct file inspection and normal editing after the architecture is clear.

## Avoid Repomix When

- The user asks about a specific known file, symbol, failing test, or small change.
- The relevant files are already identified and small enough to inspect directly.
- A generated pack would be much larger than the focused source needed for the task.

## Hygiene

- Treat `repomix-output.xml` as temporary analysis output. Do not commit it.
- Prefer scoped output names, such as `/tmp/repomix-project.xml` or `repomix-src.xml`, when multiple packs may coexist.
- If the pack may include secrets or private large artifacts, tighten ignore patterns before generating it.
