---
title: "Why tilting a sticky-walled potential well still widens its spectral gap: An introduction to Robin gaps at negative couplings"
description: "A plain-language introduction: even when negative boundary conditions destabilize the walls via a sign flip in the 1 + 2*alpha boundary comparison below -1/2, any nonconstant integrable convex potential strictly widens the gap between the two lowest energy levels."
author: "Michaël Perreault"
date: "2026-12-30"
format: "article"
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "Latin Modern Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
toc: false
header_footer_policy: "all"
footer: "© 2026 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H}
header_title: "Tilting a sticky-walled quantum well"
---

**Abstract.** A quantum particle in a one-dimensional box has a lowest energy level and a first excited level. The difference between their two energies is called the fundamental gap. When the endpoints are clamped or left free, adding any nonconstant bowl-shaped (convex) potential strictly widens this gap. When the endpoints pull the wave function outward instead of holding it back, corresponding to a negative Robin parameter, classical weighted integral comparisons already avoid ground-state log-concavity (noting that the free ground state curves upward for every $\alpha < 0$), yet the boundary factor $1 + 2\alpha$ in the identity of Andrews, Clutterbuck, and Hauer loses its stabilizing sign below $\alpha = -1/2$. This introduction explains how an endpoint balance identity at a global minimum and a two-mode matrix estimate still force the gap to widen for every real coupling and every nonconstant integrable convex potential. It accompanies a research paper that contains the proofs.

**Keywords.** Fundamental gap; quantum particle; Robin boundary conditions; convex potentials; negative coupling.

*Version 1.0.1, 2026-12-30. DOI: [doi:10.5281/zenodo.25798694](https://doi.org/10.5281/zenodo.25798694). This text is licensed under CC BY 4.0.*

# The two lowest energy levels {#sec.tones}

Stretch a quantum particle along the interval $[-1, 1]$, and let it feel a background potential landscape $V(x)$. Its pure standing waves have discrete energy levels $\lambda_1 < \lambda_2 < \lambda_3 < \cdots$. The difference $\lambda_2 - \lambda_1$ is the *fundamental gap* (unlike frequency gaps on positive vibrating strings, Robin energies at negative coupling can be negative, while energy differences remain invariant under constant shifts of $V$).

How the wave function behaves at the ends $x = \pm 1$ is set by a boundary number $\alpha$. In the Dirichlet limit $\alpha \to +\infty$, the ends are clamped tight; when $\alpha = 0$, the ends slide freely (Neumann conditions). In both classical cases, Richard Lavine proved in 1994 that placing any nonconstant convex potential $V(x)$ on the interval makes the fundamental gap strictly larger than for a flat floor $V \equiv 0$, with equality only when $V$ is constant [Lav94].

Why does a symmetric bowl widen the gap? Intuitively, the second standing wave $u_2$ has a node near the middle and sits closer to the walls than a symmetric center-peaked ground state $u_1$, so raising the potential near the edges pushes $\lambda_2$ up more than $\lambda_1$.

# When the walls pull outward {#sec.pull}

What happens when $\alpha$ turns negative? In the Robin boundary law $u'(-1) = \alpha u(-1)$ and $u'(1) = -\alpha u(1)$, a negative $\alpha$ means the slope tilts *away* from zero at both boundaries. Instead of pinning the wave down, the walls pull the wave outward.

For continuous convex potentials with mild negative couplings ($-1/2 \le \alpha < 0$), Ben Andrews, Julie Clutterbuck, and Daniel Hauer proved in 2020 that nonconstant convex potentials strictly widen the fundamental gap [ACH20], using a weighted integral identity that already avoids ground-state log-concavity. Even though $(\log p_1)'' > 0$ already holds for the zero-potential ground state `cosh` at every $\alpha < 0$, the boundary factor $1 + 2\alpha$ in their weighted identity vanishes at $\alpha = -1/2$ and reverses sign below $-1/2$.

![Left: for negative Robin coupling $\alpha = -2$, the ground state clings to both endpoints and curves upward. Right: tilting the potential by $V(x) = a x$ strictly increases the fundamental gap above its zero-potential baseline.\label{fig:intro}](figures/fig1_robin_gap_intro.pdf){width=96%}

<!-- audio-description
Figure 1 has two panels. Left panel shows the normalized ground-state wave u1(x) on [-1, 1] at alpha = -2 for a = 0 (solid blue symmetric cosh curve rising sharply toward both boundaries) and tilted a = 0.4 (dashed vermilion curve leaning higher on the left wall). Right panel plots the fundamental gap lambda_2 - lambda_1 against tilt slope a from 0 to 2.2 for alpha = -0.6 (solid blue), -1.0 (dashed green), and -2.0 (dash-dot vermilion), each rising strictly above its dotted horizontal zero-tilt baseline.
-->

Figure \ref{fig:intro} shows both effects at once: the wall-clinging ground state on the left, and the gap widening under an affine tilt $V(x) = a x$ on the right.

# Why tilting cannot shrink the gap {#sec.tilt}

By a general convexity reduction, checking all convex potentials reduces first to checking straight-line tilts $V(x) = a x$. Suppose for a moment that some positive global minimizer $a > 0$ could push the gap below or down to the flat-floor gap $G = E_2 - E_1$. Looking at that lowest point of the gap curve $g(a)$ forces two exact balance rules: the total probabilities of $u_1^2$ and $u_2^2$ are both one, and the derivative $g'(a) = 0$ means their centers of mass coincide. Because $u_2 / u_1$ increases strictly across the interval, $u_2^2 - u_1^2$ must be positive near both walls and negative in the middle.

Integrating a simple energy balance across $[-1, 1]$ relates the two endpoint heights of $u_2^2 - u_1^2$ to the slope $a$. Since the ground state is heavier on the lower left wall ($x = -1$) than on the right wall ($x = 1$), the right-hand coefficient $\lambda_2 + \alpha^2 - a$ cannot go negative. That single observation traps any putative bad global minimizer $a > 0$ inside a small uniform window:
$$0 < a < E_2 + \alpha^2 < 1.7 \qquad \text{for every } \alpha \le -\frac{1}{2}.$$
Even as $|\alpha|$ grows large and the flat-floor gap $G$ shrinks exponentially fast, the dangerous slope window never grows beyond $1.7$.

Once $a$ is trapped below $1.7$, we only need to control two things: how strongly the tilt $a x$ mixes the first two free states $p_1$ and $p_2$, and how far away the third free state $p_3$ sits. Comparing the free energy on $x p_j$ against testing the weak equation with $x^2 p_j$ cancels the negative boundary terms completely and gives two exact sum rules establishing the mixing bound $X^2 > 0.23$ (where $X = |\langle p_2, x p_1 \rangle|$), while direct free root separation keeps $H = E_3 - E_2$ strictly above $5.76$ for every $\alpha \le -1/2$.

Splitting the energy matrix into the two-dimensional space spanned by $p_1, p_2$ and all higher states $p_3, p_4, \dots$ produces a $2 \times 2$ Schur-complement test. Across the entire range $0 < a \le 1.7$ and $\alpha \le -1/2$, that matrix stays strictly positive, forcing $\lambda_2$ strictly above the two-state shift $E_2 - d$ while $\lambda_1 \le E_1 - d$. Consequently $g(a) > E_2 - E_1 = G$, ruling out any bad minimum.

# Extending from lines to all convex bowls {#sec.bowls}

To pass from straight lines $a x$ to any nonconstant integrable convex potential $V$, one considers two cases. If $V(x) = m x + c$ ($m \neq 0$) is straight-line affine, its gap reduces immediately to a nonzero tilt $m x$. For any curved (non-affine) convex bowl $V$, one minimizes the gap of $a x + t V$ over all slopes $a \in \mathbb{R}$ and mixtures $t \in [0, 1]$. For huge $|a|$, scaling near the lower endpoint turns the problem into a half-line Airy equation whose gap grows like $a^{2/3}$, so a global minimum $(a_*, t_*)$ must exist. At any minimum with $t_* > 0$, $u_2^2 - u_1^2$ again changes sign twice at two interior points $x_1 < x_2$. Subtracting the straight chord through $(x_1, V(x_1))$ and $(x_2, V(x_2))$ from $V$ leaves $(V - L)(u_2^2 - u_1^2) \ge 0$ everywhere (and strictly positive on a set of positive measure since $V$ is non-affine), so reducing $t$ lowers the gap and forces $t_* = 0$.

# Scope {#sec.scope}

The theorem covers one-dimensional intervals with symmetric Robin boundary conditions for every real parameter $\alpha$ and every integrable convex potential. Non-convex potentials, unequal Robin parameters at the two endpoints, and higher-dimensional domains where negative Robin couplings can cause the gap to collapse [Kie23] lie outside the scope of this work.

# Concluding remarks {#sec.conclusion}

Even when strongly negative Robin walls make the free ground state curve upward and defeat the $1 + 2\alpha$ boundary comparison, the fundamental gap of a one-dimensional Schrödinger operator with an integrable convex potential is still uniquely minimized by constant potentials. A single endpoint virial ceiling, boundary-canceling sum rules, and a two-mode Schur complement settle the gap across all $\alpha \le -1/2$.

# Acknowledgements {#sec.ack .unnumbered}

We are grateful to Ben Andrews, Julie Clutterbuck, and Daniel Hauer, whose work in *The fundamental gap for a one-dimensional Schrödinger operator with Robin boundary conditions* [ACH20] led us to the problem of negative couplings on which the paper is built.

# Use of AI {#sec.ai .unnumbered}

Gemini (Google), ChatGPT (OpenAI), Grok (xAI) and Qwen (Alibaba) were used in December 2026, under the author's direction, for drafting, figures and checks.

# Read the research paper {#sec.read .unnumbered}

This introduction accompanies the research paper *The Fundamental Gap of One-Dimensional Robin Schrödinger Operators with Convex Potentials Across Negative Couplings* (Version 1.0, 2026-12-29), archived with the Lean 4 formalization, zero-`libm` C99 interval certifier, and 50-digit verification scripts at https://github.com/mik-tf/robin-schrodinger-fundamental-gap-negative-coupling.

# References {#sec.refs .unnumbered}

- **[ACH20]** B. Andrews, J. Clutterbuck, D. Hauer, *The fundamental gap for a one-dimensional Schrödinger operator with Robin boundary conditions*, Proc. Amer. Math. Soc. **149** (2021), no. 4, 1481-1493, doi:10.1090/proc/15140, arXiv:2002.06900.
- **[Kie23]** D. Kielty, *Degeneration of the spectral gap with negative Robin parameter*, Math. Nachr. **296** (2023), no. 11, 5305-5321, doi:10.1002/mana.202200121, arXiv:2105.02323.
- **[Lav94]** R. Lavine, *The eigenvalue gap for one-dimensional convex potentials*, Proc. Amer. Math. Soc. **121** (1994), no. 3, 815-821, doi:10.2307/2160281.
