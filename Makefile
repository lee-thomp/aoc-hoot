SOURCE_YEAR = year-2026
OUTPUT_YEAR = assets/2026
DAYS = $(shell xsltproc --nonet $(SOURCE_YEAR)/day-list.xsl $(SOURCE_YEAR)/days.xml)
DAY_MODULES = $(wildcard $(SOURCE_YEAR)/day-*.scm)
WASM = $(OUTPUT_YEAR)/solutions.wasm
PAGES = $(addprefix $(OUTPUT_YEAR)/,$(addsuffix .html,$(DAYS)))

.PHONY: all check serve clean

all: $(WASM) assets/index.html assets/day.js assets/style.css assets/favicon.ico $(OUTPUT_YEAR)/index.html $(PAGES)

assets/index.html assets/day.js assets/style.css: assets/%: %
	@mkdir -p assets
	cp $< $@

$(OUTPUT_YEAR)/index.html: $(SOURCE_YEAR)/index.xsl $(SOURCE_YEAR)/days.xml
	@mkdir -p $(@D)
	xsltproc --nonet -o $@ $< $(SOURCE_YEAR)/days.xml

$(OUTPUT_YEAR)/%.html: $(SOURCE_YEAR)/day.xsl $(SOURCE_YEAR)/days.xml
	@mkdir -p $(@D)
	xsltproc --nonet --stringparam day $* -o $@ $< $(SOURCE_YEAR)/days.xml

$(WASM): $(SOURCE_YEAR)/solutions.scm $(SOURCE_YEAR)/registry.scm $(DAY_MODULES) aoc/common.scm
	@mkdir -p $(@D)
	guild compile-wasm -L . --bundle=assets -o $@ $<

assets/favicon.ico: assets/favicon.png
	@mkdir -p assets
	convert $< -background none -gravity center -extent 136x136 \
		-define icon:auto-resize=48,32,16 $@
	@test -s $@

assets/favicon.png: emojicon.py
	@mkdir -p assets
	python3 $< $$(fc-match -f '%{file}' 'Noto Color Emoji') '🎄' $@

serve: all
	cd assets && hoot server

clean:
	rm -rf assets
