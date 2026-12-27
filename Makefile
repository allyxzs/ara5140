CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5140-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5140 demo
grafico:
	./bin/ara5140 grafico assets/grafico.svg
serve:
	./bin/ara5140 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5140 demo
	./bin/ara5140 grafico /tmp/ara5140-grafico.svg
	diff assets/grafico.svg /tmp/ara5140-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5140-bin
clean:
	rm -f bin/ara5140-bin
