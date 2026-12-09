DAYS = $(shell xsltproc --nonet 2026/day-list.xsl 2026/days.xml)
WASM = $(addprefix assets/2026/,$(addsuffix .wasm,$(DAYS)))
PAGES = $(addprefix assets/2026/,$(addsuffix .html,$(DAYS)))

.PHONY: all serve clean

all: $(WASM) assets/index.html assets/day.js assets/style.css assets/2026/index.html $(PAGES)

assets/index.html assets/day.js assets/style.css: assets/%: %
	@mkdir -p assets
	cp $< $@

assets/2026/index.html: 2026/index.xsl 2026/days.xml
	@mkdir -p assets/2026
	xsltproc --nonet -o $@ $< 2026/days.xml

assets/2026/%.html: 2026/day.xsl 2026/days.xml
	@mkdir -p assets/2026
	xsltproc --nonet --stringparam day $* -o $@ $< 2026/days.xml

assets/2026/%.wasm: src/2026/%.scm src/aoc/common.scm
	@mkdir -p assets/2026
	guild compile-wasm -L src --bundle=assets -o $@ $<

serve: all
	cd assets && hoot server

clean:
	rm -rf assets
