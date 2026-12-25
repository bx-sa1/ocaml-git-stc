OCAMLFIND ?= ocamlfind
OCAMLOPT := $(OCAMLFIND) ocamlopt

BUILD_DIR := build
SRC_DIR := src

PKGS := containers nocrypto hex
PKGFLAG := $(patsubst %,-package %,$(PKGS))
WARNINGS  := -w +a-4-9-40-41-42-44-45-70
OFLAGS    := -g $(WARNINGS) -I $(BUILD_DIR) $(PKGFLAG)

SRCS := $(wildcard $(SRC_DIR)/*.ml)
OBJS := $(patsubst $(SRC_DIR)/%.ml,$(BUILD_DIR)/%.cmx,$(SRCS))

.PHONY: all clean merlin
all: .prog merlin

.prog: $(OBJS)
	$(OCAMLOPT) $(PKGFLAG) -linkpkg $^ -o $@

$(BUILD_DIR)/%.cmx: $(SRC_DIR)/%.ml | $(BUILD_DIR)
	$(OCAMLOPT) $(OFLAGS) -c -o $@ $<

$(BUILD_DIR):
	@mkdir -p $@

clean:
	rm -rf $(BUILD_DIR) .prog .merlin

merlin: .merlin

.merlin: Makefile
	@printf "%s\n" \
	"B $(BUILD_DIR)" \
	"S $(SRC_DIR)" \
	"PKG $(PKGS)" > $@
	@echo "wrote $@"
