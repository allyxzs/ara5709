CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5709-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5709 demo
grafico:
	./bin/ara5709 grafico assets/grafico.svg
serve:
	./bin/ara5709 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5709 demo
	./bin/ara5709 grafico /tmp/ara5709-grafico.svg
	diff assets/grafico.svg /tmp/ara5709-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5709-bin
clean:
	rm -f bin/ara5709-bin
