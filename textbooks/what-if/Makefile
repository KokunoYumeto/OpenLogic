LANGID ?=
LANGSUFFIX := $(if $(LANGID),-$(LANGID),)
LATEXMK_JOBOPT := $(if $(LANGID),-jobname=%A$(LANGSUFFIX),)

.PHONY: FORCE_MAKE

all: wi-screen$(LANGSUFFIX).pdf index.html # wi-print$(LANGSUFFIX).pdf wi-print-cover$(LANGSUFFIX).pdf 

print: wi-print$(LANGSUFFIX).pdf

%$(LANGSUFFIX).pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $(LATEXMK_JOBOPT) $<

index.html: README.md ../../misc/index-template.html wi-screen$(LANGSUFFIX).pdf
	convert wi-screen$(LANGSUFFIX).pdf[0] wi.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md

