# 1. LaTeX Conventions and Editing Workflow

## 1.1 Project and LaTeX Hygiene

- **Multi-file layout:** Organize manuscripts into clean section files included from `main.tex` (e.g., `sections/01_intro.tex`, `sections/02_prelim.tex`, `sections/03_method.tex`, ...).
- **One sentence per source line:** Break `.tex` prose lines at sentence boundaries for clean git diffs and surgical edits.
- **Method name macro:** Define `\newcommand{\ourmethod}{MethodName\xspace}` (with `\usepackage{xspace}`) and use `\ourmethod` everywhere so renaming requires one edit.
- **Cross-references:** Use `\cref` / `\Cref` consistently (`Table`, never `Tab`). Reference appendix/supplementary sections according to the venue (`App.~\ref{...}` for ICLR/NeurIPS/ICML/TMLR; `Supp.~\ref{...}` for CVPR/ICCV/ECCV).
- **Headings:** Use `\section` and `\subsection` only—no `\subsubsection` and no section containing a single lone `\subsection`. Keep headings in sentence case and <= 6 words. Use `\paragraph{}` for compact topic blocks (e.g., Related Work).
- **Equations:** Use default LaTeX math spacing (avoid manual `\;` or `\,` tweaks). Split long equations cleanly with `aligned`. Avoid `;` inside equations (`|` or `,` instead).
- **Clean repo:** Delete outdated drafts, unused `.tex`/`.bib` files, and old unused figures so collaborators and agents do not edit stale files.
- **Useful standard LaTeX macros:**
  - `\usepackage{microtype}` to reduce widow/hanging lines.
  - Soft link colors (`citecolor=#0071BC`, `linkcolor=#ED1C24`).
  - Author-comment toggle (`\newif\ifcomments ... \commentsfalse` before submission).
  - Compact paragraph title macro (`\renewcommand{\paragraph}[1]{\vspace{1.25mm}\noindent\textbf{#1}}`) and clean table macros (`\tablestyle`, `\shline`, fixed-width `x` columns) when venue policy permits.

## 1.2 Agent Editing Protocol

### Plan First

- Before writing a new section, restructuring a draft, or inserting new experimental results, write a concise plan and clarify open questions first.
- Name planning and review docs by date (e.g., `docs/YYYY-MM-DD-<topic>.md`).

### Show First, Then Apply

- **Do not let an agent silently rewrite paper prose.** Before modifying prose, captions, or tables, show the old text and proposed new text as numbered options and wait for selection/amendments.
- For figures, render prototypes in a separate directory (`figure_prototypes/`), show before/after PNGs or a comparison PDF, and replace paper figures only after explicit approval.
- Give the absolute path of every rendered file. When working over remote control, send rendered PNGs/PDFs directly (e.g., `SendUserFile`) so the user can inspect them visually.

### Surgical Edits

- When updating numbers, change **only** the numbers; keep surrounding phrasing and captions intact unless asked.
- When regenerating a figure, touch **only** the figure file and its generator script.

## 1.3 Git and Overleaf Sync

- **Pull first:** Run `git pull` before reading or editing an Overleaf-synced repository.
- **Separate commits by feature:** Keep unrelated edits (e.g., prose polish vs. figure restyle vs. table update) in separate commits.
- **No AI attribution footers:** Never add `Co-Authored-By:` lines or generated-by badges to commits or PRs.
- **Only commit requested files:** Report any pre-existing uncommitted edits rather than sweeping them into a commit.
- **Overleaf branch merges:** When merging `overleaf-*` branches, show conflicts first and wait for the user's choice before resolving.
- **PDFs in git:** Commit cropped figure PDFs; exclude compiled `main.pdf` unless the project's Overleaf/review setup specifically tracks it.

## 1.4 Build, Page-Limit, and Layout Gates

- **Rebuild after every completed edit** (including subagent edits) in the working tree:
  ```bash
  latexmk -pdf -g -interaction=nonstopmode -halt-on-error main.tex
  ```
  Verify the command exits cleanly and `main.pdf` is updated and nonempty. Report any unresolved build failure.
- **Check page limits automatically:** For a strict $N$-page conference limit, inspect page $N+1$ with `pdftotext -f <N+1> -l <N+1> main.pdf -` to confirm zero body text spills past page $N$.
- **Defer squeezing until the final 24 hours:** Keep the draft uncrowded while writing. In the final pass, make conference submissions fill the exact page limit (not 1 line over or under).
- **No `\vspace` hacks to meet page limits:** Cut words and eliminate widow/hanging lines (last line of a paragraph with 1–3 words, or a single line spilling onto the next page/column) instead of modifying venue style files or adding negative `\vspace`.

## 1.5 Multi-Pass Subagent Review Workflow

Before submission, run clean, fresh-context subagent audits (ideally more than once and across independent passes). Never apply review suggestions blindly; present numbered findings first.

1. **Pass 1 — Packaging and Framing:** Check against `02-paper-structure.md` and `03-introduction-structure.md` (title, 5-sentence abstract, four-stage introduction arc, conflict/resolution, preliminary studies -> method flow, no orphan heuristics, Figure 1 test).
2. **Pass 2 — Front-to-Back Coherence:** Read sequentially from abstract to conclusion to verify smooth section transitions and confirm no forward reference appears without an explicit pointer (*"as we detail in Sec.~X"*).
3. **Pass 3 — Prose and Style:** Check against `04-prose-style.md` (sentence flow, reverse outline, no semicolons/em-dashes/AI clichés, anti-defensive phrasing, term consistency).
4. **Pass 4 — Numbers, Claims, and References:** Cross-check every number in prose against rendered tables, figures, and the appendix (assume tables/figures are ground truth unless asked to audit raw logs). Verify every symbol is defined before first use, every figure/table is referenced, and every BibTeX entry is real and clean.
5. **Pass 5 — Figures and Layout:** Check every figure against `05-figures-and-tables.md` (Helvetica/zero DejaVu, 7.5–9.5 pt printed size, sharp corners, muted palette, `pdfcrop`, 100% PDF zoom, no widow lines or sparse appendix pages).

## 1.6 Submission and Release

- **Venue LLM policy:** Check the venue's LLM-use and disclosure policy before submitting.
- **Abstract sync:** Sync the plain-text abstract on OpenReview and arXiv with the final PDF, stripping all LaTeX commands (`\citet`, `\emph`, `\ourmethod`).
- **Source cleanup for arXiv:** Set `\commentsfalse`, remove all author LaTeX comments, and delete unused files before uploading source to arXiv. Note the accepted venue in the arXiv comments field after acceptance.
- **Code release README:** Include paper title, authors, institutions, arXiv link, clickable paper/project links, runnable core commands, license, acknowledgements, and BibTeX citation.
