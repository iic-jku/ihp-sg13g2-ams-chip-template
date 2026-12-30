# SPDX-FileCopyrightText: 2026 Simon Dorrer and Harald Pretl
# SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1

all: fig-pdf ## Render the tutorial to HTML and PDF
	quarto render index.qmd
.PHONY: all

fig-pdf: ## Convert the figure SVGs of every subfolder to PDF next to them, for a local render
# A tracked PDF is a draw.io export committed next to its SVG, converting the SVG over it only dirties the tree
	find fig -name '*.svg' | while read -r f; do \
		out="$${f%.svg}.pdf"; \
		if git -c safe.directory='*' ls-files --error-unmatch "$$out" >/dev/null 2>&1; then continue; fi; \
		if [ ! -f "$$out" ] || [ "$$f" -nt "$$out" ]; then \
			rsvg-convert -f pdf -o "$$out" "$$f"; \
		fi \
	done
.PHONY: fig-pdf

clean: ## Delete the rendered tutorial and the generated figure PDFs
	rm -rf .quarto _site index.pdf
# Only what git lists as untracked, so that nothing is deleted when git fails.
# Without a .git here, git would answer for a repository around this folder.
	[ ! -e ../.git ] || git -c safe.directory='*' ls-files -z --others -- 'fig/*.pdf' | xargs -0 -r rm -f
.PHONY: clean

# Extra options for the sak-open.py file browser (e.g. --all to include build outputs)
# Override with: make open OPEN_ARGS=<options>
OPEN_ARGS ?=

open: ## Open the tutorial sources and figures in the sak-open.py file browser (needs the VNC/X11 desktop)
	sak-open.py $(OPEN_ARGS) .
.PHONY: open
