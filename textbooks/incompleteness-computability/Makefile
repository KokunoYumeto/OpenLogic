LANGID ?=
LANGSUFFIX := $(if $(LANGID),-$(LANGID),)
LATEXMK_JOBOPT := $(if $(LANGID),-jobname=%A$(LANGSUFFIX),)

.PHONY: FORCE_MAKE

all: ic-screen$(LANGSUFFIX).pdf ic-print$(LANGSUFFIX).pdf ic-print-cover$(LANGSUFFIX).pdf index.html

print: ic-print$(LANGSUFFIX).pdf

%$(LANGSUFFIX).pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $(LATEXMK_JOBOPT) $<

index.html: README.md ../../misc/index-template.html ic-screen$(LANGSUFFIX).pdf
	convert ic-screen$(LANGSUFFIX).pdf[0] ic.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -c ic-screen.tex ic-print.tex ic-print-cover.tex

