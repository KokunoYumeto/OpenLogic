LANGID ?=
LANGSUFFIX := $(if $(LANGID),-$(LANGID),)
LATEXMK_JOBOPT := $(if $(LANGID),-jobname=%A$(LANGSUFFIX),)

.PHONY: FORCE_MAKE

all: bd-screen$(LANGSUFFIX).pdf bd-print$(LANGSUFFIX).pdf bd-print-cover$(LANGSUFFIX).pdf index.html

print: bd-print$(LANGSUFFIX).pdf

%$(LANGSUFFIX).pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $(LATEXMK_JOBOPT) $<

index.html: README.md ../../misc/index-template.html bd-screen$(LANGSUFFIX).pdf
	convert bd-screen$(LANGSUFFIX).pdf[0] bd.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md

