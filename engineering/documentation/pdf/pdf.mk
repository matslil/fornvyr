# Standard tools only: Sphinx/Jinja, Playwright CLI and WeasyPrint.
# Serialize shared Sphinx output/cache, also when the caller uses make -j.
.NOTPARALLEL:
.DELETE_ON_ERROR:
PDF_CONFIG := engineering/documentation/pdf
PDF_PYTHON := .venv-pdf/bin/python
PDF_BOOKS := $(notdir $(basename $(wildcard story/bocker/*/*.webp)))
PDF_MAP_VIEWS := lage-sverige sverige sverige-malardalen sverige-gotaland sverige-nordliga-leder lage-norden norden nordatlanten ort-stockholm ort-sigtuna ort-bjaresjo ort-gamla-uppsala ort-torsang ort-strangnas ort-vasteras ort-orebro ort-njurunda ort-froson ort-soderkoping ort-linkoping ort-jonkoping ort-lodose ort-vaxjo ort-kopingsvik ort-helsingborg ort-ahus ort-laholm ort-falsterbo ort-ronneby ort-kungahalla ort-uppsala ort-skara ort-skanninge ort-kalmar ort-varnhem ort-visby ort-roma ort-lund ort-alsno ort-vreta ort-alvastra ort-nydala ort-nas ort-kalmarborg ort-borgholm ort-ragnhildsholmen ort-kopparberget ort-norberg ort-lapphyttan plan-alsno-2 plan-alsno-6 plan-alvastra-2 plan-alvastra-3 plan-bjaresjo-2 plan-borgholm-3 plan-falsterbo-3 plan-froson-3 plan-gamla-uppsala-2 plan-helsingborg-3 plan-helsingborg-4 plan-jonkoping-3 plan-kalmar-3 plan-kalmarborg-3 plan-kungahalla-3 plan-kopingsvik-3 plan-laholm-3 plan-linkoping-3 plan-linkoping-4 plan-lund-3 plan-lund-4 plan-lodose-3 plan-njurunda-2 plan-nydala-2 plan-nydala-3 plan-nas-3 plan-ragnhildsholmen-4 plan-roma-2 plan-roma-3 plan-ronneby-3 plan-sigtuna-3 plan-sigtuna-4 plan-sigtuna-5 plan-skara-3 plan-skara-4 plan-skanninge-3 plan-skanninge-4 plan-stockholm-3 plan-stockholm-4 plan-stockholm-5 plan-strangnas-3 plan-strangnas-4 plan-soderkoping-3 plan-torsang-2 plan-uppsala-3 plan-uppsala-4 plan-varnhem-2 plan-varnhem-3 plan-visby-3 plan-visby-4 plan-visby-5 plan-vreta-2 plan-vreta-3 plan-vasteras-3 plan-vasteras-4 plan-vaxjo-3 plan-vaxjo-4 plan-ahus-3 plan-ahus-4 plan-orebro-3
PDF_MAP_FILES := $(addprefix _build/pdf-maps/,$(addsuffix .png,$(PDF_MAP_VIEWS)))
PDF_ATLAS := story/bocker/scientia-mundi/kartor/mundor-atlas-1280.svg
PDF_BROWSER_CACHE := $(CURDIR)/tmp/pdf-browsers
PDF_PLAYWRIGHT := $(PDF_CONFIG)/node_modules/.bin/playwright
PDF_SACRA_PORTRAITS := $(patsubst story/bocker/ars-sacra/bilder/%.webp,_build/pdf-images/ars-sacra/%.jpg,$(wildcard story/bocker/ars-sacra/bilder/*.webp))
PDF_SACRA_IMAGES := $(PDF_SACRA_PORTRAITS) _build/pdf-images/ars-sacra/ars-sacra.jpg

# WeasyPrint embeds WebP as lossless PNG. Derived JPEGs keep this illustrated
# volume practical to download while the WebP originals remain unchanged.
.PHONY: docs-pdf-images
docs-pdf-images: $(PDF_SACRA_IMAGES)

_build/pdf-images/ars-sacra/%.jpg: story/bocker/ars-sacra/bilder/%.webp $(PDF_CONFIG)/pdf.mk
	mkdir -p $(@D)
	TMPDIR=$(CURDIR)/tmp magick $< -strip -quality 88 $@

_build/pdf-images/ars-sacra/ars-sacra.jpg: story/bocker/ars-sacra/ars-sacra.webp $(PDF_CONFIG)/pdf.mk
	mkdir -p $(@D)
	TMPDIR=$(CURDIR)/tmp magick $< -strip -quality 88 $@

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

# Every requested book belongs to a coordinated edition: cross-book page numbers
# are collected from actual PDF destinations and checked until they stabilize.
.PHONY: pdf-edition pdf-render-pass

docs-pdf $(addprefix pdf-,$(PDF_BOOKS)): pdf-edition

pdf-edition: docs-pdf-maps docs-pdf-images
	mkdir -p _build/pdf _build/pdf-html _build/pdf-logs _build/pdf-refs _build/pdf-stage
	printf '%s\n' '{% set reference_pages = {} %}' > _build/pdf-refs/references.html
	printf '%s\n' '{}' > _build/pdf-refs/pages.json
	set -eu; stable=no; \
	for pass in 1 2 3 4 5; do \
		$(MAKE) --no-print-directory pdf-render-pass; \
		for book in $(PDF_BOOKS); do pdfinfo -enc UTF-8 -dests _build/pdf-stage/$$book.pdf; done > _build/pdf-refs/destinations.txt; \
		jq -RnS '[inputs | capture("^ +(?<page>[0-9]+) .*\\] \"(?<key>document-[^\"]+)\"$$") | {key: .key, value: (.page | tonumber)}] | from_entries' \
			< _build/pdf-refs/destinations.txt > _build/pdf-refs/pages.next.json; \
		test "$$(jq length _build/pdf-refs/pages.next.json)" -gt 0; \
		if cmp -s _build/pdf-refs/pages.json _build/pdf-refs/pages.next.json; then stable=yes; break; fi; \
		mv _build/pdf-refs/pages.next.json _build/pdf-refs/pages.json; \
		jq -r '"{% set reference_pages = " + tojson + " %}"' _build/pdf-refs/pages.json > _build/pdf-refs/references.html; \
	done; \
	test "$$stable" = yes || { echo 'PDF page references did not stabilize' >&2; exit 1; }; \
	if grep -l 'class="reference-page">???' _build/pdf-html/*.html; then echo 'Unresolved PDF page reference' >&2; exit 1; fi; \
	for book in $(PDF_BOOKS); do mv _build/pdf-stage/$$book.pdf _build/pdf/$$book.pdf; done; \
	for file in _build/pdf/*.pdf; do \
		book=$$(basename "$$file" .pdf); \
		case " $(PDF_BOOKS) " in *" $$book "*) ;; *) mkdir -p _build/pdf-archive; mv "$$file" _build/pdf-archive/ ;; esac; \
	done

# One Sphinx render per pass emits all books; awk only separates the marked HTML
# documents. No separate chapter inventory or custom Sphinx extension is needed.
pdf-render-pass:
	$(DOCS_PYTHON) -m sphinx -q -b singlehtml --fail-on-warning --keep-going \
		-D templates_path=_build/pdf-refs,$(PDF_CONFIG)/templates,engineering/documentation/templates \
		-D html_static_path=engineering/documentation/static,$(PDF_CONFIG)/static \
		-D html_permalinks=0 -A pdf_book=all \
		-d _build/pdf-doctrees . _build/pdf-html
	awk '/^<!-- FORNVYR-PDF / {close(out); out="_build/pdf-html/" $$3 ".html"; next} out {print > out}' _build/pdf-html/index.html
	set -eu; for book in $(PDF_BOOKS); do \
		echo "Rendering $$book"; \
		TMPDIR=$(CURDIR)/tmp $(PDF_PYTHON) -m weasyprint --allowed-protocols=file,data --fail-on-http-errors \
			--optimize-images --dpi 180 _build/pdf-html/$$book.html _build/pdf-stage/$$book.pdf \
			2> _build/pdf-logs/$$book.log; \
		cat _build/pdf-logs/$$book.log; \
		test ! -s _build/pdf-logs/$$book.log; \
	done
