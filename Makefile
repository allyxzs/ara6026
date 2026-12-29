CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6026-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6026 demo
grafico:
	./bin/ara6026 grafico assets/grafico.svg
serve:
	./bin/ara6026 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6026 demo
	./bin/ara6026 grafico /tmp/ara6026-grafico.svg
	diff assets/grafico.svg /tmp/ara6026-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6026-bin
clean:
	rm -f bin/ara6026-bin
