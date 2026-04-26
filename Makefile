.PHONY: build clean

build:
	latexmk -pdf -interaction=nonstopmode resume-primary.tex

clean:
	latexmk -c
	rm -f resume-primary.pdf

.DEFAULT_GOAL := build
