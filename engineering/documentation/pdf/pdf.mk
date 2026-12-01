# Standard tools only: Sphinx/Jinja, Playwright CLI and WeasyPrint.
# Serialize shared Sphinx output/cache, also when the caller uses make -j.
.NOTPARALLEL:
.DELETE_ON_ERROR:
PDF_CONFIG := engineering/documentation/pdf
PDF_PYTHON := .venv-pdf/bin/python
PDF_BOOKS := $(notdir $(basename $(wildcard story/bocker/*/*.webp)))
PDF_MAP_VIEWS := lage-sverige sverige sverige-malardalen sverige-gotaland sverige-nordliga-leder lage-norden norden nordatlanten
PDF_MAP_FILES := $(addprefix _build/pdf-maps/,$(addsuffix .png,$(PDF_MAP_VIEWS)))
PDF_ATLAS := story/bocker/scientia-mundi/kartor/mundor-atlas-1280.svg
PDF_BROWSER_CACHE := $(CURDIR)/tmp/pdf-browsers
PDF_PLAYWRIGHT := $(PDF_CONFIG)/node_modules/.bin/playwright

.PHONY: docs-pdf docs-pdf-install docs-pdf-maps $(addprefix pdf-,$(PDF_BOOKS))

.venv-pdf/.requirements-installed: $(PDF_CONFIG)/requirements.txt
	mkdir -p tmp/pip-cache
	$(PYTHON) -m venv .venv-pdf
	PIP_CACHE_DIR=$(CURDIR)/tmp/pip-cache TMPDIR=$(CURDIR)/tmp $(PDF_PYTHON) -m pip install --disable-pip-version-check -r $<
	touch $@

$(PDF_CONFIG)/node_modules/.installed: $(PDF_CONFIG)/package.json $(PDF_CONFIG)/package-lock.json
	mkdir -p tmp/npm-cache
	TMPDIR=$(CURDIR)/tmp npm ci --prefix $(PDF_CONFIG) --cache $(CURDIR)/tmp/npm-cache
	touch $@

tmp/pdf-browsers/.installed: $(PDF_CONFIG)/node_modules/.installed
	mkdir -p tmp/pdf-browsers
	PLAYWRIGHT_BROWSERS_PATH=$(PDF_BROWSER_CACHE) TMPDIR=$(CURDIR)/tmp $(PDF_PLAYWRIGHT) install chromium
	touch $@

docs-pdf-install: docs-install .venv-pdf/.requirements-installed tmp/pdf-browsers/.installed

docs-pdf-maps: docs-pdf-install $(PDF_MAP_FILES)
	sha256sum $(PDF_ATLAS) > _build/pdf-maps/original.sha256
	$(PDF_PLAYWRIGHT) --version > _build/pdf-maps/browser.txt

# The SVG's own viewBox determines the viewport, including its aspect ratio.
# Chromium also evaluates the original :target layer rules for each named view.
_build/pdf-maps/%.png: $(PDF_ATLAS) tmp/pdf-browsers/.installed $(PDF_CONFIG)/pdf.mk
	mkdir -p _build/pdf-maps
	set -eu; viewbox=$$(xmllint --huge --xpath 'string(//*[local-name()="view"][@id="$*"]/@viewBox)' $(PDF_ATLAS)); \
	viewport=$$(printf '%s' "$$viewbox" | jq -Rer 'split(" ") | map(tonumber) | if length == 4 and .[2] > 0 and .[3] > 0 then "1800,\((1800 * .[3] / .[2]) | round)" else error("Invalid atlas viewBox") end'); \
	PLAYWRIGHT_BROWSERS_PATH=$(PDF_BROWSER_CACHE) TMPDIR=$(CURDIR)/tmp $(PDF_PLAYWRIGHT) screenshot --browser chromium --viewport-size="$$viewport" --wait-for-timeout=1000 'file://$(CURDIR)/$(PDF_ATLAS)#$*' '$@'; \
	printf '%s\t%s\t%s\n' '$*' "$$viewbox" "$$viewport" > '$@.view.tsv'

docs-pdf: $(addprefix pdf-,$(PDF_BOOKS))

$(addprefix pdf-,$(PDF_BOOKS)): pdf-%: docs-pdf-maps
	mkdir -p _build/pdf _build/pdf-html _build/pdf-logs
	$(DOCS_PYTHON) -m sphinx -q -b singlehtml --fail-on-warning --keep-going \
		-D templates_path=$(PDF_CONFIG)/templates,engineering/documentation/templates \
		-D html_static_path=engineering/documentation/static,$(PDF_CONFIG)/static \
		-D html_permalinks=0 -A pdf_book=$* \
		-d _build/pdf-doctrees . _build/pdf-html
	mv _build/pdf-html/index.html _build/pdf-html/$*.html
	TMPDIR=$(CURDIR)/tmp $(PDF_PYTHON) -m weasyprint --allowed-protocols=file,data --fail-on-http-errors \
		--optimize-images --dpi 180 _build/pdf-html/$*.html _build/pdf/$*.pending.pdf \
		2> _build/pdf-logs/$*.log
	cat _build/pdf-logs/$*.log
	test ! -s _build/pdf-logs/$*.log
	mv _build/pdf/$*.pending.pdf _build/pdf/$*.pdf
