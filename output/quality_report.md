# Quality Control Report

## 1. Event requirements (wss-sharif.com/poster-session, checked 2026-12-08)

| Requirement | Status |
|---|---|
| Size A1 (594 × 841 mm) | ✅ The PDF page is 59.40 × 84.10 cm, 1 page, portrait. The site does not state an orientation; portrait was chosen |
| Body text ≥ 28 pt | ✅ `\normalsize` = 28.1 pt for all bullets, paragraphs and lists. See §4 for smaller secondary text |
| Language: English or Persian | ✅ English |
| Format: PDF | ✅ `poster.pdf`, fonts embedded (Lato, Raleway, Latin Modern Math) |
| Official template | ✅ WSS Gemini theme, colours, both logos and footer kept. The `.sty` files are unchanged |
| Deadline | ⚠️ The site gives **Tuesday 8 December 2026** (today) as the submission deadline |
| Submission | ❌ Not done, as instructed. Upload through the WSS dashboard yourself |

## 2. Agreement with the paper

Every number and claim was checked against `RAG_survey.pdf`:

| Poster item | Source in paper |
|---|---|
| ≈ €400 M weekly losses at Volkswagen (2016) | §1.1, p. 2–3 |
| PdM predicts when, PsM prescribes what to do; LLM limitations | §1.1–1.3 |
| Three contributions (taxonomy, evidence comparison, conditional synthesis); "no new algorithm" | §1.3, p. 6–8 |
| Workflow figure (sensor data → predictive models → fusion → RAG → prescriptive output, plus feedback loop) and steps 1–4 | Fig. 3 (p. 17), §3.3 |
| LLM-R 91.59%; RAAD-LLM 70.7% → 88.6%; Graph RAG +157.6% ROUGE-F1; STMicroelectronics assistant 3.27/5, 45 QA pairs, 32.50 s | Table 4, p. 24 |
| Four evidence levels (conceptual / prototype / pilot / field); no field validation in the coded systems | §4, §5.3, §6.5 |
| Three hallucination types and their subtypes | §6.1, Fig. 4 |
| Maintenance failure modes and safeguards (Self-RAG, CRAG, citation verification, rule constraints, human approval) | §6.2 |
| Seven evaluation layers | §5.3, p. 30 |
| Take-home messages | §6.5 (anticipated benefits), §9 (Conclusion) |

No data, results, authors or claims were added that are not in the paper. The
radar chart (paper Fig. 1) was left out for lack of space. Its values are qualitative
and would add no quantitative result.

## 3. Visual checks (PDF rendered to PNG and inspected)

- ✅ No content overflows the page: the final log has no `Overfull \vbox`.
- ✅ No `Overfull \hbox` warnings remain. One `Underfull \hbox` warning remains; it has no visible effect.
- ✅ No overlapping elements or clipped text; the workflow labels were adjusted until nothing collided.
- ✅ All figures are vector (TikZ), so they stay sharp at any print size. The only raster images are the two template logos (491 × 486 px at about 6.2 cm wide, roughly 200 dpi).
- ✅ Both figures have a numbered caption that names the original paper figure.
- ✅ No template placeholder or lorem-ipsum text remains.
- ✅ Math symbols (≈, →, top-*k*) render correctly.
- ℹ️ The right column ends about 3 cm higher than the left. This is acceptable white space.

## 4. Text smaller than 28 pt (secondary elements only)

| Element | Size |
|---|---|
| Title / block titles | 48.6 pt / 33.7 pt |
| Author names | 23.4 pt |
| Affiliations, table task labels | 19.5 pt |
| Captions, table cells, figure labels | 23.4 pt |
| Reference line | 16.3 pt |

The site applies the 28 pt rule to **body text**, so these sizes are standard poster
practice. If the organisers apply the rule to every element, the content would have
to be cut further.

## 5. Items that need your confirmation

1. **Your name:** the paper spells it *Fatemeh Harirforoosh* (author 8), and the poster
   follows the paper. Confirm the spelling.
2. **Footer email:** the corresponding author's address (adiba@hbku.edu.qa) is used.
   You may want the presenter's email instead.
3. **Affiliations** were shortened to fit (e.g., "QCRI, Hamad Bin Khalifa Univ.",
   "SUT", "AUT"). Check they are acceptable.
4. **Orientation:** portrait A1 was chosen because the site does not specify one.
5. **Evidence ladder:** all six systems coded in Tables 3–4 are placed at the
   "experimental prototype" level of the paper's four-level rubric. The paper labels
   some as "industrial-site prototype" or "QA prototype".
6. **Reference inconsistency in the paper:** RAGLog appears twice, as [99] (pp. 1–6,
   authors Pan, Liang, Yidi) and [100] (pp. 169–174, Pan, Wong, Yuan). The poster cites
   it without page numbers. Fix this in the paper.
7. **Publication status:** the paper does not state a venue, so the poster gives none.
