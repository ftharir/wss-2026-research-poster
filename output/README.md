# WSS Poster — RAG-Driven Systems for Integrated Maintenance Decision Support

A1 poster for the 11th WSS Poster Session (Sharif University of Technology). It is
built on the official WSS LaTeX template (`11th-WSS-Poster-Template`, Gemini theme)
and based only on the paper `RAG_survey.pdf`.

## Files

| Path | Purpose |
|---|---|
| `poster.pdf` | Final poster: **A1 landscape, 841 × 594 mm**, three columns, 1 page, fonts embedded |
| `poster.tex` | LaTeX source. All figures are drawn in TikZ inside this file (vector) |
| `poster_preview.png` | Preview rendered at 150 dpi (4967 × 3508 px) |
| `landscape_v1_backup/` | First landscape version (before the storytelling/visual redesign), kept as a backup |
| `portrait_backup/` | Earlier A1 portrait version (`.tex`, `.pdf`, preview), kept as a backup |
| `beamerthemegemini.sty`, `beamercolorthemeucf.sty` | Template theme files, unchanged |
| `fonts/` | Bundled Lato and Raleway fonts with OFL licences (from the template) |
| `logos/` | Sharif University and WSS logos (from the template) |
| `assets/` | Crops of the paper's Fig. 3, Fig. 4 and Table 4, kept to check the redrawn figures and numbers. The poster does not use them |
| `build.sh` | Build script (two XeLaTeX passes) |
| `quality_report.md` | Quality-control report |

## Compiling

You need **XeLaTeX**, because the theme loads the bundled fonts with `fontspec`.
pdfLaTeX will not work. No BibTeX run is needed, because the references are written
directly in `poster.tex`.

From this folder, run:

```sh
xelatex poster.tex
xelatex poster.tex
```

or `sh build.sh`.

On this machine, MiKTeX 25.12 is installed (user scope) at
`%LOCALAPPDATA%\Programs\MiKTeX\miktex\bin\x64`. In PowerShell:

```powershell
$env:PATH = "$env:LOCALAPPDATA\Programs\MiKTeX\miktex\bin\x64;$env:PATH"; xelatex poster.tex; xelatex poster.tex
```

To rebuild the portrait backup, copy `portrait_backup/poster_portrait.tex` into this
folder, because it uses the same `fonts/` and `logos/`, and compile it there.

On Overleaf: upload the folder, choose **XeLaTeX** as the compiler and set
`poster.tex` as the main document.

## Layout and changes from the template

- **Page:** A1 landscape (84.1 × 59.4 cm), the same orientation as the template
  (originally 42 × 32.5 in). `beamerposter` scale is 1.13, so `\normalsize` is 28.1 pt,
  above the WSS 28 pt minimum.
- **Key-message banner** (WSS yellow) under the header, readable in 5 seconds.
- **Three columns** as in the template, with numbered blocks giving the reading order:
  - Column 1: (1) The Gap, (2) What This Survey Contributes, (3) Seven-layer evaluation.
  - Columns 2 and 3: (4) the workflow figure spans both at the top. Below it, column 2
    holds (5) the reviewed studies' result cards, the evidence-maturity ladder and the
    references. Column 3 holds (6) hallucination risks → safeguards and ★ Take-Home
    Messages, with future directions.
- **Colour meaning:** blues = structure and prediction; pale blue = RAG; yellow = key
  results; green = human oversight and safeguards; red = risks and gaps.
- **Column gutters:** 2% of the page width instead of the template's 2.5%. This makes
  the columns 25.8 cm wide instead of 25.2 cm, so the content fits at 28 pt.
- **Template identity kept:** colours, logos (in the template positions, height
  6.2 cm), Raleway and Lato fonts, and the block and footer styles. The `.sty` files
  are not edited; title, author and institute sizes, paragraph indentation and caption
  spacing are overridden in the `poster.tex` preamble.
- **Content:** title, authors, affiliations, numbers and references are unchanged.
  The text was restructured for storytelling, and limitations and future directions
  from §6.5 and §9 were added. See `quality_report.md` for the source of every item.
