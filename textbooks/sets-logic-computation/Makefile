# Sets, Logic, Computation text based on OLP
# Makefile

# YOU DO NOT HAVE TO USE THIS MAKEFILE
# Just run pdflatex on whichever tex file you want to compile
# The job of this makefile is to compile *everything*
 
# Requires latexmk https://www.ctan.org/pkg/latexmk/
# The PDF of the open-logic-config documentation also requires
# pandoc http://pandoc.org/

LANGID ?=
LANGSUFFIX := $(if $(LANGID),-$(LANGID),)
LATEXMK_JOBOPT := $(if $(LANGID),-jobname=%A$(LANGSUFFIX),)

.PHONY : FORCE_MAKE

all: slc-screen$(LANGSUFFIX).pdf slc-print$(LANGSUFFIX).pdf slc-print-cover$(LANGSUFFIX).pdf index.html

%$(LANGSUFFIX).pdf: %.tex FORCE_MAKE
	latexmk -pdf -dvi- -ps- $(LATEXMK_JOBOPT) $<

index.html: README.md ../../misc/index-template.html slc-screen$(LANGSUFFIX).pdf
	convert slc-screen$(LANGSUFFIX).pdf[0] slc.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -c slc-screen.tex slc-print.tex slc-print-cover.tex
