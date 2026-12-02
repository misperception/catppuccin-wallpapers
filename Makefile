.DEFAULT_GOAL := all

TARGETS := latte frappe macchiato mocha
.PHONY: $(TARGETS)

latte: $(wildcard */latte/*.svg)
frappe: $(wildcard */frappe/*.svg)
macchiato: $(wildcard */macchiato/*.svg)
mocha: $(wildcard */mocha/*.svg)

$(TARGETS):
	@for file in */$@/*.svg; do \
		name=$$(basename -s ".svg" "$$file"); \
		echo "Rasterising \"$$file\"..."; \
		inkscape -o "$$name/$@/$$name.png" "$$file"; \
	done

.PHONY: all
all: $(TARGETS)

.PHONY: clean
clean:
	@rm -rf */*/*.png
	@rm -rf */preview.png

.PHONY: previews
previews: $(TARGETS)
	@for bg in $$(basename -s ".svg" */*/*.svg | uniq); do \
		echo "Creating preview for \"$$bg\"..."; \
		echo -n $(TARGETS) | xargs -d " " -I % echo "$$bg/%/$$bg.png" | xargs catwalk -o "$$bg/preview.png"; \
	done
