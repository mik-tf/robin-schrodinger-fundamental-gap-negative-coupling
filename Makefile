PYTHON ?= python3
MDTEXPDF ?= mdtexpdf
PAPER_PDF := robin-schrodinger-fundamental-gap-negative-coupling.pdf
PUBLIC_INPUTS := README.md Makefile PROVENANCE.md references.bib paper.md $(PAPER_PDF) \
	intro/intro.md intro/intro.pdf intro/figures/fig1_robin_gap_intro.pdf intro/figures/fig1_robin_gap_intro.png \
	figures/make_figures.py figures/fig1_affine_closure.pdf figures/fig1_affine_closure.png \
	figures/fig2_convex_chord.pdf figures/fig2_convex_chord.png \
	code/requirements.txt code/verify_robin_gap.c code/run_c99.sh code/verify_robin_gap.py code/run_all.py \
	c99_cert/run_c99.sh scripts/verify_50digit.py \
	lean/AxiomsCheck.lean lean/Challenge.lean lean/RobinGapNeg.lean lean/lakefile.toml lean/lean-toolchain \
	lean/RobinGapNeg/Basic.lean lean/RobinGapNeg/Theorems.lean \
	results/c99_certify.txt results/verify_exact.txt results/mpmath_crosscheck.txt \
	results/boundary_scan.txt results/verify_sabotage.txt results/lean_check.txt

.PHONY: all c99 check mpmath scan sabotage figures pdf lean sums verify-sums clean

all: c99 check mpmath scan sabotage figures pdf

c99:
	@mkdir -p results
	bash code/run_c99.sh > results/c99_certify.txt || { rm -f results/c99_certify.txt; exit 1; }
	@tail -n 8 results/c99_certify.txt

check:
	@mkdir -p results
	$(PYTHON) -I code/verify_robin_gap.py --exact > results/verify_exact.txt || { rm -f results/verify_exact.txt; exit 1; }
	@tail -n 3 results/verify_exact.txt

mpmath:
	@mkdir -p results
	$(PYTHON) -I code/verify_robin_gap.py --mpmath > results/mpmath_crosscheck.txt || { rm -f results/mpmath_crosscheck.txt; exit 1; }
	@tail -n 3 results/mpmath_crosscheck.txt

scan:
	@mkdir -p results
	$(PYTHON) -I code/verify_robin_gap.py --scan > results/boundary_scan.txt || { rm -f results/boundary_scan.txt; exit 1; }
	@tail -n 3 results/boundary_scan.txt

sabotage:
	@mkdir -p results
	$(PYTHON) -I code/verify_robin_gap.py --sabotage > results/verify_sabotage.txt || { rm -f results/verify_sabotage.txt; exit 1; }
	@tail -n 3 results/verify_sabotage.txt

figures:
	$(PYTHON) -I figures/make_figures.py

pdf: $(PAPER_PDF) intro/intro.pdf

$(PAPER_PDF): paper.md $(wildcard figures/*.pdf)
	$(MDTEXPDF) convert --read-metadata $< $@ < /dev/null

intro/intro.pdf: intro/intro.md $(wildcard intro/figures/*.pdf)
	cd intro && $(MDTEXPDF) convert --read-metadata intro.md intro.pdf < /dev/null

lean:
	cd lean && lake build && lake env lean AxiomsCheck.lean && ulimit -s unlimited && lake env leanchecker RobinGapNeg

sums:
	printf '%s\n' $(PUBLIC_INPUTS) | LC_ALL=C sort | xargs sha256sum > results/SHA256SUMS

verify-sums:
	sha256sum -c --quiet results/SHA256SUMS

clean:
	rm -f $(PAPER_PDF) intro/intro.pdf
