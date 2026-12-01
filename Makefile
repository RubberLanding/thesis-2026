MAIN = main

.PHONY: all watch clean

all: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex references.bib macros.tex
	latexmk -pdf -interaction=nonstopmode -synctex=1 $(MAIN).tex

# Continuous compilation: auto-rebuilds and refreshes PDF whenever you save a .tex file
watch:
	latexmk -pdf -pvc -interaction=nonstopmode -synctex=1 $(MAIN).tex

# Clean temporary build artifacts
clean:
	latexmk -C
	rm -f *.bbl *.bcf *.run.xml *.synctex.gz *.fls *.fdb_latexmk
	rm -f chapters/*.aux frontmatter/*.aux
