---
name: papervizagent
description: >-
  Generate and iteratively refine publication-quality academic diagrams and statistical
  plots using the PaperVizAgent (PaperBanana) multi-agent pipeline (Planner, Stylist,
  Visualizer, Critic) powered by agy and its built-in image-generator (Nano Banana).
  Use when the user asks to generate a paper figure, methodology diagram, architecture
  illustration, statistical plot, or run PaperVizAgent / PaperBanana.
---

# PaperVizAgent (PaperBanana) for agy

This skill runs the **PaperVizAgent** (formerly PaperBanana) workflow directly inside `agy` with no external Gemini API key required. Mode 1 uses the bundled `style_guides/` directory relative to this skill (`skills/papervizagent/style_guides/` relative to `install.sh`). Mode 2 uses a sibling `../papervizagent` checkout relative to `install.sh` (or `PAPERVIZAGENT_DIR` if overridden).

## Choose Execution Mode

1. **Native `agy` Pipeline (Default, Recommended)**: Execute the Planner -> Stylist -> Visualizer -> Critic loop directly in this `agy` session using `image-generator` (for diagrams) or `matplotlib` (for statistical plots), and `read_file` for visual critique.
2. **Streamlit Demo / Batch CLI**: Launch the PaperVizAgent app backed by `agy -p` (configured in `configs/model_config.yaml` inside `../papervizagent` relative to `install.sh`, or `$PAPERVIZAGENT_DIR`).

---

## Mode 1: Native `agy` Pipeline

### Inputs to Gather
Before starting, identify:
- **Task type**: `diagram` (methodology/architecture figure) or `plot` (statistical chart from real data).
- **Source content**: Methodology section text (or `.tex` / `.md` file paths) for diagrams, or raw numerical data for plots.
- **Visual intent / caption**: The target figure caption and what the figure must communicate.
- **Output path & aspect ratio**: Where to save the final image (default: workspace `pic/` or user-specified path) and aspect ratio (e.g., `16:9`, `21:9`, `3:2`, `1:1`).
- **Max critic rounds**: Default `2` (up to `3`).

### Step 1: Planner
Draft a detailed, unambiguous visual specification of the figure:
- **For diagrams**: Explicitly specify every module, container, input/output, arrow direction, line style (solid forward flow vs. dashed auxiliary/gradient flow), math symbols, and layout flow (typically left-to-right). Do **not** include the figure title or caption text inside the image.
- **For plots**: Explicitly map every variable to visual channels (x, y, hue, marker), enumerate all real data points to plot, and specify exact HEX colors, font sizes, line widths, grid style, and legend placement.

### Step 2: Stylist
Read the bundled NeurIPS 2025 style guide (relative to this skill directory; `skills/papervizagent/style_guides/` relative to `install.sh`) before finalizing the specification:
- Diagrams: [style_guides/neurips2025_diagram_style_guide.md](style_guides/neurips2025_diagram_style_guide.md)
- Plots: [style_guides/neurips2025_plot_style_guide.md](style_guides/neurips2025_plot_style_guide.md)

Refine the Planner specification to apply the style guide:
- Preserve all semantic content, logic, and technical icons (e.g., snowflake = frozen, flame = trainable).
- Use white background with soft desaturated pastel zones (`10-15%` opacity), rounded rectangles for process nodes, sans-serif labels, and italic serif math variables.
- Avoid clutter, harsh saturated backgrounds, and drop shadows.

### Step 3: Visualizer
- **Diagrams (default)**: Invoke the `image-generator` subagent (`TypeName: "image-generator"`, `Role: "Diagram Visualizer"`) with the polished specification, target aspect ratio, and explicit instructions to produce a clean white-background publication-style diagram with zero figure title text and crisp, spelled-correctly labels.
- **Diagrams (vector/code option)** or **Statistical Plots**: Write a Python script using `matplotlib` (or SVG) and execute it with:
  ```bash
  conda run -n papervizagent python <script.py>
  ```
  Save high-resolution output (`dpi=300`, `bbox_inches="tight"`).

### Step 4: Critic Loop (1 to 3 Rounds)
After each render:
1. Inspect the generated image using `read_file` (use `ImageOptions: {MediaResolution: "high"}`).
2. Check against the source methodology/data, caption, and NeurIPS 2025 style guide:
   - **Faithfulness**: Are all modules, connections, equations, and numbers accurate?
   - **Readability**: Are there spelling errors, garbled text, overlapping labels, or clipped elements?
   - **Aesthetics**: Is the layout balanced, clean, and consistent with publication standards?
3. If issues exist and rounds remain:
   - Write concrete critic suggestions and a revised specification.
   - Re-run Step 3 (for `image-generator`, either pass the previous image path for targeted editing or regenerate from the revised specification; for `matplotlib`, update the script and re-run).
4. Stop early when no changes are needed.

### Step 5: Deliver Output
- Copy the final approved image to the user's target path.
- Report the saved file path (clickable `file://` link) and summarize the refinements made across critic rounds.

---

## Mode 2: Standalone PaperVizAgent App / CLI (via `agy -p`)

Run PaperVizAgent from a sibling `../papervizagent` checkout relative to `install.sh` (the `agent-skills` root), or set `PAPERVIZAGENT_DIR` to point to another checkout. When configured to route Gemini calls through `agy -p`, no `GOOGLE_API_KEY` or GCP ADC is needed.

- **Configuration**: `configs/model_config.yaml` inside `${PAPERVIZAGENT_DIR:-../papervizagent}`
  - `defaults.model_name: "agy:gemini-4-neon-medium"`
  - `defaults.image_model_name: "agy:image"`
- **Launch Streamlit Demo** (run from the `agent-skills` root containing `install.sh`):
  ```bash
  cd "${PAPERVIZAGENT_DIR:-../papervizagent}"
  conda run -n papervizagent streamlit run demo.py
  ```
- **Run CLI** (run from the `agent-skills` root containing `install.sh`):
  ```bash
  cd "${PAPERVIZAGENT_DIR:-../papervizagent}"
  conda run -n papervizagent python main.py --task_name diagram --exp_mode demo_full --retrieval_setting none
  ```
- **Override model**: Pass `--model_name agy:gemini-4-neon-high` or set `AGY_MODEL=gemini-4-neon-high`.
