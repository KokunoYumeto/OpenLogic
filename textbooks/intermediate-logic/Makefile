LANGID ?=
LANGSUFFIX := $(if $(LANGID),-$(LANGID),)
LATEXMK_JOBOPT := $(if $(LANGID),-jobname=%A$(LANGSUFFIX),)

.PHONY: FORCE_MAKE

all: il-screen$(LANGSUFFIX).pdf il-print$(LANGSUFFIX).pdf il-print-cover$(LANGSUFFIX).pdf index.html

print: il-print$(LANGSUFFIX).pdf

%$(LANGSUFFIX).pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $(LATEXMK_JOBOPT) $<

index.html: README.md ../../misc/index-template.html il-screen$(LANGSUFFIX).pdf
	convert il-screen$(LANGSUFFIX).pdf[0] il.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -c il-screen.tex il-print.tex il-print-cover.tex


