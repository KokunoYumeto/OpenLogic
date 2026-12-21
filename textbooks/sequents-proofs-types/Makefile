LANGID ?=
LANGSUFFIX := $(if $(LANGID),-$(LANGID),)
LATEXMK_JOBOPT := $(if $(LANGID),-jobname=%A$(LANGSUFFIX),)

.PHONY: FORCE_MAKE

all: spt-screen$(LANGSUFFIX).pdf index.html # spt-print$(LANGSUFFIX).pdf spt-print-cover$(LANGSUFFIX).pdf 

print: spt-print$(LANGSUFFIX).pdf

%$(LANGSUFFIX).pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $(LATEXMK_JOBOPT) $<

index.html: README.md ../../misc/index-template.html spt-screen$(LANGSUFFIX).pdf
	convert spt-screen$(LANGSUFFIX).pdf[0] spt.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md
