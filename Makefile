.PHONY: build clean push deploy

build:
	latexmk -pdf -interaction=nonstopmode resume-primary.tex

clean:
	latexmk -c
	rm -f resume-primary.pdf

push:
	git add .
	git commit -m "Update resume" || true
	git push

deploy: build push

.DEFAULT_GOAL := build
