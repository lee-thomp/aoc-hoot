DAYS = $(shell seq -w 1 12)
WASM = $(addprefix assets/,$(addsuffix .wasm,$(DAYS)))
PAGES = $(addprefix 2026/,$(addsuffix .html,$(DAYS)))

.PHONY: all serve clean

all: $(WASM) 2026/index.html $(PAGES)

2026/index.html: 2026/index.xsl 2026/days.xml
	xsltproc --nonet -o $@ $< 2026/days.xml

2026/%.html: 2026/day.xsl 2026/days.xml
	xsltproc --nonet --stringparam day $* -o $@ $< 2026/days.xml

assets/%.wasm: src/2026/%.scm
	@mkdir -p assets
	guild compile-wasm --bundle=assets -o $@ $<

serve: all
	hoot server

clean:
	rm -rf assets
	rm -f 2026/index.html 2026/[0-9][0-9].html
