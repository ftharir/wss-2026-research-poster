#!/bin/sh
# Build poster.pdf with XeLaTeX (two passes). Usage: sh build.sh
set -e
cd "$(dirname "$0")"
xelatex -interaction=nonstopmode -halt-on-error poster.tex
xelatex -interaction=nonstopmode -halt-on-error poster.tex
