LANGID ?=
LANGSUFFIX := $(if $(LANGID),-$(LANGID),)
LATEXMK_JOBOPT := $(if $(LANGID),-jobname=%A$(LANGSUFFIX),)

.PHONY: FORCE_MAKE

all: settheory-screen$(LANGSUFFIX).pdf settheory-print$(LANGSUFFIX).pdf settheory-print-cover$(LANGSUFFIX).pdf index.html

print: settheory-print$(LANGSUFFIX).pdf

%$(LANGSUFFIX).pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $(LATEXMK_JOBOPT) $<

index.html: README.md ../../misc/index-template.html settheory-screen$(LANGSUFFIX).pdf
	convert settheory-screen$(LANGSUFFIX).pdf[0] settheory.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md
