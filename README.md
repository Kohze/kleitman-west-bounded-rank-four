# Bounded frontiers at rank four

**Robin Gounder** (Vaionex Corporation) and **Samuel Schmidt** (Vaionex Corporation and Cornell University)  
Research preprint · 30 December 2026 · [v1.1.0](https://github.com/Kohze/kleitman-west-bounded-rank-four/releases/tag/v1.1.0) · [Correspondence](mailto:robin@vaionex.com)

[PDF](https://github.com/Kohze/kleitman-west-bounded-rank-four/releases/download/v1.1.0/Bounded-Frontiers-at-Rank-Four.pdf) · [LaTeX](https://github.com/Kohze/kleitman-west-bounded-rank-four/blob/v1.1.0/Bounded-Frontiers-at-Rank-Four.tex) · [BibTeX](https://github.com/Kohze/kleitman-west-bounded-rank-four/blob/v1.1.0/Bounded-Frontiers-at-Rank-Four.bib) · [Download all files](https://github.com/Kohze/kleitman-west-bounded-rank-four/releases/download/v1.1.0/Bounded-Frontiers-at-Rank-Four-source.zip)

A bounded number of generators for every shifted optimal family of four-sets implies a polynomial search with an unspecified exponent.

The explicit search is quasipolynomial and eventual. The proof uses the companion decomposition, the clique extension formula and the triple frontier result.

## Changes in v1.1.0

Defines the cap using all earlier minimal missing pairs, gives a counterexample to omitting a pair and clarifies the deletion offset. [Previous edition](https://github.com/Kohze/kleitman-west-bounded-rank-four/releases/tag/v1.0.0).

## Formal checks

The checks cover cell formulas, limiting price comparisons, slope inequalities and pair-count margins. The structural and asymptotic arguments remain on paper.

[FourFrontiers.lean](https://github.com/Kohze/kleitman-west-bounded-rank-four/blob/v1.1.0/lean/FourFrontiers.lean) (19)

The [Lean log](https://github.com/Kohze/kleitman-west-bounded-rank-four/blob/v1.1.0/evidence/lean.txt) records 19 axiom reports, module source hashes and the kernel replay. The formalized declarations cover selected steps.

## Reproduce the checks

First check the unmodified source archive from its top-level directory with `python -B verify.py`. This verifies the manifest and the recorded reports. Use a fresh copy for the remaining commands because some regenerate files. Use Python 3.11 with assertions enabled. The original numerical checks use only the standard library.

```text
python -B checks/four_frontiers.py
```

The program constructs small systems of four-sets and recounts the edges. It then tests all triangular stacks in the stated local range by evaluating the envelope of the two comparison functions.

To repeat the kernel replay, use Lean 4.34.1 with a [built Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612) including dependencies in .lake/packages. The optional argument `--prefix` accepts the Lean installation directory containing bin.

```text
python -B checks/replay.py --mathlib PATH_TO_BUILT_MATHLIB
```

## Additional checks in v1.1.0

Run from the [audit directory](https://github.com/Kohze/kleitman-west-bounded-rank-four/tree/v1.1.0/audit) of a fresh source copy using Python 3.11 with assertions enabled. The output files are supplied. Some commands regenerate them.

The extra calculations use the versions in [requirements.txt](https://github.com/Kohze/kleitman-west-bounded-rank-four/blob/v1.1.0/requirements.txt). The finite comparisons test centered scores by direct incidence counts. They do not prove the asymptotic statements.

```text
python -B residuals.py
```

## Build the paper

Run the following command three times with a TeX installation including newtx and microtype.

```text
pdflatex -interaction=nonstopmode -halt-on-error Bounded-Frontiers-at-Rank-Four.tex
```

## Generative AI disclosure

OpenAI Codex contributed substantially to the mathematical development, checking, literature search, writing, formalization and numerical tests. This preprint awaits independent mathematical and author review.
