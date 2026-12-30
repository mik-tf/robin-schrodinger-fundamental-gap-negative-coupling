# The Fundamental Gap of One-Dimensional Robin Schrödinger Operators with Convex Potentials Across Negative Couplings

Michaël Perreault, ORCID [0009-0003-0017-7658](https://orcid.org/0009-0003-0017-7658), Independent researcher.

Version 1.0.1, 2026-12-30. (DOI: [10.5281/zenodo.25798694](https://doi.org/10.5281/zenodo.25798694))

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25798694.svg)](https://doi.org/10.5281/zenodo.25798694)

For every real Robin parameter `alpha` (completing the destabilizing regime `alpha < -1/2` beyond Andrews, Clutterbuck, and Hauer) and every integrable convex potential `V` on `(-1, 1)`, the fundamental spectral gap `lambda_2(V; alpha) - lambda_1(V; alpha)` of `-u'' + V u` with symmetric Robin conditions `u'(-1) = alpha u(-1)` and `u'(1) = -alpha u(1)` satisfies `gap(V; alpha) >= gap(0; alpha)`, with equality if and only if `V` is constant almost everywhere.

## Main result

- **All real couplings `alpha in R`:** Combines the theorem of Andrews, Clutterbuck, and Hauer (`alpha >= -1/2`) with a direct four-step proof for all `alpha <= -1/2` (`b = -alpha >= 1/2`), avoiding ground-state log-concavity entirely.
- **Four-step proof:** (1) `w = 1` virial identity yields the uniform slope ceiling `a < E_2 + b^2 < 1.7` at any putative affine minimizer; (2) weak form sum rules give `G <= pi^2/4 < 2.47`, `H = E_3 - E_2 > 5.76`, `E_4 > pi^2`, `X^2 >= 1/3 - 1/(E_4 - E_1) > 0.23`, and `||Q x P||^2 <= 2/H`; (3) two-dimensional free compression and a Schur complement bound certify `lambda_2 > E_2 - d` and `lambda_1 <= E_1 - d` for all `0 < a <= 1.7`; (4) Airy half-line coercivity and an `L^1` convex two-crossing chord reduction extend strictness to all non-constant integrable convex potentials.

## Contents

| Path | What it is |
|:--|:--|
| `paper.md`, `robin-schrodinger-fundamental-gap-negative-coupling.pdf` | the research paper |
| `intro/intro.md`, `intro/intro.pdf` | a plain-language introduction |
| `lean/` | standalone Lean 4.36.0 development (`0 sorry`, `Challenge.lean` verified) |
| `code/` | zero-libm C99 degree-21+ Taylor interval certifier and 50-digit Python verifier |
| `c99_cert/`, `scripts/` | entry-point wrappers to the C99 certifier and 50-digit verification suite |
| `figures/` | publication figures (`fig1_affine_closure`, `fig2_convex_chord`) |
| `results/` | archived C99, Python, boundary scan, sabotage, and Lean verification outputs |
| `references.bib` | BibTeX bibliography |
| `PROVENANCE.md` | authorship, verification boundaries, and priority audit record |

## Verification

```
pip install -r code/requirements.txt
make c99        # zero-libm strict C99 interval certifier (-O0 == -O2 == ASan+UBSan, FMA=0)
make check      # exact rational verification in Python fractions.Fraction
make mpmath     # 50-digit mpmath Airy shooting & L^1 convex checks
make scan       # adversarial boundary-hypothesis scan
make sabotage   # paired positive + 4 failing sabotage controls
make figures    # redraws PDF and PNG figures
make lean       # builds Lean 4.36.0 proofs and runs leanchecker
```

## Cite as

Michaël Perreault, *The Fundamental Gap of One-Dimensional Robin Schrödinger Operators with Convex Potentials Across Negative Couplings*, research paper, version 1.0.1, 2026. See `CITATION.cff`.

## Licenses

The text and figures are licensed under CC BY 4.0 (`LICENSE-paper.md`). The code and Lean 4 development are licensed under the MIT License (`LICENSE`).
