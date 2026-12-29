# SPDX-FileCopyrightText: 2026 Simon Dorrer and Harald Pretl
# SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1

all: fig-pdf ## Render the tutorial to HTML and PDF
	quarto render index.qmd
.PHONY: all

fig-pdf: ## Convert the figure SVGs of every subfolder to PDF next to them, for a local render
# A tracked PDF is committed next to an SVG that converts badly here: a draw.io export loses its labels, and the standalone Windows rsvg-convert ignores the style sheet of a sak-net2svg.py drawing, which loses its wires
	find fig -name '*.svg' | while read -r f; do \
		out="$${f%.svg}.pdf"; \
		if git ls-files --error-unmatch "$$out" >/dev/null 2>&1; then continue; fi; \
		if [ ! -f "$$out" ] || [ "$$f" -nt "$$out" ]; then \
			rsvg-convert -f pdf -o "$$out" "$$f"; \
		fi \
	done
.PHONY: fig-pdf

clean: ## Delete the rendered tutorial and the generated figure PDFs
	rm -rf .quarto _site index.pdf
	find fig -name '*.pdf' | while read -r p; do \
		git ls-files --error-unmatch "$$p" >/dev/null 2>&1 || rm -f "$$p"; \
	done
.PHONY: clean

# Extra options for the sak-open.py file browser (e.g. --all to include build outputs)
# Override with: make open OPEN_ARGS=<options>
OPEN_ARGS ?=

open: ## Open the tutorial sources and figures in the sak-open.py file browser (needs the VNC/X11 desktop)
	sak-open.py $(OPEN_ARGS) .
.PHONY: open
