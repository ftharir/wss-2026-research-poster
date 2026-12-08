# WSS Poster — RAG-Driven Systems for Integrated Maintenance Decision Support

A1 poster for the 11th WSS Poster Session (Sharif University of Technology). It is
built on the official WSS LaTeX template (`11th-WSS-Poster-Template`, Gemini theme)
and based only on the paper `RAG_survey.pdf`.

## Files

| Path | Purpose |
|---|---|
| `poster.pdf` | Final poster, ready to submit: A1 portrait, 594 × 841 mm, 1 page, fonts embedded |
| `poster.tex` | LaTeX source. All figures are drawn in TikZ inside this file (vector) |
| `poster_preview.png` | Preview rendered at 150 dpi (3508 × 4967 px) |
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

On this machine, MiKTeX 25.12 was installed with winget (user scope) at
`%LOCALAPPDATA%\Programs\MiKTeX\miktex\bin\x64`. Automatic installation of missing
packages is enabled. In PowerShell:

```powershell
$env:PATH = "$env:LOCALAPPDATA\Programs\MiKTeX\miktex\bin\x64;$env:PATH"; xelatex poster.tex; xelatex poster.tex
```

On Overleaf: upload the folder, choose **XeLaTeX** as the compiler and set
`poster.tex` as the main document.

## Changes from the template

- Paper size changed from 42 × 32.5 in (landscape) to A1 portrait (59.4 × 84.1 cm).
  `beamerposter` scale is 1.13, so `\normalsize` is 28.1 pt, above the WSS 28 pt minimum.
- Layout changed from three columns to two columns, with two full-width bands
  (workflow figure and references).
- Font sizes for the title, author and institute lines, paragraph indentation and
  caption spacing are overridden in the `poster.tex` preamble. The `.sty` files are
  not edited.
- The logos stay in their template positions, slightly smaller (6.2 cm) to suit A1.
- All placeholder content was replaced. The template's `poster.bib` (Shannon 1948
  example) is not used.
