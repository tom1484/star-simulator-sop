export PATH := /Library/TeX/texbin:/opt/homebrew/bin:$(PATH)

FIGURES := $(patsubst %.svg,%.pdf,$(wildcard figures/*.svg))

.PHONY: all
all: $(FIGURES)
	mkdir -p build
	latexmk -xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build main.tex

figures/%.pdf: figures/%.svg
	rsvg-convert --format pdf --output "$@.tmp" "$<" && mv "$@.tmp" "$@"
