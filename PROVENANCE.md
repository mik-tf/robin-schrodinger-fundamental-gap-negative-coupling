# Provenance

Author model family: Gemini (Google)
Referee model family: ChatGPT (OpenAI), Grok (xAI)
Priority auditor model family: ChatGPT (OpenAI)

## Commit log

| Date (UTC) | Commit | Milestone |
|---|---|---|
| 2026-12-30 | 375bb37e8 | Initial manuscript, Lean 4.36.0 proof, zero-libm C99 certifier, 50-digit checks, and PDFs |
| 2026-12-30 | `54507c28c` | Round 1 Astra audit revisions: all-alpha L^1 convex closure, Airy span liminf, 8b^2 e^(-2b) asymptotic, Lean/C99/Python hardening |
| 2026-12-30 | `fbf2ca8b1` | Round 2 minor revisions: [ACH20] 1+2*alpha mechanism, (13) attribution, k_0 slope, limit order before (30), .lake gitignore, C99 rational thresholds |
| 2026-12-30 | `91fb8c0ec` | Round 3 minor revisions: companion intro precision, G_free(b) notation, Fig 1 shooting label, C99 17/10 interval, paper.json diagnostics |
| 2026-12-30 | `b60903c0b` | Cite [ACH20, Theorem 1.2], add MT-365 figure prose, separate Table 1 certificates/diagnostics, clean Makefile/search logs |

## Authorship

- Idea and mathematical direction: Michaël Perreault (with consent of all named authors).
- AI assistance: disclosed in the paper's `Use of AI` section using canonical product-family names (`Gemini (Google)`, `ChatGPT (OpenAI)`, `Grok (xAI)`, `Qwen (Alibaba)`), checked by independent cross-family referees (`MT-431`).

## Unformalized-Prose Lemma Inventory

| Lemma / Result | Status (new or cited) | Why not in Lean/C99 | Checked by independent referee family |
|---|---|---|---|
| KLMN / quadratic-form compactness & self-adjointness on H^1(-1,1) for V in L^1((-1,1)) | cited | Infinite-dimensional Sobolev embedding and form-boundedness (Kato) outside standalone Lean 4 zero-Mathlib kernel | ChatGPT (OpenAI), Grok (xAI) |
| Boundary regularity, simplicity of eigenvalues, and Sturm oscillation / crossing count | cited | Infinite-dimensional Sturm-Liouville ODE theory outside finite-algebra Lean kernel | ChatGPT (OpenAI), Grok (xAI) |
| Endpoint virial identity (13) and crossing asymmetry for affine potentials | cited | Adapted from [ACH20, Lemmas 5.1, 5.3, 5.5 and (6.1)-(6.6)] | ChatGPT (OpenAI), Grok (xAI) |
| Bad-minimum virial slope ceiling inference a < E_2 + b^2 < 1.7 (Step 1) | new | Analytic deduction from (14) and E_2 + b^2 > 0 at a positive global minimizer g(a) <= G; algebraic core and Taylor-19 ceiling formalized in Lean 4 | ChatGPT (OpenAI), Grok (xAI) |
| Elementary weak-form sum rule identity Q_{0,-b}[x p_j] - E_j ||x p_j||^2 = 1 and ||x p_1||^2 > 1/3 | cited | Boundary-canceling form test on H^1((-1,1)) and Chebyshev association inequality | ChatGPT (OpenAI), Grok (xAI) |
| Parity-resolved free spectral bounds (H > 5.76, X^2 > 0.23, ||Q x P||^2 <= 2/H, Step 2) | new | Infinite Hilbert-space Parseval decomposition and branch root estimates; algebraic core formalized in Lean 4 and intervals certified in C99 | ChatGPT (OpenAI), Grok (xAI) |
| Codimension-one min-max Schur complement reduction to infinite free tail (Step 3) | new | Infinite-dimensional spectral decomposition of H_0 on span{p_1, p_2}^perp; finite 2x2 Schur inequality formalized in Lean 4 | ChatGPT (OpenAI), Grok (xAI) |
| Affine Airy half-line scaling | cited | Standard scaling from [Lav94, Lemma 3.2] and [ACH20, Lemma 6.2] | ChatGPT (OpenAI), Grok (xAI) |
| Continuous convex-to-linear gap reduction across real couplings | cited | Continuous case established in [ACH20, Theorem 1.2]; extended here to L^1((-1,1)) via uniform Airy trace/tightness bounds and (31)-(33) | ChatGPT (OpenAI), Grok (xAI) |
| Uniform L^1 two-parameter Airy coercivity and integrable L^1 convex secant strictness (Step 4) | new | Uniform endpoint trace control, diagonal R -> infinity tightness / weak H^1_loc min-max on span{v_1, v_2}, and L^1 convex strictness; discrete chord formalized in Lean 4 | ChatGPT (OpenAI), Grok (xAI) |

## Cross-Family Adversarial Priority Audit

- Auditor model family: ChatGPT (OpenAI)
- Adjacent works audited (proof bodies and intermediate estimates checked): [ACH20] (arXiv:2002.06900 / doi:10.1090/proc/15140), [AK20] (arXiv:2006.00308 / doi:10.1063/5.0015671), [Kie23] (arXiv:2105.02323 / doi:10.1002/mana.202200121), [Lav94] (doi:10.2307/2160281), [AC11] (doi:10.1090/S0894-0347-2011-00699-1), [Hor03] (doi:10.1090/S0002-9939-02-06637-6), and [AB89] (doi:10.1090/S0002-9939-1989-0942630-X).
- Scope note: Inspected full proof bodies and intermediate estimates of the cited literature during the independent ChatGPT (OpenAI) round-1 and round-2 cross-family priority audits, not merely title/abstract keyword searches. Specifically verified:
  - [ACH20] (page 2, Theorems 1.2 and 1.3, Sections 4 to 6): assumes continuous potentials on [-1,1] and explicitly avoids log-concavity; Theorem 1.2 reduces continuous convex potentials to affine ones across all real alpha, while Theorem 1.3 and (6.7) carry boundary factor 1 + 2*alpha (which vanishes at -1/2 and reverses sign for alpha < -1/2), leaving the affine and full comparison open for alpha < -1/2.
  - [AK20] (Sections 3, 4 and 7): proves free-gap monotonicity for symmetric data including negative couplings (Theorem 1.2 / Corollary 1.3), minimizer variation toward a chord (Theorem 1.4), and poses Conjecture 3.1 (convex or centered single-well) for all parameters; only the convex branch is claimed here. Also inspected Ahrami and El Allali ((1.2), Theorems 3.2 and 3.3), whose asymmetric boundary hypothesis zeta < 0 excludes symmetric negative couplings eta = zeta = 2b/pi > 0.
  - [Lav94] (pp. 817 to 820, Lemmas 3.2 and 3.3): introduces evolving chord reduction, Airy a^(2/3) scaling, and weighted virial identities for Dirichlet and Neumann data only, without negative Robin destabilization.
  - [Kie23] (Theorem 2, Lemma 3 and Section 5), [AC11] (Sections 2 to 4), [Hor03] (Lemma 2.1 and Section 3), and [AB89] (Proposition 1 and Theorem 1): inspected proof bodies and confirmed none establishes the fixed-interval affine bad-minimum virial slope ceiling, parity-resolved free sum rules, and 2x2 Schur complement closure across all b >= 1/2.
- Verdict: CLEAR
