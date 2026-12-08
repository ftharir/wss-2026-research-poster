# Final Compliance Report: WSS 2026 Poster Session

- **Checked file:** `output/poster.pdf`
- **Compared with:**
  - the official template, `11th-WSS-Poster-Template/main.tex` and `main.pdf`;
  - the official rules page, https://wss-sharif.com/poster-session, read on 2026-12-08.
- **Date:** 2026-12-08

## Verdict

**READY TO SUBMIT. There is no FAIL against any mandatory requirement.**

Three WARNINGs remain (§4). None of them is a confirmed violation.

One confirmed issue was found and fixed during this check: two prose notes were set at
23.4 pt, below the 28 pt body-text minimum. They are now 28 pt (§3, item 6).

The submission deadline is **today, Tuesday 8 December 2026 (17 Azar 1405)**. Upload
the PDF through the WSS dashboard (https://wss-sharif.com/dashboard/poster). This was
not done here, as instructed.

## 1. Official rules page: every requirement

| # | Requirement (verbatim from the page) | Final poster | Status |
|---|---|---|---|
| R1 | Size: "A1 (594 × 841 mm)" | 841.0 × 594.0 mm, measured from the PDF page box | PASS (see W2 for orientation) |
| R2 | "Use legible fonts and body text of at least 28 pt." | All running text (bullets, question, notes, take-home, "Next") is 28.0 pt. Lato and Raleway are used | PASS for running text; WARNING W1 for figure text and references |
| R3 | "Prepare your poster as a PDF…" | PDF 1.7, 1 page, all 10 fonts embedded | PASS |
| R4 | Language: "Persian or English" | English | PASS |
| R5 | "Keep the design clear and readable…" | Numbered reading order, a key-message banner, vector figures. The visual QA found no overlap or clipping | PASS |
| R6 | Upload for screening through the WSS registration dashboard | Not done, as instructed | Pending (your action) |
| R7 | Prepare a 5–10 minute overview (presentation, not the PDF) | Not part of the PDF | n/a |

## 2. Comparison with the official template (`main.tex` / `main.pdf`)

| Item | Template | Final poster | Status |
|---|---|---|---|
| Theme files `beamerthemegemini.sty`, `beamercolorthemeucf.sty` | — | Byte-identical copies | PASS |
| Logos `ucf_logo2.png` (left), `lab_logo.png` (right) | Header corners | Byte-identical files, same corners | PASS |
| Logo size | 8.5 cm on a 106.7 cm wide page | 6.2 cm on an 84.1 cm page (proportional size would be 6.7 cm); printed at 199 dpi | PASS (difference D3) |
| Header | WSS dark blue, RGB 27,64,91; title, authors, affiliations | Same colour (pixel-checked); same three parts | PASS (difference D4) |
| Footer | website · **11th Winter Seminar Series** · email, in WSS blue | wss-sharif.com · **11th Winter Seminar Series** — Poster Session, Sharif University of Technology · adiba@hbku.edu.qa | PASS |
| Colours | `ucf` colour theme: block titles wss2, alert blocks light blue | Same theme. Accent colours added: WSS yellow from the theme, plus green and red for meaning | PASS (difference D5) |
| Fonts | Raleway (headings), Lato (body), Latin Modern math | Same, from the template's own `fonts/` folder | PASS |
| Three-column structure | 3 columns, `\sepwidth` 0.025, `\colwidth` 0.30 | 3 columns, `\sepwidth` 0.02, `\colwidth` 0.30667; the workflow spans columns 2–3 | PASS (difference D2) |
| Orientation | Landscape | Landscape | PASS |
| Page size | 106.68 × 82.55 cm (42 × 32.5 in) | 84.1 × 59.4 cm (A1, as the rules require) | PASS (difference D1) |
| Placeholder text | "Title of Poster", "your website url", etc. | None left; the PDF title metadata is set | PASS |

## 3. Technical checks of the final PDF

| # | Check | Result | Status |
|---|---|---|---|
| 1 | Page count | 1 | PASS |
| 2 | Dimensions | 841.0 × 594.0 mm, landscape | PASS |
| 3 | Fonts embedded | 10 of 10 embedded, as subsets | PASS |
| 4 | Vector graphics | All figures are TikZ vectors; only the two logos are raster (199 dpi) | PASS |
| 5 | Build log | 0 errors, 0 Overfull/Underfull boxes, 0 warnings | PASS |
| 6 | Body text size | `\normalsize` = 28.0 pt in the PDF. **Fixed in this check:** the prose notes "A critical review of the literature…" (block 2) and "Results of the cited studies…" (block 5) were 23.4 pt and are now 28.0 pt. Both still fit; the log is still clean, and the render showed no clipping | PASS |
| 7 | Overlap or overflow | Columns end at about 53–55.5 cm, above the footer at 56.7 cm | PASS |
| 8 | Authors and affiliations | 14 authors with markers 1–12, †, ‡ and *, in the paper's order and spelling | PASS (see W3) |

## 4. Warnings (not confirmed violations)

- **W1 — 28 pt rule and figure text (ambiguous).** The page sets a minimum only for
  "body text" and never mentions figures, tables, captions or references. The template
  has no font rule either.

  Text below 28 pt, left unchanged as instructed:

  | Element | Size |
  |---|---|
  | Figure labels, card metrics, Fig. 1 caption, figure legend and source notes, author names | 23.4 pt |
  | Metric examples, maturity definitions, card settings, affiliations | 19.5 pt |
  | References | 16.2 pt |
  | Superscripts | 13.6 pt |

  If certainty is needed, ask the organisers (Telegram @wss_info).
- **W2 — Orientation is not stated.** The page writes "A1 (594 × 841 mm)", which is
  how portrait A1 is usually written, but it never says portrait or landscape. The
  official template is landscape, and so is this poster. A portrait backup is in
  `portrait_backup/`.
- **W3 — Details to confirm by a human.** These follow the paper and the earlier
  decisions:
  - the spelling *Fatemeh Harirforoosh*;
  - the corresponding-author email in the footer;
  - the shortened affiliation names.

## 5. Differences from the template, item by item

- **D1** Page size changed from 106.68 × 82.55 cm to A1, 84.1 × 59.4 cm, as the rules require. `beamerposter` scale is 1.13, so `\normalsize` = 28 pt.
- **D2** Column gutters are 2% instead of 2.5%, to fit the content at 28 pt. The workflow figure spans columns 2–3 through nested columns.
- **D3** Logos are 6.2 cm high, with 1.5 cm inner offset and no `yshift`. The template uses 8.5 cm, 3 cm and +3 cm on its larger page.
- **D4** Header font sizes overridden in the preamble:

  | Element | Template | Poster |
  |---|---|---|
  | Title | `\Huge` | `\LARGE` |
  | Authors | `\Large` | `\small` |
  | Affiliations | `\normalsize` | `\footnotesize` |

  This fits 14 authors and 12 affiliations on the A1 page.
- **D5** Extra colours defined in the poster:
  - accent = template yellow `#FEC705`;
  - green and red, used only for meaning (oversight, risk).
- **D6** Block bottom spacing overridden from 2ex to 1.1ex in the preamble; the `.sty` files are untouched.
- **D7** Added elements not in the template: a key-message banner under the header, numbered discs in the block titles, and TikZ figures.
- **D8** References are typed in by hand instead of the template's biblatex and `poster.bib`.

## 6. Changes made during this check

- `poster.tex`: removed `\small` from the two prose notes (W1 is unaffected).
- Rebuilt `poster.pdf` and `poster_preview.png`.
- No other design or content change.
- Follow-up spacing fix, requested after visual review: the first contribution item
  (block 2) and the hallucination-type boxes (block 6) sat against their title bars.
  - Each figure's bounding box now starts lower, giving a clear margin below the bar.
  - In block 6, the risk → safeguard rows moved down 0.2 cm, so they no longer touch
    the type boxes.
  - Fonts and text are unchanged; the rebuild has 0 errors and 0 warnings.
