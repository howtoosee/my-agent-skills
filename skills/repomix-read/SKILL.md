---
name: repomix-read
description: "Read a repository's code structure via repomix instead of reading files directly. Use when the user asks to understand, overview, or read an entire repo or subdirectory — especially external repos, unfamiliar codebases, or when a holistic view is needed before diving into specifics. Trigger phrases: 'read the repo', 'understand this codebase', 'give me an overview', 'what does this project do', 'analyze the code structure', 'repomix', 'pack the repo'."
---

# Repomix Read

Pack a repository (or subdirectory) into a single XML file with `repomix`, then read the structured output to understand the codebase holistically before diving into individual files.

## When to use

- User asks to understand, overview, or read an entire repository or large subdirectory
- Exploring an unfamiliar codebase for the first time
- User explicitly mentions repomix or asks to pack a repo
- Need a holistic view of code structure, file tree, and cross-file relationships
- Analyzing external or third-party repositories

## When NOT to use

- User asks about a specific file or function (use Read directly)
- Making targeted edits to known files
- The repo is already well-understood from prior context

## Workflow

### Step 1: Run repomix

Run repomix on the target directory. Choose flags based on the situation:

```bash
# Default — pack current repo into XML
repomix -o repomix-output.xml

# Pack a specific subdirectory
repomix src/engine -o repomix-output.xml

# Include only specific file types
repomix --include "src/**/*.py,src/**/*.rs" -o repomix-output.xml

# Exclude test/vendor files for a cleaner view
repomix -i "**/*test*,**/vendor/**,**/node_modules/**" -o repomix-output.xml

# Include recent git history for context
repomix --include-logs --include-logs-count 20 -o repomix-output.xml

# For very large repos, scope to what matters
repomix --include "src/**/*.py" -i "**/*test*,**/__pycache__/**" -o repomix-output.xml
```

**Key flags:**
| Flag | Purpose |
|------|---------|
| `-o <file>` | Output path (default: `repomix-output.xml`) |
| `--include <globs>` | Only include matching files (comma-separated) |
| `-i, --ignore <globs>` | Additional exclusion patterns |
| `--style <type>` | Output format: `xml` (default), `markdown`, `json`, `plain` |
| `--include-logs` | Add recent git commit history |
| `--token-count-tree` | Show file tree with token counts (useful for sizing) |
| `--quiet` | Suppress console output except errors |

### Step 2: Read the output

Read the generated XML file. For large outputs, read in chunks:

```
# Read the file tree and summary first (usually in the first ~200 lines)
Read repomix-output.xml with limit=200

# Then read specific sections as needed
Read repomix-output.xml with offset=<N> limit=500
```

The XML output is structured as:
1. **File tree** — directory structure overview
2. **File contents** — each file wrapped in `<file path="...">` tags
3. **Metadata** — token counts, file counts, etc.

### Step 3: Analyze and respond

After reading the repomix output:
- Summarize the project structure and architecture
- Identify key entry points, modules, and patterns
- Answer the user's specific questions about the codebase
- If the user needs to go deeper on specific files, use Read on those files directly

## Tips

- **Token budget**: Check output size before reading. If `repomix-output.xml` is very large (>10K lines), use `--include` to scope down or read the file tree first to decide what to focus on.
- **Cleanup**: The output file can be large. Don't commit it — it's typically in `.gitignore` or should be.
- **Existing output**: If `repomix-output.xml` already exists and is recent, ask the user whether to regenerate or reuse it.
- **Remote repos**: repomix supports `--remote <url>` to clone and pack a remote repo directly.
