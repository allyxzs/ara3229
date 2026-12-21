CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3229-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3229 demo
grafico:
	./bin/ara3229 grafico assets/grafico.svg
serve:
	./bin/ara3229 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3229 demo
	./bin/ara3229 grafico /tmp/ara3229-grafico.svg
	diff assets/grafico.svg /tmp/ara3229-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3229-bin
clean:
	rm -f bin/ara3229-bin
