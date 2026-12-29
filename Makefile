# SPDX-License-Identifier: MIT
# Needs: a C11 compiler, make, python3 (Cpy2 uses it to embed its standard library).
CPY2_DIR := third_party/cpy2
CPY2 ?= $(CURDIR)/$(CPY2_DIR)/bin/cpy2
RUNS ?= 7
export CPY2

all: cpy2 native

cpy2:
	@$(MAKE) --no-print-directory -C $(CPY2_DIR)

# profile-guided build of Cpy2; see docs/METHODOLOGY.md before comparing with it
cpy2-pgo:
	@$(MAKE) --no-print-directory -B -C $(CPY2_DIR) pgo

native:
	@sh native/build.sh

test: all
	@$(CPY2) tests/run.cpi

verify: all
	@./cpybench verify --profile test

verify-all: all
	@./cpybench verify --profile test && ./cpybench verify --profile small && \
	  ./cpybench verify --profile default --timeout 300

# everything a fresh clone should pass
check: test verify

quick: all
	@./cpybench run --profile small --runs 3 --out results/quick

bench: all
	@./cpybench run --runs $(RUNS)

clean:
	@rm -rf build results/latest results/quick
	@$(MAKE) --no-print-directory -C $(CPY2_DIR) clean
	@rm -f $(CPY2_DIR)/src/stdlib_data.c

.PHONY: all cpy2 cpy2-pgo native test verify verify-all check quick bench clean
