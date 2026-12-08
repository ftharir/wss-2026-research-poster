# Quality Control Report (landscape v2: redesign for storytelling and visuals)

The landscape poster was redesigned as a reviewer and a poster designer would approach
it. Earlier versions are kept as backups:

- `landscape_v1_backup/`: the first landscape version (`.tex`, `.pdf`, preview)
- `portrait_backup/`: the portrait version

## 1. Assessment of the previous version (v1) and what was done

| Problem in v1 | Fix in v2 |
|---|---|
| Nothing tells the topic in 5 seconds; it reads like a report | Full-width yellow **key-message banner** under the header: *PdM tells when → RAG can ground what to do → evidence so far is prototype-level* |
| No visible reading order | Block titles carry **numbered discs 1–6** plus ★ for the take-home block. The story runs: gap → contributions → evaluation → workflow → evidence → risks → take-home |
| Motivation was a plain list | Block 1 starts with a **PdM → RAG → PsM** diagram ("When will it fail?" → "What to do?"); the motivation is cut to two bullets and the research question |
| Contributions were a plain enumerate | Three large numbered markers (i–iii), each with a bold name and a one-line scope, matching the paper's three stated contributions; plus "no new algorithm, system or experiment" |
| Seven-layer framework was a text list | **Layered stack diagram**: 7 shaded layers, each with example metrics from §5. Yellow dots mark the layers that published studies mostly report |
| Workflow had no human role | A **Maintainer node** (approves or overrides), with a person icon, sits after the prescription. The green feedback loop now reads "operator report updates the KB" (paper §3.3 step 4 and §3.7). Vector icons were added for sensor, knowledge base and human. A rotated label marks the RAG zone |
| Evidence table was dense | **Four result cards** with large numbers. Each card gives the metric, the setting and the citation. A note says these are results of the *cited studies*, not comparable across cards |
| Maturity ladder was hard to read | Four labelled steps with short definitions; the yellow step is "Experimental prototype", with "reviewed systems [2–7]" below it; a red bracket marks the **validation gap** over Pilot and Field |
| Hallucination block was not connected to safeguards | The Fig. 4 taxonomy (three types) on top, then **five risk → safeguard pairs**, red → green, taken from §6.1 |
| No future directions | The take-home block ends with **"Next:"**, listing the five research directions in the paper's conclusion (§9) |
| References took a whole block | Run-in reference paragraph at the end of block 5 (same nine references, same text) |

**Consistent colour meaning:** template blues = structure and prediction; pale blue =
RAG components; WSS yellow = key results and messages; green = human oversight,
safeguards and feedback; red = risks and gaps.

## 2. Requirements

| Requirement | Status |
|---|---|
| A1 landscape, 841 × 594 mm | ✅ PDF page is 841.0 × 594.0 mm, 1 page |
| Three-column structure | ✅ Three 25.8 cm columns; the workflow spans columns 2–3 as before. The banner sits above all three |
| Template identity | ✅ Colours, both logos (template positions), Raleway/Lato, block and footer styles. `.sty` files unchanged; only the block bottom spacing is overridden in the preamble (2ex → 1.1ex) |
| Body text ≥ 28 pt | ✅ `\normalsize` = 28.1 pt for all bullets, contribution names, take-home and question. See §5 for smaller elements |
| English, print-ready PDF | ✅ All 10 fonts embedded; all figures are vector (TikZ). The two logos are the only raster images |
| Submission | ❌ Not done, as instructed |

## 3. Scientific accuracy (checked against `RAG_survey.pdf`)

| Poster item | Source in paper |
|---|---|
| ≈ €400 M/week at Volkswagen (2016) | §1.1, p. 2–3 ("weekly losses of approximately 400 million euros") |
| Three contributions; "no methodological or system-level innovation" | §1.3 |
| Workflow steps 1–4 and the feedback loop | Fig. 3, §3.3 |
| Maintainer approves/overrides safety-critical actions | §3.4, §3.7 |
| 91.59%; 70.7% → 88.6%; +157.6% ROUGE-F1; 3.27/5, 32.50 s, 45 QA pairs | Table 4 |
| Four evidence levels and their definitions | §4 (Table 3 notes), §5, §6.5 |
| Reviewed systems [2–7] at "experimental prototype"; field validation not reported | Table 3/4 status columns, §6.5 |
| Seven layers and example metrics | §5 (p. 30) |
| "Most studies report task accuracy / answer quality" (yellow dots on layers 2–3) | §5: "most report task-specific accuracy, answer-quality scores…" |
| Hallucination types: factuality, faithfulness, RAG-specific | §6.1, Fig. 4 |
| Risk → safeguard pairs: outdated procedure → curation and version control; wrong asset → asset-ID metadata filtering; irrelevant evidence → abstention (Self-RAG, CRAG [8, 9]); LLM ignores evidence → citation verification; safety-critical action → rule layer and human approval | §6.1 (risk list and safeguard list) |
| Take-home: value depends on retrieval, governance, verification, oversight; gains anticipated | §6.5, §9 |
| "Next:" field validation, robust evaluation, knowledge updating, causal reasoning, human–AI collaboration | §9 |

Nothing new was added: no new data, results or claims. Every number is shown as a
result of the cited study, not of the survey authors.

The **risk → safeguard pairing** is an editorial summary. The paper gives the risk
list and the safeguard list separately. It links some of them explicitly, such as
metadata filtering, which prevents "cross-model and cross-asset failures", and version
tags for the current revision. Other pairings are close readings of the text.

## 4. Visual QA (PDF rendered to PNG at 40–150 dpi, overall view and zoomed crops)

- ✅ No overlaps and no clipped text. Several were fixed during iteration: card text
  running into the next card, hallucination-type boxes covering the first risk row,
  wrapped labels, and the RAG label overlapping the knowledge base box.
- ✅ The columns end at nearly the same height (about 55–56 cm out of 56.7 cm usable).
- ✅ **Clean build:** two XeLaTeX passes finish with 0 errors and **no warnings at all**:
  no `Overfull`/`Underfull` `\hbox`/`\vbox` and no LaTeX or package warnings.
  The previous 7.7 pt (2.7 mm) `Overfull \vbox` was removed by changing only spacing
  around the key-message banner:
  - the banner's inner vertical padding went from 0.45 to 0.38 cm;
  - the banner moved up into the empty strip at the bottom of the header;
  - the space below it is now -2.3ex.
  No font size, text or figure was changed. The banner keeps a visible gap from both
  the affiliations and the block titles.
- ✅ v1 → v2: less running text, more structure (cards, stack, pairs), a clear 5-second
  message and a numbered reading path. The content now covers limitations and future
  directions.

## 5. Text smaller than 28 pt (secondary and figure text)

| Element | Size |
|---|---|
| Title / banner / block titles | 48.4 / 33.6 / 33.6 pt |
| Large numbers in the cards | 40.3 pt |
| Figure labels, card metrics, notes, caption, contribution scope lines, author names | 23.4 pt |
| Seven-layer metric examples, ladder definitions, card settings, affiliations | 19.5 pt |
| References | 16.2 pt |
| Superscripts | 13.6 pt |

There is more text at 19.5–23.4 pt than in v1, because more content now sits inside
diagrams.

### Does the 28 pt rule cover figures, tables and captions? (official text checked)

Source: https://wss-sharif.com/poster-session, read on 2026-12-08. The only font rule
on the page, verbatim:

> "Use legible fonts and body text of at least 28 pt."

The page also says: "Keep the design clear and readable so visitors can understand
your work quickly…". The judging criterion "Poster quality" is "the design,
readability, and informativeness of the poster".

- The page does **not** mention figures, tables, captions, labels or references.
- It does **not** define "body text".
- The official LaTeX template contains no font-size rule either.

**Conclusion: this is ambiguous.**

- In the usual reading, "body text" means running text: paragraphs and bullets. Under
  that reading the poster complies, because all running text is 28.0–28.1 pt.
- Under a strict reading, these elements would fall short:
  - figure labels, captions and notes (23.4 pt);
  - metric examples and maturity definitions (19.5 pt);
  - references (16.2 pt).

If certainty is needed, ask the organisers (Telegram @wss_info) whether captions,
figure labels and references count as "body text".

(Side note: the page says A1 is "594 × 841 mm" and does not state an orientation.)

## 6. Items that need your confirmation

1. **Text size inside figures:** the official rule does not say whether figure labels, captions and references must be 28 pt (see §5). If unsure, confirm with the organisers.
2. **Risk → safeguard pairs:** an editorial summary of §6.1, not a table from the paper.
3. **Maintainer node** in the workflow: it is taken from §3.7 and is not in the paper's Fig. 3. The caption says so.
4. **Banner wording** "evidence so far is prototype-level": a summary of §6.5.
5. Still open from before: the spelling *Harirforoosh* (as in the paper), the footer email, the shortened affiliations, 2% gutters, and the RAGLog duplicate in the paper's reference list.
