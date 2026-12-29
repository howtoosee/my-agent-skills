# 6. Paper Writing Checklists

Use these checklists as hard gates at each stage of a paper.

## 6.1 Pre-Draft / Packaging Gate

- [ ] **Title litmus test:** Names the conceptual shift or broken trade-off (not "Making X Faster/Smaller").
- [ ] **Abstract arc:** 5 sentences (bottleneck -> tension -> insight -> method -> proof), under 18 lines single-column, no symbols or table refs.
- [ ] **Preliminary studies before method:** Section 2 defines the ideal objective and 1–2 empirical diagnostics that establish explicit Requirements (`R1`, `R2`, ...).
- [ ] **No orphan heuristics:** Every component and hyperparameter in Section 3 traces 1-to-1 back to a requirement or diagnostic in Section 2.
- [ ] **Constraint as a feature:** Simplicity, low compute, or drop-in compatibility is framed as a real-world regime advantage, not an apology.
- [ ] **Figure 1 test:** Reading only the Title, Abstract, and Figure 1 lets a reviewer state the core insight in one sentence.

## 6.2 Section Writing Gate

- [ ] **Reverse outline:** Reading only the first sentence of each paragraph tells the full story of the section.
- [ ] **Sentence flow:** Each sentence connects to the previous one (known -> new, repeated key noun or `this + noun`, no bare `this`).
- [ ] **Idea density:** Each sentence has 1–2 ideas (split at 3); average 15–25 words; paragraphs are 5–8 lines single-column (<= 14 double-column).
- [ ] **Banned patterns removed:** Zero semicolons (`;`), zero em-dashes (`---`), zero trailing `, -ing` idea add-ons, zero contractions, zero `\texttt{}` on model/method/benchmark names.
- [ ] **No AI hype or filler:** Removed `novel`, `crucial`, `seamlessly`, `delve`, `underscore`, `leverage`, `paradigm`, `state-of-the-art`, `Moreover`, `Furthermore`, `Additionally`, `Notably`.
- [ ] **Anti-defensive check:** No `"Note that"`, no denials of unmade claims, <= 1 hedge per sentence, real limitations stated once in Limitations / Discussion.
- [ ] **Equations and bounds:** One sentence before each equation stating why it is needed; one sentence after explaining its intuition and meaning; default math spacing (no manual `\;`/`\,`).
- [ ] **Numbers and units:** 2 decimals for main results, 1 decimal for secondary deltas/rates, 3+ only when 2 hides the result; `%` (relative) never mixed with `pp` (percentage-point difference); 1–2 numbers per claim; matches tables.
- [ ] **LaTeX hygiene:** One sentence per source line; `\ourmethod` macro used everywhere; `\cref`/`\Cref` used consistently; no `\subsubsection` or lone `\subsection`.

## 6.3 Figure and Table Gate

- [ ] **Standalone clarity:** Core claims are clear from figures, tables, and captions alone.
- [ ] **Font check:** Helvetica / Nimbus Sans (Arial metrics) in all plots and diagrams; `pdffonts <fig>.pdf` confirms **zero DejaVu** and zero serif fonts.
- [ ] **Printed text size:** 7.5–9.5 pt at printed width, verified at **100% zoom** in the compiled PDF.
- [ ] **Vector + crop:** Exported as vector PDF (no rasterized plots/diagrams) and cropped tight with `pdfcrop` (zero surrounding margins).
- [ ] **Diagram spec:** Sharp corners (`r=0`), pure black text/borders/arrows, zero bold, zero ALL-CAPS, sentence case, thin scaled line widths (`0.45 pt` boxes, `0.50 pt` arrows), no pill badges, no nested white panels, 4-family muted palette + at most 1 dark blue key box.
- [ ] **Method diagrams:** Generated via PaperVizAgent 3-option comparison (or clean vector code/PPT, never TikZ by default) and visually inspected as PNG before applying.
- [ ] **Plots:** Landscape aspect ratio, manual round y-axis ticks, faint dashed grid, sharp bar corners, consistent highlight band for `\ourmethod`, matched plot-grid dimensions for paired subfigures, single stated seed set.
- [ ] **Tables:** Zero vertical lines, equal-width numeric columns, centered headers, bold only the best result per column, no side-by-side distinct floats.
- [ ] **Captions & placement:** Detailed captions (what, conditions, how to read) in `\footnotesize`/`\small`, within half a page of first reference, referenced in running text with specific takeaway and panel letter.

## 6.4 Multi-Pass Pre-Submission Audit

- [ ] **Coherence pass:** Fresh subagent read front-to-back; zero unexplained forward references.
- [ ] **Number consistency pass:** Every number in abstract, main text, captions, and appendix matches rendered tables and figures.
- [ ] **Symbol & reference pass:** Every symbol defined before first use; every figure/table/appendix section referenced; zero broken `\ref`/`\cref` or `??`.
- [ ] **Citation pass:** Every BibTeX entry verified as a real paper; published versions used over arXiv; clean standardized venue names; zero duplicates; correct `\citet` vs. `\citep`; chronological multi-citations.
- [ ] **Appendix pass:** Same writing/figure quality as main body; no sparse single-figure pages; TOC added if > 5 pages; all main-text appendix pointers exist.

## 6.5 Final Submission Gate

- [ ] **Clean build:** `latexmk -pdf -g -interaction=nonstopmode -halt-on-error main.tex` succeeds with updated `main.pdf`.
- [ ] **Page limit:** Main body fills the exact page limit (`pdftotext -f <N+1> -l <N+1> main.pdf -` confirms zero body spill); zero widow/hanging lines; no venue-violating `\vspace` hacks.
- [ ] **Source & metadata:** `\commentsfalse` set, author comments and unused files removed, OpenReview/arXiv plain-text abstract matches final PDF with LaTeX commands stripped, venue LLM policy checked.
- [ ] **Git hygiene:** Separate commits by feature, no AI `Co-Authored-By:` footers, only intended files committed.
