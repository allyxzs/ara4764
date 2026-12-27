CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4764-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4764 demo
grafico:
	./bin/ara4764 grafico assets/grafico.svg
serve:
	./bin/ara4764 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4764 demo
	./bin/ara4764 grafico /tmp/ara4764-grafico.svg
	diff assets/grafico.svg /tmp/ara4764-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4764-bin
clean:
	rm -f bin/ara4764-bin
