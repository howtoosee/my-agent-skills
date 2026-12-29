# 5. Figures and Tables

> **Core Principle:** A reader should understand the paper's core claims and conclusions just by scanning the key figures, tables, and their captions—without reading the body text.

## 5.1 Universal Typography and Export Rules

These rules apply to **all** figures (both data plots and method diagrams):

- **Font family:** Use **Helvetica** (or metric-compatible **Nimbus Sans** / **Arial**) for all text in every figure, including method diagrams, flowcharts, plots, legends, and axis labels. Never use serif fonts (e.g., Times New Roman) in figures.
- **Zero DejaVu fallback:** Normalize fonts on export (e.g., via `pdftocairo`) and run `pdffonts <figure>.pdf` to confirm **zero DejaVu** fonts remain.
- **Printed text size:** Draw every figure at its exact printed width (`\linewidth` or `\columnwidth`) so printed text lands at **7.5–9.5 pt**—close to the caption size, never much smaller.
  - Formula when drawing on a wider canvas: `canvas_pt = printed_pt * (canvas_width_in / printed_width_in)`.
  - Always check final text legibility in the compiled PDF at **100% zoom**.
- **Vector-only output:** Export all plots and diagrams as **vector PDF** (no embedded raster images; PNG/JPG is allowed only for photos, dataset samples, and generated visual outputs).
- **Tight cropping:** Crop all surrounding whitespace before inserting into LaTeX (`bbox_inches="tight"` in matplotlib, and **`pdfcrop`** on every diagram/plot PDF so zero margins remain).
- **Visual inspection gate:** Render every figure to PNG and inspect it before showing or applying. Fix every text overlap, overflow, clipped label, or misaligned icon.

## 5.2 Method Diagrams (`STYLE_SPEC` + Anti-AI-Look Rules)

Avoid the typical "AI-generated HTML/slide" look (rounded pills, shadows, bold ALL-CAPS headers, gray text, gray curved arrows, nested white cards).

### Content and Layout

- **One simple figure for the core idea:** Figure 1 / the main method figure should show only the key mechanism. Move full multi-stage pipelines with every sub-module to a later figure or the appendix.
- **Side-by-side comparison:** When helpful, contrast prior work vs. `\ourmethod` side by side with concrete numbers or costs.
- **Short labels:** Keep box text to 2–6 words, not full sentences. Size boxes tightly around text so at least horizontal or vertical margins stay compact.
- **Compact density:** Keep little empty space, consistent gaps, and short arrows (~0.3 in) that span the gap cleanly. If large white gaps remain, shrink the figure size.

### Exact Visual Specification

1. **No bold anywhere** in diagrams (`fontweight="bold"` is forbidden). **No ALL-CAPS.** Use sentence case for all labels (keep proper names and math symbols in their exact case).
2. **Pure black foreground:** Text, arrows, and box borders must be pure black (`#000000`). Never use gray or slate for primary text or lines.
3. **Sharp square corners (`r = 0`):** Use `r = 0` on all boxes, connectors, and group backgrounds. No rounded rectangles, no shadows, no 3D cuboids.
4. **Scaled thin line widths:** Set line widths from printed size (`canvas_lw = printed_pt * W / printed_W`):
   - Box borders: `0.45 pt`
   - Small token/data cells: `0.30 pt`
   - Arrows: `0.50 pt` (thin, pure black, borderless, sharp arrowheads)
   - Dashed guide lines: `0.40 pt`
   - Emphasis frames: up to `0.80 pt`
5. **Group backgrounds:** Use flat filled rectangles with sharp corners, **no outline**, and **no dashes**. Do not nest white stage panels inside groups; place group titles directly on the background as plain black text. Replace unnecessary dividing lines with colored blocks or white gaps.
6. **No badges or pills:** Turn badge text into plain black text, or place a cost/metric inside its owning box.
7. **Restricted 4-family muted palette + 1 dark key box:** One meaning per color across the entire paper:
   - **Cool grey** (`bg #F1F3F5`, `box #E3E7EB`): neutral container, inputs, and outputs.
   - **Soft teal** (`bg #EAF2F0`, `box #D5E6E2`): prompt, guidance, or auxiliary data.
   - **Muted rose** (`bg #FAF0F1`, `box #F3DDDF`): prior work, costly path, or the bottleneck.
   - **Blue** (light blue `bg` and box): `\ourmethod`.
   - **At most ONE dark blue key box** (dark blue fill, pure white text) per figure for the core new step.
   - Do **not** use grey-yellow, dark pink, or lavender/violet fills. (Light orange paired with soft teal is allowed only for small token/data cells encoding two distinct data types.)
8. **Icons:** Keep icons only when they carry meaning; remove decorative icons that repeat the label. Use one-color slate line art (exceptions: orange filled flame, red warning triangle). Inside wide boxes, place icon left and text right, centered as a group.
9. **Legends:** Omit legend strips when labels already explain the elements. When needed, use a single line of `icon + plain text` (matching the exact shape and fill in the figure), with no boxed swatch container.

### Method Diagram Creation Workflow

- **Do not use TikZ by default.** Prefer PaperVizAgent, matplotlib/SVG, HTML -> Chrome print-to-PDF (vector only), or PowerPoint/Keynote exported to PDF + `pdfcrop`.
- **PaperVizAgent 3-option workflow for new method diagrams:**
  1. Spawn subagents to design **3 distinct options** for each method diagram.
  2. Describe the *purpose and message* of the diagram; do not feed them old implementation code.
  3. Enforce the typography, sharp-corner, muted-palette, and zero-bold rules above.
  4. Render all 3 options into a single PDF (one option per page) for selection before polishing.
- **Prototyping discipline:** Place prototypes in a separate folder (e.g., `figure_prototypes/<figure>/`). Overwrite a paper figure only after explicit approval, and keep the existing PDF filename so `\includegraphics` stays unchanged.

## 5.3 Data Plots (matplotlib)

- **Reuse existing style:** Reuse the paper's existing plotting code and style across all figures. Never invent a second plot style mid-paper.
- **Aspect ratio and alignment:**
  - Make line and scatter plots slightly wider than tall (**landscape rectangle**); avoid squares and portrait shapes.
  - Retain the original aspect ratio of each subfigure.
  - For paired side-by-side subfigures (e.g., Fig. 2a and 2b), match the exact plot-grid height and width (excluding titles, axes, and ticks).
- **Axes, ticks, and grids:**
  - Manually set y-axis ticks to clean round numbers (e.g., `30, 50, 70` or `7.5, 8.0, 8.5`). Never accept auto-generated ugly ticks (`30.3, 71.1`).
  - Add faint dashed background grid lines for readability.
- **Bars, highlights, and heatmaps:**
  - Use sharp rectangular bars (no rounded corners).
  - Highlight `\ourmethod` consistently across result figures (e.g., keep a light background band over the bars representing `\ourmethod`).
  - Use colorblind-safe palettes (e.g., blue-orange for heatmaps; never red-green).
- **Data integrity:** Use one stated seed set for every arm in a figure or table. If underlying data mixes seed sets across arms, flag it before plotting.

## 5.4 Tables

- **No vertical lines.** Use clean horizontal rules only (`booktabs` or `\shline`).
- **Spacing and alignment:** Give rows adequate vertical breathing room (do not squeeze). Use equal-width numeric columns with centered headers above the numbers.
- **Highlighting:** Bold **only** the best result in each column. Do not bold whole rows or column headers.
- **Clean headers:** Flatten and unify multi-subset benchmark headers cleanly (e.g., `MME^C`, `MME^P`).
- **Balance:** Keep a natural mix of tables and figures—do not convert all tables into figures or vice versa.
- **No side-by-side distinct floats:** Do not place two truly separate tables or figures (with different `\label`s) side by side.

## 5.5 Captions

- **Detailed captions for core results:** Never write a one-line caption for a main figure or table. State: (1) what is shown, (2) under what conditions, and (3) how to read it / the main takeaway. Exclude notes about source files or scripts.
- **Font size:** Set captions 1–2 sizes smaller than body text (e.g., `\captionsetup{font=footnotesize}` or `font=small`, if venue rules allow) so captions separate visually from body text.
- **Placement and spacing:** Place captions below figures (and below tables unless the venue requires top captions). Verify figure-to-caption and caption-to-text spacing in the compiled PDF.

## 5.6 Page Layout, Variety, and Cross-Referencing

- **Full width for core figures:** Give key figures full width (`figure*` in two-column venues). Do not crowd a main figure next to an unrelated ablation. Reserve two-per-row sharing for secondary ablations or analyses.
- **Proximity:** Place each figure/table within **half a page** of its first reference (except early framing figures like Figure 1/2).
- **Visual rhythm:** Mix figure types (diagrams, line plots, bar charts, heatmaps, qualitative examples) and interleave figures with tables. Avoid two consecutive pages without any figure or table.
- **Side-by-side symmetry:** Center the gap between subfigures on the page (do not let y-axis labels push the pair right). Vertically align subfigure centers of gravity and caption first lines, with similar caption line counts.
- **In-text references:**
  - Reference every figure and table in the same section, before or near where it appears, using `\cref` / `\Cref` (point to the specific panel, e.g., `\Cref{fig:x}b`, when only one panel supports the claim).
  - Put the reference in the sentence whose claim it supports, usually in parentheses at the end: `... (\Cref{tab:x}).`
  - State what the reader should observe—never write a bare *"see \Cref{...}"*.
