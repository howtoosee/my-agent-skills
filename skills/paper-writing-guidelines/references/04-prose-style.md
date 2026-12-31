# 4. Prose Style

This guide governs all prose in standalone conference and journal papers: abstract, main text, captions, and appendix.

## 4.1 Three Core Sentence Rules

1. **Each sentence follows from the previous one.** Start with known context and end with new information.
2. **Each sentence carries one idea, or two linked ideas** (such as a claim and its cause, or a result and its reference).
3. **Each sentence gives just enough detail.** State what the reader needs at that point; leave remaining values to the table, caption, or later section.

## 4.2 Sentence Craft

- **Length:** Aim for 15–25 words on average, mixing short and medium sentences for rhythm. Longer sentences are acceptable only for formal definitions, conditions, or citation lists.
- **Variety:** Vary sentence structure across consecutive sentences. At most two consecutive sentences may share the same syntactic pattern or opening structure (e.g., plain Subject--Verb--Object, repeated prepositional openers, or repeated `"It ..."` / `"This [noun] ..."` leads). Mix simple declaratives with fronted conditions, contrasts, cause-effect clauses, or appositives so one-idea sentences stay direct without sounding flat or mechanical.
- **Split a sentence when it contains:**
  - a finding, its cause, and its consequence in one clause;
  - a trailing `, -ing` participial clause that adds a new idea (*", reducing ..."*, *", confirming ..."*, *", highlighting ..."*);
  - `while` or `whereas` joining two points that are not a true contrast;
  - a second set of parentheses.
- **Cut unnecessary words:** Tighten phrasing without losing meaning (*"X is a method that does ..."* -> *"X does ..."*; *"in order to"* -> *"to"*).
- **Link by meaning:** Repeat the key noun or use `this` + noun (*"this bias"*, *"this cost"*). Never use bare `this` as a subject. Use `therefore`, `however`, or `in contrast` only when that logical relation is real.
- **Voice and tense:**
  - Use active voice. First-person plural (`we`, `our`) is standard for conference and journal papers; keep it natural and direct.
  - Use consistent simple present tense for methods, definitions, and what tables or figures show. Use past tense for completed experimental actions (and optionally in Related Work).
  - Do not use contractions (`isn't` -> `is not`, `don't` -> `do not`).

## 4.3 Punctuation and Formatting

- **No semicolons (`;`) in prose.** Split into two sentences instead. In equations, prefer `|` or `,` over `;`.
- **No em-dashes (`---`) in prose.** Split the sentence or use commas/colons. Prioritize `:` over `-` and `.` in structured labels; use at most a single dash in captions when needed.
- **Colons and parentheses:** Use `:` before a list, explanation, or equation. Use parentheses only for a value, unit, abbreviation, or cross-reference.
- **Capitalization:** Use sentence case everywhere except sentence starts, paper titles, and proper nouns. Do not capitalize after `:`, after `-`, in list items, in table headers, or in figure labels.
- **Bold text:** Use bold sparingly. Never bold whole sentences or multiple phrases in one paragraph.
- **No `\texttt{}` for names:** Do not wrap method names, model names, benchmark names, or HuggingFace IDs in `\texttt{}` unless a specific exception is explicitly decided for that paper.
- **Consistency:** Pick one spelling and formatting convention and keep it across the whole paper (`pretraining` vs. `pre-training`, `GPT-4` vs. `GPT 4`, math mode vs. plain text for numbers, italic vs. upright `e.g.,`).
- **Abbreviations and Latinisms:** Spell out every abbreviation at first use (unless it is a cited method name). Use `e.g.,` (for example) and `i.e.,` (that is) accurately, always with periods and a trailing comma.

## 4.4 Paragraphs

- **One point per paragraph:** The first sentence states the point. Reading only the first sentence of each paragraph should tell the story of the section (reverse-outline test).
- **Standard internal order:** Claim -> mechanism or comparison -> evidence -> meaning. Drop any step that adds nothing.
- **Length:** Target 5–8 lines in single-column format (<= 14 lines in double-column, excluding citations), roughly 4–6 sentences. Merge paragraphs shorter than 3 lines; split when the question changes.
- **Openers:** Do not open a paragraph with a citation or with `Table X shows` / `\Cref{...} shows`.
- **Lists:** Use a bulleted or numbered list only for 3 or more parallel items.

## 4.5 Words to Prefer and Words to Avoid

- **Prefer plain verbs:** `use`, `show`, `reduce`, `keep`, `need`, `compute`, `measure`.
- **Avoid AI clichés and inflated verbs:** `delve`, `underscore`, `leverage`, `harness`, `unlock`, `exploit`, `surface` (as verb), `paradigm`, `widely adopted`.
- **Avoid hype and praise adjectives:** `novel`, `powerful`, `remarkable`, `rigorous`, `crucial`, `great`, `seamlessly`, `state-of-the-art`. Use `significant` only for statistical tests, and `substantial` only with a nearby number.
- **Avoid filler transitions:** `Moreover`, `Furthermore`, `Additionally`, `Notably`, `Crucially`.
- **Avoid unsupported consensus claims:** Never write *"it is commonly assumed"* or *"widely believed"* without a citation.
- **Limit noun stacks:** Keep consecutive nouns to at most 3 (*"calibration of the activation threshold"*, not *"online activation threshold rate calibration"*).
- **Terminology discipline:** Use one term per concept across the entire paper. Prefer `performance` over `quality`. Define a per-paper term table if concepts risk drifting across sections.

## 4.6 Anti-Defensive Writing

- **Delete throat-clearing:** Remove `"Note that"`, `"It is important to note that"`, and `"It is worth mentioning that"`.
- **Do not deny claims the text never made.**
- **Frame constraints positively:** State scope and regime advantages directly rather than apologizing for what the method does not do.
- **Use at most one hedge per sentence.** Do not stack hedges (*"may potentially suggest"* -> *"suggests"*).
- **State limitations once:** Put real limitations in the Limitations / Discussion section, not as repeated caveats after every result.

## 4.7 Methods, Equations, and Theory

- Define every symbol before or directly after its first use.
- **Before** each definition, theorem, or equation, write one sentence explaining why the reader needs it.
- **After** each equation or theoretical bound, write one sentence explaining its intuition and practical meaning in plain words.
- Describe algorithms in execution order.
- Never alter formal mathematical statements when editing surrounding prose.

## 4.8 Results, Numbers, and Precision

### Decimal Precision Policy

| Category | Precision | Examples |
| :--- | :--- | :--- |
| **Main results** | **2 decimals** | Accuracy, F1, Rel.%, CHAIR, correlations, divergences, speedups, wall-clock time |
| **Secondary values** | **1 decimal** | Percentage changes, t-scores, matched temperatures, activation rates, ms/token, latency std, raw MME scores |
| **Small-magnitude values** | **3+ decimals** | Only when 2 decimals would hide the result (e.g., TTFT in seconds, small thresholds, small GB/FLOPs, TV `0.9998`) |

Match the rounding in prose to the rounding in the corresponding table.

### Reporting Results in Prose

- **Lead with the result:** State the main finding first, then the reference and citation/table pointer.
- **Limit numbers per claim:** Report 1–2 numbers per claim (e.g., main result and closest baseline or delta). Omit `$\pm$` standard deviations in running text unless essential; keep them in tables.
- **Absolute then delta (or relative difference with explicit reference):**
  - Absolute + delta format: `7.41 ($-0.84$ pp)` — always include the unit `pp`.
  - Relative-difference format: *"reduces selection time by 80.0% relative to PRISM"*.
- **Never mix `%` and `pp`:** Use `%` strictly for relative change and `pp` strictly for percentage-point differences between two percentages.
- **State scope inside the claim:** Specify model, dataset, and budget where relevant.
- **Match verb strength to evidence:** Use `shows` for an observation, `suggests` for an interpretation, and `proves` only for a formal derivation. Put exceptions right next to the claim they limit.
- **Consistency boundary:** Numbers in rendered text must be consistent with rendered tables, figures, and the appendix. Do not flag discrepancies against non-visible local CSV/JSON logs unless explicitly asked to audit against raw data. If a quantifier is overly strict, relax the quantifier rather than inventing data.

## 4.9 Citations and Bibliography

- **Precision and verification:** Every citation must be relevant and verified as a real paper with exact title, authors, and year. Never trust unverified LLM-generated BibTeX.
- **Healthy density:** Aim for thorough, balanced coverage (typically 60+ references, or 90+ on mainstream topics).
- **Correct `\citet` vs. `\citep`:**
  - Use `\citep{...}` when removing the citation leaves a grammatically complete sentence.
  - Use `\citet{...}` when the citation acts as a sentence subject or object.
- **Formatting in text:** Always leave a space before a citation. Order multiple citations chronologically (`A et al., 2023; B et al., 2025`).
- **Clean `.bib` entries:**
  - Use `@inproceedings` for conferences and `@article` for journals and arXiv.
  - Replace arXiv entries with the published venue version whenever one exists.
  - Standardize venue names consistently across the `.bib` file (e.g., clean 4-letter conference abbreviations like `CVPR`, `ICML`, `ICLR`, `NeurIPS` — or standardized full names if required by the venue).
  - Strip unnecessary publisher, location, page, and volume clutter from conference entries.
  - Eliminate all duplicate BibTeX entries.
- **Grammar check:** Run a grammar and typo check on all prose and captions after final edits.
