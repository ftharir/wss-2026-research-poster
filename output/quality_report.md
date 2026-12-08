# Quality Control Report (landscape version)

The poster was redesigned from A1 portrait into **A1 landscape with three columns**,
matching the orientation and layout of the official WSS template. The portrait
version is kept in `portrait_backup/`.

## 1. Event and template requirements

| Requirement | Status |
|---|---|
| Size A1 landscape, 841 × 594 mm | ✅ The PDF page is **84.10 × 59.40 cm**, 1 page |
| Three columns as in the template | ✅ Three 25.8 cm columns. The workflow figure spans columns 2 and 3 |
| Template identity | ✅ Colours, both logos (template positions), Raleway and Lato fonts, block and footer styles kept. The `.sty` files are unchanged |
| Body text ≥ 28 pt | ✅ `\normalsize` = 28.1 pt for all bullets, paragraphs and lists. See §4 for smaller secondary text |
| Language / format | ✅ English, PDF with all fonts embedded (Lato, Raleway, Latin Modern Math) |
| Submission | ❌ Not done, as instructed. Upload through the WSS dashboard yourself |

## 2. Content unchanged from the portrait version

The block text, all numbers, the author list, the affiliations and the nine
references are the same as in the portrait version, and were checked against
`RAG_survey.pdf`:

| Poster item | Source in paper |
|---|---|
| ≈ €400 M weekly losses at Volkswagen (2016) | §1.1, p. 2–3 |
| PdM predicts when, PsM prescribes what to do; LLM limitations | §1.1–1.3 |
| Three contributions; "no new algorithm" | §1.3, p. 6–8 |
| Workflow figure and steps 1–4 | Fig. 3 (p. 17), §3.3 |
| LLM-R 91.59%; RAAD-LLM 70.7% → 88.6%; Graph RAG +157.6% ROUGE-F1; STMicroelectronics assistant 3.27/5, 45 QA pairs, 32.50 s | Table 4, p. 24 |
| Four evidence levels; no field validation in the coded systems | §4, §5.3, §6.5 |
| Hallucination types; failure modes and safeguards | §6.1–6.2, Fig. 4 |
| Seven evaluation layers | §5.3, p. 30 |
| Take-home messages | §6.5, §9 |

Two things changed besides the layout:

- The Fig. 1 caption was shortened to one line: "redrawn from" became "after", and
  step 4 now reads "(4) feedback". The figure itself still shows the reports arrow
  going back to the knowledge base.
- Only drawing parameters inside the figures changed (box widths and spacing), so
  that the evidence ladder and the hallucination boxes fit the narrower columns.

## 3. Visual checks (PDF rendered to PNG and inspected)

- ✅ No content overflows the page: the final log has no `Overfull \vbox`.
- ✅ One `Overfull \hbox` of 0.67 pt (about 0.02 mm) remains; it is not visible. One `Underfull \hbox` also remains, with no visible effect.
- ✅ No overlapping elements or clipped text. The dashed RAG box was moved clear of the workflow title bar, and the "Prescriptive output" text no longer hyphenates.
- ✅ The three columns end at almost the same height, so the poster is visually balanced.
- ✅ All figures are vector (TikZ). The only raster images are the two template logos (about 200 dpi at print size).
- ✅ Both figures have numbered captions. No template placeholder text remains.
- ℹ️ The gap between the Fig. 1 caption and the lower block titles is tight (about 0.4 cm) but clear.

## 4. Text smaller than 28 pt (secondary elements only)

| Element | Size |
|---|---|
| Title / block titles | 48.6 pt / 33.7 pt |
| Author names | 23.4 pt |
| Affiliations, table task labels | 19.5 pt |
| Captions, table cells, figure labels | 23.4 pt |
| References | 16.3 pt |

## 5. Items that need your confirmation

1. **Your name:** the paper spells it *Fatemeh Harirforoosh*, and the poster follows
   the paper.
2. **Footer email:** the corresponding author's address (adiba@hbku.edu.qa) is used.
3. **Affiliations** are shortened (e.g., "SUT", "AUT", "QCRI").
4. **Column gutters** are 2% of the page width instead of the template's 2.5%. This
   was needed to fit all content at 28 pt.
5. **Evidence ladder:** all coded systems are placed at the "experimental prototype"
   level.
6. **Reference inconsistency in the paper:** RAGLog appears twice ([99] and [100])
   with different pages and authors.
