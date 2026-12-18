#!/usr/bin/env bash
# Rebuild everything: experiment summary -> figures -> abstract and poster.
set -euo pipefail
cd "$(dirname "$0")"
[ -f experiments/results.jsonl ] && python3 -I experiments/analyze.py > /dev/null
mkdir -p figs/pdf
for f in fig_task fig_overview fig_results; do
  pdflatex -interaction=nonstopmode -halt-on-error -jobname="figs/pdf/$f" \
    "\def\FIG{$f}\input{figs/standalone.tex}" > /dev/null
done
latexmk -pdf -interaction=nonstopmode -halt-on-error abstract.tex poster.tex > /dev/null
# Single submission PDF: abstract + poster scaled to letter as the last page.
latexmk -pdf -interaction=nonstopmode -halt-on-error submission.tex > /dev/null
latexmk -c > /dev/null 2>&1 || true
rm -f figs/pdf/*.aux figs/pdf/*.log
echo "Built abstract.pdf, poster.pdf and submission.pdf"
