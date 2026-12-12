.PHONY: build build-primary build-platform build-all clean push deploy

build: build-all

build-primary:
	latexmk -pdf -interaction=nonstopmode resume-primary.tex

build-platform:
	latexmk -pdf -interaction=nonstopmode resume-platform.tex

build-all: build-primary build-platform

clean:
	latexmk -c
	rm -f resume-primary.pdf resume-platform.pdf

push:
	git add .
	git commit -m "Update resume" || true
	git push

deploy: build push

.DEFAULT_GOAL := build
