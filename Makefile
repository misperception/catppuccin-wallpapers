.DEFAULT_GOAL := all

.PHONY: templates
templates: $(wildcard templates/*.tera)
	@for template in templates/*.tera; do \
		echo "Creating files from \"$$template\"..."; \
		whiskers "$$template"; \
	done

TARGETS := latte frappe macchiato mocha
.PHONY: $(TARGETS)

latte: $(wildcard */latte/*.svg)
frappe: $(wildcard */frappe/*.svg)
macchiato: $(wildcard */macchiato/*.svg)
mocha: $(wildcard */mocha/*.svg)

$(TARGETS): templates
	@for file in */$@/*.svg; do \
		name=$$(basename -s ".svg" "$$file"); \
		echo "Rasterising \"$$file\"..."; \
		inkscape -o "$$name/$@/$$name-$@.png" "$$file" 2>/dev/null;  \
	done

.PHONY: all
all: $(TARGETS)

.PHONY: clean
clean:
	@for bg in $$(basename -s ".tera" templates/*); do \
		rm -rf "$$bg"; \
	done

.PHONY: previews
previews: $(TARGETS)
	@for bg in $$(basename -s ".tera" templates/*); do \
		echo "Creating preview for \"$$bg\"..."; \
		echo -n $(TARGETS) | xargs -d " " -I % echo "$$bg/%/$$bg-%.png" | xargs catwalk -o "$$bg/preview.png"; \
	done
