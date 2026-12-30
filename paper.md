---
title: "The Fundamental Gap of One-Dimensional Robin Schrödinger Operators with Convex Potentials Across Negative Couplings"
description: "For every real Robin boundary parameter, including the destabilizing regime below -1/2 where the boundary weighted-integral comparison factor 1+2*alpha reverses sign, and every integrable convex potential on (-1, 1), the fundamental gap is minimized uniquely by constant potentials."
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
header_title: "1D Robin fundamental gap for negative couplings"
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** Consider the one-dimensional Schrödinger operator $-u'' + V u$ on $(-1, 1)$ with symmetric Robin boundary conditions $u'(-1) = \alpha u(-1)$ and $u'(1) = -\alpha u(1)$, where $\alpha \in \mathbb{R}$ and $V \in L^1((-1, 1))$ is convex. Andrews, Clutterbuck, and Hauer proved that for continuous convex potentials with $\alpha \ge -1/2$, the fundamental gap $\lambda_2(V; \alpha) - \lambda_1(V; \alpha)$ is minimized by constant potentials via a weighted integral identity avoiding log-concavity whose boundary coefficient carries the factor $1 + 2\alpha$. Even though the free ground state is already log-convex for all $\alpha < 0$, at $\alpha = -1/2$ that boundary factor vanishes and reverses sign below $-1/2$. We prove that the comparison $\lambda_2(V; \alpha) - \lambda_1(V; \alpha) \ge \lambda_2(0; \alpha) - \lambda_1(0; \alpha)$ holds for every $\alpha \in \mathbb{R}$ and every convex $V \in L^1((-1, 1))$ (including unbounded endpoint-singular potentials), with equality if and only if $V$ is constant almost everywhere, thereby settling the convex branch of the one-dimensional Robin fundamental gap problem across all real couplings. The proof combines four elementary steps: a constant-weight virial identity forcing $a < 1.7$ at any putative affine minimizer, uniform free sum-rule estimates across all $b = -\alpha \ge 1/2$, a two-dimensional free compression with a Schur complement lower bound, and an Airy half-line coercivity and convex two-crossing chord reduction valid for all real $\alpha$.

**Keywords.** Fundamental gap; Robin boundary conditions; Schrödinger operator; convex potentials; negative coupling; virial identity; Schur complement; Lean 4.

**MSC 2020.** 34L15 (primary); 35P15, 47E05, 81Q10 (secondary).

*Version 1.0.1, 2026-12-30. DOI: [doi:10.5281/zenodo.25798694](https://doi.org/10.5281/zenodo.25798694). Research paper. The text is licensed under CC BY 4.0; the accompanying code is MIT-licensed.*

```{=latex}
\newtheorem{proposition}[theorem]{Proposition}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}
```

# Introduction {#sec.intro}

## The Robin fundamental gap problem {#sec.problem}

Let $\alpha \in \mathbb{R}$ and let $V \in L^1((-1, 1))$ be real-valued and convex on $(-1, 1)$. Consider the symmetric quadratic form on $H^1((-1, 1))$ given by
$$\mathcal{Q}_{V,\alpha}[u] = \int_{-1}^1 \bigl(u'(x)^2 + V(x)\,u(x)^2\bigr)\,dx + \alpha\bigl(u(-1)^2 + u(1)^2\bigr). \tag{1}$$
By the one-dimensional Sobolev trace inequality, the form $\mathcal{Q}_{V,\alpha}$ is closed, symmetric, and bounded from below on $H^1((-1, 1))$, and its associated self-adjoint Friedrichs realization $H_{V,\alpha}$ has compact resolvent and simple discrete spectrum $\lambda_1(V; \alpha) < \lambda_2(V; \alpha) < \lambda_3(V; \alpha) < \cdots$. Eigenfunctions $u \in \mathrm{Dom}(H_{V,\alpha}) \subset W^{2,1}((-1, 1)) \subset C^1([-1, 1])$ solve $-u'' + V u = \lambda u$ almost everywhere on $(-1, 1)$ subject to the Robin boundary conditions
$$u'(-1) = \alpha\,u(-1), \qquad u'(1) = -\alpha\,u(1). \tag{2}$$
Adding a constant to $V$ shifts every eigenvalue equally, leaving the fundamental spectral gap $\Gamma(V; \alpha) := \lambda_2(V; \alpha) - \lambda_1(V; \alpha)$ invariant.

For Dirichlet ($\alpha \to +\infty$) and Neumann ($\alpha = 0$) boundary conditions on an interval, Lavine [Lav94] proved that the fundamental gap for any convex potential is at least the zero-potential gap, with equality only for constant potentials. In higher dimensions, Andrews and Clutterbuck [AC11] proved the full Dirichlet fundamental gap conjecture for convex domains and convex potentials using two-point modulus-of-concavity estimates for $\log u_1$. Andrews, Clutterbuck, and Hauer [ACH20] extended the one-dimensional Robin gap comparison to continuous convex potentials for $\alpha \ge -1/2$ on $(-1, 1)$ (equivalently $\alpha \ge -1/L$ on an interval of length $L$) using a weighted integral identity that already avoids ground-state log-concavity. Even though $(\log p_1)'' = k_1^2 \mathrm{sech}^2(k_1 x) > 0$ already holds for all $\alpha < 0$ (whereas confining convex potentials such as $M x^2$ can bend downward near $0$), the boundary factor $1 + 2\alpha$ in [ACH20, eq. (6.7)] loses its stabilizing sign precisely below $\alpha = -1/2$, leaving $\alpha < -1/2$ open.

## Main results {#sec.results}

We close the remaining regime $\alpha \le -1/2$ completely, establishing the comparison for all real couplings.

```{=latex}
\begin{theorem}[All-coupling Robin fundamental gap]\label{thm:main}
```

For every $\alpha \in \mathbb{R}$ and every convex potential $V \in L^1((-1, 1))$,
$$\lambda_2(V; \alpha) - \lambda_1(V; \alpha) \ge \lambda_2(0; \alpha) - \lambda_1(0; \alpha) =: G(\alpha), \tag{3}$$
with equality if and only if $V$ is constant almost everywhere on $(-1, 1)$.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.main
label: PROVED
-->

Because the strict affine comparison $g(a) > G$ ($a \neq 0$) for $\alpha \ge -1/2$ ($b \le 1/2$) is already given by [ACH20, Theorem 1.3], and Section \ref{sec.step4} extends any affine comparison directly to arbitrary integrable convex potentials $V \in L^1((-1, 1))$ for every fixed real $\alpha \in \mathbb{R}$, Theorem \ref{thm:main} reduces to proving the affine theorem across $\alpha \le -1/2$ together with the general $L^1$-convex extension of Step 4. Throughout Sections \ref{sec.step1} through \ref{sec.step3} we write $b := -\alpha \ge 1/2$, denote by $(E_j, p_j)_{j \ge 1}$ the $L^2([-1, 1])$-orthonormal eigenpairs of the free operator $H_{0,-b}$, set $G := E_2 - E_1$, $H := E_3 - E_2$, and $X := |\langle p_2, x p_1 \rangle|$, and write $g(a) := \lambda_2(a x; -b) - \lambda_1(a x; -b)$ for the gap of an affine potential $V(x) = a x$. In Section \ref{sec.step4}, $b = -\alpha \in \mathbb{R}$ is arbitrary.

```{=latex}
\begin{theorem}[Affine closure for $b \ge 1/2$]\label{thm:affine}
```

For every $b \ge 1/2$ and every $a \in \mathbb{R} \setminus \{0\}$,
$$g(a) = \lambda_2(a x; -b) - \lambda_1(a x; -b) > E_2 - E_1 = G. \tag{4}$$

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.affine
label: PROVED
certificate: results/c99_certify.txt
-->

The proof of Theorem \ref{thm:affine} rests on uniform free estimates that do not divide by $G$ (which decays like $O(b^2 e^{-2b})$ as $b \to \infty$).

```{=latex}
\begin{proposition}[Uniform free estimates across $b \ge 1/2$]\label{prop:free}
```

For all $b \ge 1/2$, the free Robin eigenpairs $(E_j, p_j)_{j \ge 1}$ satisfy:
$$E_2 + b^2 < 1.7, \qquad G \le \frac{\pi^2}{4} < 2.47, \qquad H > 5.76, \qquad E_4 > \pi^2, \tag{5}$$
together with the weak form sum-rule estimates
$$X^2 \ge \frac{1}{3} - \frac{1}{E_4 - E_1} > 0.23, \qquad G X^2 \le 1, \qquad \|Q x P\|^2 \le \frac{2}{H}, \tag{6}$$
where $P$ is the orthogonal projector onto $\mathrm{span}\{p_1, p_2\}$ and $Q = I - P$.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop.free
label: PROVED
certificate: results/c99_certify.txt
-->

Combining Theorem \ref{thm:affine} with uniform Airy half-line coercivity and an integrable convex two-crossing chord reduction yields the full nonlinear result for $\alpha \le -1/2$.

```{=latex}
\begin{theorem}[Convex potentials for $\alpha \le -1/2$]\label{thm:neg}
```

For every $\alpha \le -1/2$ and every convex potential $V \in L^1((-1, 1))$,
$$\lambda_2(V; \alpha) - \lambda_1(V; \alpha) \ge G(\alpha), \tag{7}$$
with strict inequality unless $V$ is constant almost everywhere on $(-1, 1)$.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.neg
label: PROVED
-->

## Relation to earlier work {#sec.related}

Fundamental gap estimates for convex potentials go back to Singer, Wong, Yau, and Yau [SWYY85] and Ashbaugh and Benguria [AB89] (for symmetric single-well potentials), followed by Lavine's exact theorem [Lav94] for Dirichlet and Neumann conditions on an interval (introducing evolving chords, Airy $a^{2/3}$ scaling, and weighted virial identities). Following the landmark multidimensional Dirichlet theorem of Andrews and Clutterbuck [AC11], Andrews, Clutterbuck, and Hauer [ACH20] analyzed one-dimensional Robin operators on $(-1, 1)$, establishing endpoint-sign crossing lemmas (Lemmas 5.1 and 5.3), the constant-weight endpoint identity (Lemma 5.5 and (6.1)-(6.6)), affine Airy scaling (Lemma 6.2), and the continuous convex-to-linear reduction across all real $\alpha$ ([ACH20, Theorem 1.2]), while proving $\Gamma(V; \alpha) \ge G(\alpha)$ for continuous convex potentials when $\alpha \ge -1/2$ via the weighted identity (6.7) carrying the boundary factor $1 + 2\alpha$. Here we supply a self-contained proof of the $L^1((-1,1))$ convex extension together with the missing affine comparison and Schur closure across $b = -\alpha \ge 1/2$. Ashbaugh and Kielty [AK20] proved spectral-gap monotonicity for free Robin problems including negative symmetric parameters (Theorem 1.2 and Corollary 1.3), developed minimizer perturbation toward a chord (Theorem 1.4), obtained sharp single-well bounds bridging Neumann and Dirichlet couplings, and posed Conjecture 3.1 asking whether the convex (or centered single-well) gap inequality persists for all negative couplings. Theorem \ref{thm:main} settles the convex branch of Ashbaugh-Kielty Conjecture 3.1 across all $\alpha \in \mathbb{R}$. For negative Robin parameters in higher dimensions, Kielty [Kie23] constructed convex double-cone domains whose Robin gap degenerates exponentially as geometry varies, showing that natural multidimensional diameter lower bounds fail for $\alpha < 0$. By contrast, Theorem \ref{thm:main} shows that on a fixed interval the one-dimensional Robin gap remains bounded below by $G(\alpha)$ for all integrable convex potentials and all $\alpha \in \mathbb{R}$.

## Formulation and notation {#sec.notation}

Fix $b = -\alpha \in \mathbb{R}$ (with $b \ge 1/2$ in Sections \ref{sec.step1} through \ref{sec.step3}). Because $V \in L^1((-1, 1))$ is convex on $(-1, 1)$, it is continuous on $(-1, 1)$ and admits a supporting affine line $V(x) \ge c_0 + k_0 x$ ($c_0, k_0 \in \mathbb{R}$) on $(-1, 1)$, so $V_- \in L^\infty((-1, 1))$ and $V_+ \in L^1((-1, 1))$. Using the standard one-dimensional Sobolev inequality
$$\|u\|_{L^\infty([-1,1])}^2 \le \varepsilon \|u'\|_{L^2((-1,1))}^2 + C_\varepsilon \|u\|_{L^2((-1,1))}^2 \qquad (\varepsilon > 0), \tag{8}$$
both $\int_{-1}^1 |V| u^2\,dx \le \|V\|_{L^1} \|u\|_{L^\infty}^2$ and the boundary term $-b(u(-1)^2 + u(1)^2)$ are infinitesimally form-bounded with respect to $\int_{-1}^1 u'^2\,dx$. By the KLMN theorem [RS78; Kat95], $\mathcal{Q}_{V,-b}$ is closed and semibounded on $H^1((-1, 1))$ with compact resolvent. Every eigenfunction $u \in \mathrm{Dom}(H_{V,-b}) \subset H^1((-1, 1)) \subset L^\infty((-1, 1))$ satisfies $u'' = (V - \lambda) u \in L^1((-1, 1))$ in distributions, hence $u \in W^{2,1}((-1, 1)) \subset C^1([-1, 1])$, and integration by parts identifies the boundary traces $u'(-1) = -b u(-1)$ and $u'(1) = b u(1)$ with regular separated Sturm-Liouville uniqueness up to both endpoints.

When $b \ge 1/2$, parity symmetry $x \mapsto -x$ implies that the free eigenfunctions $(p_j)_{j \ge 1}$ of $H_{0,-b}$ alternate between even ($p_1, p_3, \dots$) and odd ($p_2, p_4, \dots$), and their eigenvalues satisfy explicit transcendental equations:
1. $E_1 = -k_1^2 < 0$ with $p_1(x) = c_1 \cosh(k_1 x)$, where $k_1 > 0$ solves $k_1 \tanh k_1 = b$.
2. For $1/2 \le b < 1$: $E_2 = k_2^2 > 0$ with $p_2(x) = c_2 \sin(k_2 x)$, where $k_2 \in (0, \pi/2)$ solves $k_2 \cot k_2 = b$. For $b = 1$: $E_2 = 0$ with $p_2(x) = \sqrt{3/2}\,x$. For $b > 1$: $E_2 = -q^2 < 0$ with $p_2(x) = c_2 \sinh(q x)$, where $q > 0$ solves $q \coth q = b$.
3. $E_3 = t^2$ with $p_3(x) = c_3 \cos(t x)$, where $t \in (\pi/2, \pi)$ solves $-t \tan t = b$.
4. $E_4 = s^2 > \pi^2$ with $p_4(x) = c_4 \sin(s x)$, where $s \in (\pi, 3\pi/2)$ solves $s \cot s = b$.

All inner products $\langle f, g \rangle = \int_{-1}^1 f(x) g(x)\,dx$ and norms $\|f\|$ are taken in $L^2((-1, 1))$.

# Step 1: Virial slope ceiling {#sec.step1}

## Eigenfunction positivity and two-crossing structure {#sec.crossings}

Let $V \in L^1((-1, 1))$ be real-valued and convex, and let $u_1, u_2 \in \mathrm{Dom}(H_{V,-b}) \subset C^1([-1, 1])$ be real $L^2$-normalized eigenfunctions for $\lambda_1 < \lambda_2$. By standard Sturm-Liouville theory, $\lambda_1$ and $\lambda_2$ are simple, $u_1$ may be chosen strictly positive on $[-1, 1]$, and $u_2$ has a unique simple zero $x_0 \in (-1, 1)$. Moreover, $u_2(1) \neq 0$ (otherwise $u_2'(1) = b u_2(1) = 0$ would force $u_2 \equiv 0$ by ODE uniqueness), so we normalize the sign of $u_2$ by requiring $u_2(1) > 0$. Set $D(x) := u_2(x)^2 - u_1(x)^2$, $L_j := u_j(-1)^2$, and $R_j := u_j(1)^2$.

```{=latex}
\begin{lemma}[Strict two-crossing structure and endpoint asymmetry]\label{lem:crossings}
```

Suppose $V$ is a potential in $L^1((-1, 1))$ such that $\int_{-1}^1 D(x)\,dx = 0$ and $\int_{-1}^1 x D(x)\,dx = 0$. Then the quotient $r := u_2 / u_1$ is strictly increasing on $[-1, 1]$, $D$ vanishes at exactly two interior points $-1 < x_1 < x_2 < 1$ with $D > 0$ on $[-1, x_1) \cup (x_2, 1]$ and $D < 0$ on $(x_1, x_2)$, and in particular $D(-1) > 0$ and $D(1) > 0$. If in addition $V(x) = a x$ with $a > 0$, then $L_1 > R_1$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.crossings
label: PROVED
-->

*Proof of Lemma \ref{lem:crossings}.* Because $u_1 > 0$ on $[-1, 1]$, $r = u_2 / u_1 \in C^1([-1, 1])$ satisfies $r' = (u_2' u_1 - u_2 u_1') / u_1^2$. Differentiating the Wronskian $u_1^2 r'$ almost everywhere gives
$$(u_1^2 r')' = u_2'' u_1 - u_2 u_1'' = (\lambda_1 - \lambda_2) u_1 u_2 = -(\lambda_2 - \lambda_1) u_1 u_2. \tag{9}$$
At both endpoints $x = \pm 1$, the Robin conditions (2) give $u_2'(\pm 1) u_1(\pm 1) - u_2(\pm 1) u_1'(\pm 1) = 0$, so $(u_1^2 r')(\pm 1) = 0$. Since $u_2 < 0$ on $[-1, x_0)$ and $u_2 > 0$ on $(x_0, 1]$, integrating (9) from $-1$ forward on $[-1, x_0]$ and from $1$ backward on $[x_0, 1]$ yields $u_1^2 r' > 0$ everywhere on $(-1, 1)$. Thus $r$ increases strictly from $r(-1) < 0$ through $r(x_0) = 0$ to $r(1) > 0$.

Consequently, $|r|$ decreases strictly on $[-1, x_0]$ and increases strictly on $[x_0, 1]$. Because $\int_{-1}^1 D\,dx = 0$ and $D = u_1^2 (r^2 - 1)$ cannot vanish identically, at least one of $r(-1)^2 > 1$ or $r(1)^2 > 1$ holds. If $r(-1)^2 \le 1$, then $D < 0$ on $(-1, x_0]$ and $D$ has a unique zero $c \in (x_0, 1)$, making $(x - c) D(x) \ge 0$ everywhere and strictly positive on $(c, 1]$, contradicting $\int_{-1}^1 (x - c) D(x)\,dx = 0$. Symmetrically, $r(1)^2 \le 1$ leads to $(x - c) D(x) \le 0$ with strict inequality on $(-1, c)$. Hence $D(-1) > 0$ and $D(1) > 0$, with exact interior zeros $x_1 \in (-1, x_0)$ and $x_2 \in (x_0, 1)$ and signs $(+, -, +)$.

Finally, suppose $V(x) = a x$ with $a > 0$, and define $v(x) := u_1(-x)$ and $u(x) := u_1(x)$ on $[0, 1]$. Both $u, v$ are positive on $[0, 1]$, and $v'' = (-a x - \lambda_1) v$. Their Wronskian $W := u' v - u v'$ satisfies $W(1) = b u(1) v(1) - u(1) b v(1) = 0$ and
$$W'(x) = u'' v - u v'' = 2 a x u(x) v(x) > 0 \qquad \text{for } x \in (0, 1]. \tag{10}$$
Hence $W(x) < 0$ on $[0, 1)$, so $(u/v)' = W / v^2 < 0$ on $[0, 1)$. Since $u(0)/v(0) = 1$, it follows that $u_1(1)/u_1(-1) = u(1)/v(1) < 1$, giving $L_1 > R_1$. $\square$

## The constant-weight virial identity {#sec.virial}

We now show that any putative bad global minimizer $a > 0$ with $g(a) \le G$ must lie strictly below the ceiling $1.7$.

```{=latex}
\begin{lemma}[Virial slope ceiling]\label{lem:ceiling}
```

Let $b \ge 1/2$. If $a > 0$ is a global minimizer of $g$ satisfying $g(a) \le G$, then
$$a < E_2 + b^2 < 1.7. \tag{11}$$

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.ceiling
label: PROVED
certificate: results/c99_certify.txt
-->

*Proof of Lemma \ref{lem:ceiling}.* Because $a \mapsto H_{ax,-b}$ is an analytic family of type (B) [Kat95] with simple lowest two eigenvalues, $g$ is smooth on $\mathbb{R}$ and Hellmann-Feynman gives $g'(a) = \int_{-1}^1 x D(x)\,dx = 0$ at any global minimizer $a > 0$. By Lemma \ref{lem:crossings}, $D(-1) > 0$, $D(1) > 0$, and $L_1 > R_1$.

For $j \in \{1, 2\}$, multiplying $-u_j'' + (a x - \lambda_j) u_j = 0$ by $2 u_j'$ produces the exact derivative identity
$$\bigl(u_j'^2 + (\lambda_j - a x) u_j^2\bigr)' = -a u_j^2. \tag{12}$$
Integrating (12) over $[-1, 1]$ and substituting $\|u_j\|^2 = 1$ together with $u_j'(-1)^2 = b^2 L_j$ and $u_j'(1)^2 = b^2 R_j$ reproduces the endpoint virial identity (cf. [ACH20, Lemma 5.5 and (6.1)-(6.6)]):
$$(\lambda_j + b^2 - a) R_j - (\lambda_j + b^2 + a) L_j = -a \qquad (j = 1, 2). \tag{13}$$
Subtracting the $j = 1$ equation from the $j = 2$ equation gives the virial difference identity
$$(\lambda_2 + b^2 - a) D(1) = (\lambda_2 + b^2 + a) D(-1) + g(L_1 - R_1). \tag{14}$$
Since $a x \ge -a$ on $[-1, 1]$, variational min-max gives $\lambda_2 \ge E_2 - a$, so $\lambda_2 + b^2 + a \ge E_2 + b^2$. Across the three branches of $E_2$,
$$E_2 + b^2 = \begin{cases} (k_2 / \sin k_2)^2, & 1/2 \le b < 1, \\ 1, & b = 1, \\ (q / \sinh q)^2, & b > 1, \end{cases} \tag{15}$$
all of which are strictly positive. Because $D(-1) > 0$, $g > 0$, and $L_1 - R_1 > 0$, the right-hand side of (14) is strictly positive, and $D(1) > 0$ therefore forces $\lambda_2 + b^2 - a > 0$. Testing $\lambda_1$ with the even free ground state $p_1$ (for which $\int_{-1}^1 x p_1^2\,dx = 0$) gives $\lambda_1 \le E_1$; combining this with $g = \lambda_2 - \lambda_1 \le E_2 - E_1$ yields $\lambda_2 \le E_2$, hence $a < \lambda_2 + b^2 \le E_2 + b^2$.

Finally, for $b > 1$ we have $\sinh q > q$ so $(q/\sinh q)^2 < 1$; for $b = 1$, $E_2 + b^2 = 1$; and for $1/2 \le b < 1$, $k \mapsto k \cot k$ is strictly decreasing on $(0, \pi/2)$ with $1.18 \cot(1.18) < 0.49 < 1/2$, forcing $k_2 < 1.18$. Since $k \mapsto k / \sin k$ is strictly increasing on $(0, \pi/2)$, we conclude $E_2 + b^2 < (1.18 / \sin 1.18)^2 \approx 1.6287 < 1.7$. (The algebraic virial step and degree-19 Taylor bound are formalized as `robin_virial_identity` and `robin_free_ceiling_bound` in Lean 4.) $\square$

# Step 2: Uniform free estimates and sum rules {#sec.step2}

## Monotonicity of the free gap and spectral separation {#sec.free_bounds}

We establish the bounds (5) of Proposition \ref{prop:free} uniformly across $b \ge 1/2$.

*Proof of Proposition \ref{prop:free}, part (5).* Define $G_{\mathrm{free}}(b) := G(-b) = E_2(b) - E_1(b)$ for $b \ge 0$ (distinct from $G(b)$ at positive coupling $\alpha = b$). At $b = 0$ (Neumann boundary conditions), $E_1(0) = 0$ and $E_2(0) = \pi^2 / 4$. Differentiating $\mathcal{Q}_{0,-b}[p_j]$ with respect to $b$ by Hellmann-Feynman and parity gives $dE_j/db = -2 p_j(1)^2$, so
$$\frac{d G_{\mathrm{free}}}{db} = -2\bigl(p_2(1)^2 - p_1(1)^2\bigr). \tag{16}$$
At $a = 0$, the quotient argument of Lemma \ref{lem:crossings} shows that $p_2 / p_1$ is strictly increasing on $[0, 1]$ from $0$ to $p_2(1)/p_1(1)$, while $\int_0^1 (p_2^2 - p_1^2)\,dx = 0$, forcing $p_2(1)^2 > p_1(1)^2$. Thus $G_{\mathrm{free}}(b)$ is strictly decreasing for $b \ge 0$, so $G_{\mathrm{free}}(b) \le \pi^2/4 < 2.47$ for all $b \ge 1/2$.

Next, $E_4 = s^2 > \pi^2$ since $s \in (\pi, 3\pi/2)$ solves $s \cot s = b > 0$. For $H = E_3 - E_2$, note that $t \mapsto -t \tan t$ is strictly decreasing on $(\pi/2, \pi)$ because $(-t \tan t)' = -(t + \frac{1}{2}\sin 2t)/\cos^2 t < 0$. We split $[1/2, \infty)$ into three subintervals:
- For $b \in [1/2, 1]$: $-2.75 \tan(2.75) > 1.13 > 1 \ge b$ gives $t > 2.75$, while $E_2 \le E_2(1/2) < 1.18^2$. Hence $H > 2.75^2 - 1.18^2 > 6.17 > 5.76$.
- For $b \in [1, 2]$: $-2.4 \tan(2.4) > 2.19 > 2 \ge b$ gives $t > 2.4$, while $E_2 \le 0$. Hence $H > 2.4^2 = 5.76$.
- For $b \ge 2$: $t > \pi/2$ and $1.9 \coth(1.9) < 1.99 < 2 \le b$ gives $q > 1.9$, so $E_2 = -q^2 < -1.9^2$. Hence $H > (\pi/2)^2 + 1.9^2 > 6.07 > 5.76$.

Together with Lemma \ref{lem:ceiling}, this proves all four inequalities in (5). $\square$

## Weak form sum rules and projection bounds {#sec.sum_rule}

To establish (6) without assuming boundary conditions on $x p_j$, we derive the weak form sum rule directly inside the form domain $H^1((-1, 1))$.

*Proof of Proposition \ref{prop:free}, part (6).* Fix $j \in \{1, 2\}$. Since $p_j \in C^\infty([-1, 1])$, both $x p_j$ and $x^2 p_j$ lie in $H^1((-1, 1))$. Testing the weak eigenvalue equation $\mathcal{Q}_{0,-b}(p_j, \varphi) = E_j \langle p_j, \varphi \rangle$ with $\varphi = x^2 p_j$ and subtracting from $\mathcal{Q}_{0,-b}[x p_j]$ cancels the boundary trace terms $-b(p_j(-1)^2 + p_j(1)^2)$ identically, leaving
$$\mathcal{Q}_{0,-b}[x p_j] - E_j \|x p_j\|^2 = \int_{-1}^1 \bigl((p_j + x p_j')^2 - p_j' (x^2 p_j' + 2 x p_j)\bigr)\,dx = \int_{-1}^1 p_j^2\,dx = 1. \tag{17}$$
Expanding $x p_j \in H^1((-1, 1))$ in the complete orthonormal eigenbasis $(p_i)_{i \ge 1}$ via the spectral theorem for $\mathcal{Q}_{0,-b}$ produces the sum rule
$$\sum_{i \ge 1} (E_i - E_j)\,|\langle p_i, x p_j \rangle|^2 = 1 \qquad (j = 1, 2). \tag{18}$$

For $j = 1$, $x p_1$ is odd and therefore orthogonal to all even states $p_{2k-1}$. Since $E_{2k} > E_1$ for all $k \ge 1$, (18) immediately implies $G X^2 \le 1$, where $X = |\langle p_2, x p_1 \rangle|$. Moreover, using $E_{2k} - E_1 \ge E_4 - E_1$ for $k \ge 2$,
$$\|Q x p_1\|^2 = \sum_{k \ge 2} |\langle p_{2k}, x p_1 \rangle|^2 \le \frac{1 - G X^2}{E_4 - E_1} \le \frac{1}{E_4 - E_1}. \tag{19}$$
On $[0, 1]$, both $x^2$ and $p_1(x)^2 = c_1^2 \cosh^2(k_1 x)$ are strictly increasing with $\int_0^1 p_1^2\,dx = 1/2$. By Chebyshev's association inequality, $\int_{-1}^1 x^2 p_1(x)^2\,dx = 2 \int_0^1 x^2 p_1(x)^2\,dx > 1/3$. Combining Parseval's identity $\|x p_1\|^2 = X^2 + \|Q x p_1\|^2$ with (19), $E_4 > \pi^2$, and $E_1 < 0$ yields
$$X^2 \ge \frac{1}{3} - \frac{1}{E_4 - E_1} > \frac{1}{3} - \frac{1}{\pi^2} > 0.23. \tag{20}$$

For $j = 2$, $x p_2$ is even and orthogonal to all odd states $p_{2k}$, while $E_{2k+1} - E_2 \ge H$ for all $k \ge 1$. Substituting into (18) gives
$$H \|Q x p_2\|^2 \le \sum_{k \ge 1} (E_{2k+1} - E_2)\,|\langle p_{2k+1}, x p_2 \rangle|^2 = 1 + G X^2 \le 2. \tag{21}$$
Because $Q x p_1$ lies in the odd subspace and $Q x p_2$ lies in the even subspace, we have $Q x p_1 \perp Q x p_2$. For any unit vector $v = c_1 p_1 + c_2 p_2 \in P$ ($c_1^2 + c_2^2 = 1$), using $E_4 - E_1 = (E_4 - E_3) + H + G > H$,
$$\|Q x v\|^2 = c_1^2 \|Q x p_1\|^2 + c_2^2 \|Q x p_2\|^2 \le \max\Bigl\{\frac{1}{E_4 - E_1}, \frac{1 + G X^2}{H}\Bigr\} \le \frac{2}{H}, \tag{22}$$
which proves $\|Q x P\|^2 \le 2/H$. (All algebraic deductions in this proof are formalized as `robin_sum_rule_compression` in Lean 4.) $\square$

# Step 3: Free compression and Schur complement {#sec.step3}

## Two-dimensional compression and Schur matrix {#sec.schur}

We now exclude all slopes $0 < a \le 1.7$ by comparing $\mathcal{Q}_{ax,-b}$ against its two-dimensional compression onto $P = \mathrm{span}\{p_1, p_2\}$.

*Proof of Theorem \ref{thm:affine}.* By parity reflection $x \mapsto -x$, $g(-a) = g(a)$, so it suffices to treat $a > 0$. By the Airy scaling proved in Section \ref{sec.airy} (applied at $t = 0$), $g(a) \to \infty$ as $a \to \infty$. If $g(a_0) \le G$ for some $a_0 > 0$, then $g$ attains a global minimum at some $a > 0$ with $g(a) \le G$, which by Lemma \ref{lem:ceiling} must satisfy $0 < a < 1.7$.

Fix any $a \in (0, 1.7]$. Because $\langle p_1, x p_1 \rangle = \langle p_2, x p_2 \rangle = 0$ by parity, up to a sign choice of $p_2$ the restriction of $\mathcal{Q}_{ax,-b}$ to $P$ has matrix
$$A_P = \begin{pmatrix} E_1 & a X \\ a X & E_2 \end{pmatrix}. \tag{23}$$
Its eigenvalues are $E_1 - d$ and $E_2 + d$, where $d > 0$ is the positive root of $d(G + d) = a^2 X^2$. Since $|x| \le 1$ on $[-1, 1]$ gives $X = |\langle p_2, x p_1 \rangle| \le \|p_2\| \|x p_1\| \le 1$, we have $d^2 \le d(G + d) = a^2 X^2 \le a^2$, so $0 < d \le a \le 1.7$.

Let $v_-, v_+ \in P$ be orthonormal eigenvectors of $A_P$ for $E_1 - d$ and $E_2 + d$. By Rayleigh-Ritz, $\lambda_1 \le \mathcal{Q}_{ax,-b}[v_-] = E_1 - d$. Next consider the closed codimension-one subspace $\mathcal{V} := v_-^\perp \cap H^1((-1, 1)) = \mathbb{R} v_+ \oplus (Q \cap H^1((-1, 1)))$. For any $w = c v_+ + q \in \mathcal{V}$ ($c \in \mathbb{R}$, $q \in Q \cap H^1((-1, 1))$), since $\mathcal{Q}_{0,-b}(v_+, q) = 0$, $\mathcal{Q}_{0,-b}[q] \ge E_3 \|q\|^2$, $a \int_{-1}^1 x q^2\,dx \ge -a \|q\|^2$, and $|\langle v_+, x q \rangle| \le \|Q x v_+\| \|q\| \le \sqrt{2/H}\,\|q\|$ by (22), we obtain
$$\begin{aligned}
\mathcal{Q}_{ax,-b}[w] - (E_2 - d)\|w\|^2 &\ge \begin{pmatrix} |c| & \|q\| \end{pmatrix} M \begin{pmatrix} |c| \\ \|q\| \end{pmatrix}, \\
M &:= \begin{pmatrix} 2 d & -a\sqrt{2/H} \\ -a\sqrt{2/H} & H - a + d \end{pmatrix}.
\end{aligned} \tag{24}$$
Using $d(G + d) = a^2 X^2$ together with Proposition \ref{prop:free} ($X^2 > 0.23$, $H > 5.76$, $G < 2.47$) and $0 < d \le a \le 1.7$, we have $H - a + d > 4.06 > 0$ and
$$\begin{aligned}
\frac{G + d}{a^2} \det M &= 2 X^2 (H - a + d) - \frac{2(G + d)}{H} \\
&> 2(0.23)(5.76 - 1.7) - \frac{2(2.47 + 1.7)}{5.76} = 1.8676 - \frac{8.34}{5.76} > 0.41.
\end{aligned} \tag{25}$$
Hence $M$ is strictly positive definite with smallest eigenvalue $\mu_{\min}(M) > 0$. By Courant-Fischer min-max on $\mathcal{V}$,
$$\lambda_2 \ge \inf_{w \in \mathcal{V} \setminus \{0\}} \frac{\mathcal{Q}_{ax,-b}[w]}{\|w\|^2} \ge E_2 - d + \mu_{\min}(M) > E_2 - d. \tag{26}$$
Combining (26) with $\lambda_1 \le E_1 - d$ yields $g(a) = \lambda_2 - \lambda_1 > E_2 - E_1 = G$, contradicting the existence of a bad minimizer and proving Theorem \ref{thm:affine}. (The Schur positivity step is formalized as `robin_schur_positivity` in Lean 4.) $\square$

Figure \ref{fig:affine} illustrates the uniform bounds of Proposition \ref{prop:free} ($G_{\mathrm{free}}(b) := G(-b)$) alongside the Schur-complement gap margin $\mu_{\min}(M)$ and ODE-shooting affine excess at $b = 2$ ($\alpha = -2$).

![Left: virial ceiling $E_2(b) + b^2 < 1.7$ and free gap $G_{\mathrm{free}}(b) = G(-b) < 2.47$ across $b \ge 1/2$. Right: numerically computed affine gap excess $g(a; -2) - G(-2)$ compared with the certified Schur-complement lower bound $\mu_{\min}(M) > 0$ on $(0, 1.7]$ and the virial exclusion wall $a = 1.7$.\label{fig:affine}](figures/fig1_affine_closure.pdf){width=96%}

<!-- audio-description
Figure 1 contains two side-by-side panels. Panel (a) plots the virial ceiling E2(b) + b^2 (solid blue) and the free gap G_free(b) = E2 - E1 (dashed vermilion) against b = -alpha from 0.5 to 4.0, showing E2 + b^2 peaking at 1.609 at b = 0.5 strictly below the dotted 1.7 line and passing through 1.0 at b = 1, while G_free(b) decreases monotonically from 1.954 at b = 0.5 below the dotted 2.47 line. Panel (b) plots the shooting gap excess g(a; -2) - G(-2) (solid blue) and the certified Schur lower bound mu_min(M) (dashed green) against affine slope a from 0 to 2.1, with a vertical dotted virial wall at a = 1.7 shading a >= 1.7 as excluded and showing mu_min(M) strictly positive throughout (0, 1.7].
-->

In Figure \ref{fig:affine}, Panel (a) tracks the virial ceiling below $1.7$ alongside the decreasing free gap curve, while Panel (b) shows that the two-mode Schur lower bound remains strictly positive across the entire region left unexcluded by the virial ceiling. Notice further that because $d$ solves $d(G + d) = a^2 X^2$, the argument never divides by $G$, remaining uniform even as $G_{\mathrm{free}}(b) = (k_1 - q)(k_1 + q) \sim 8 b^2 e^{-2b} \to 0$ when $b \to \infty$ (since $k_1 - b = 2 b/(e^{2 k_1} - 1) \sim 2b e^{-2b}$ and $b - q = 2b/(e^{2q} + 1) \sim 2b e^{-2b}$).

# Step 4: Coercivity and convex extension {#sec.step4}

## Airy half-line scaling and uniform coercivity {#sec.airy}

Fix any real coupling $b = -\alpha \in \mathbb{R}$ and any convex potential $V \in L^1((-1, 1))$. For $(a, t) \in \mathbb{R} \times [0, 1]$, define the two-parameter gap $\Gamma(a, t) := \lambda_2(a x + t V; -b) - \lambda_1(a x + t V; -b)$. By the common-domain form bound (8), $(a, t) \mapsto \mathcal{Q}_{a x + t V, -b}$ forms an analytic family of type (a) in each variable on $H^1((-1, 1))$ (yielding analytic operator families of type (B) [Kat95]) and varies continuously in the generalized sense on $\mathbb{R} \times [0, 1]$ (with $t$ extending slightly past $0$ and $1$ by the same KLMN bound). Combined with simplicity of the lowest two isolated eigenvalues, $\Gamma$ is continuous on $\mathbb{R} \times [0, 1]$ and $C^1$ in $(a, t)$ with
$$\partial_a \Gamma(a, t) = \int_{-1}^1 x\,D_{a,t}(x)\,dx, \qquad \partial_t \Gamma(a, t) = \int_{-1}^1 V(x)\,D_{a,t}(x)\,dx, \tag{27}$$
where $D_{a,t} = u_{2,a,t}^2 - u_{1,a,t}^2$. Note that Lemma \ref{lem:crossings} holds for every fixed $b \in \mathbb{R}$ as well, since (9) uses only the common Robin condition $u_j'(\pm 1) = \pm b u_j(\pm 1)$ without requiring $b \ge 1/2$. To ensure existence of a global minimizer on $\mathbb{R} \times [0, 1]$, we prove uniform coercivity in $a$.

```{=latex}
\begin{lemma}[Uniform Airy half-line coercivity]\label{lem:airy}
```

Let $b \in \mathbb{R}$ and let $V \in L^1((-1, 1))$ be convex. Then $\lim_{|a| \to \infty} \inf_{t \in [0, 1]} \Gamma(a, t) = +\infty$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.airy
label: PROVED
-->

*Proof of Lemma \ref{lem:airy}.* By reflection $x \mapsto -x$ (replacing $V(x)$ by the convex function $V(-x)$), it suffices to prove $\inf_{t \in [0,1]} \Gamma(a, t) \to \infty$ as $a \to +\infty$. For $a \ge 1$, put $A := a^{1/3} \ge 1$, introduce the Airy coordinate $y := A(x + 1) \in [0, 2 A]$, and define the $L^2$-isometric rescaling $v(y) := A^{-1/2} u(A^{-1} y - 1)$. Setting $\widetilde{\lambda}_j(a, t) := (\lambda_j(a x + t V; -b) + a)\,A^{-2}$, the shifted rescaled form on $H^1((0, 2 A))$ is
$$\begin{aligned}
\widetilde{\mathcal{Q}}_{a,t}[v] &= \int_0^{2 A} \Bigl(v'(y)^2 + y\,v(y)^2 + t\,A^{-2} V(A^{-1} y - 1)\,v(y)^2\Bigr)\,dy \\
&\qquad - \frac{b}{A}\bigl(v(0)^2 + v(2 A)^2\bigr).
\end{aligned} \tag{28}$$
Applying the fundamental theorem of calculus on $(0, A)$ to $(A - y) v(y)^2 / A$ and on $(A, 2A)$ to $(y - A) v(y)^2 / A$ gives $v(0)^2 + v(2 A)^2 \le 2 A^{-1} \|v\|^2 + 4 \|v\| \|v'\|$. Meanwhile $V(x) \ge c_0 + k_0 x \ge c_0 - |k_0|$ on $(-1, 1)$ gives $t A^{-2} \int_0^{2 A} V(A^{-1} y - 1) v^2\,dy \ge -(|c_0| + |k_0|) A^{-2} \|v\|^2$. By Young's inequality, $|b| A^{-1} (4 \|v\| \|v'\|) \le \frac{1}{2} \|v'\|^2 + 8 b^2 A^{-2} \|v\|^2$, so setting $C_0 := 2|b| + 8 b^2 + |c_0| + |k_0|$ yields
$$\widetilde{\mathcal{Q}}_{a,t}[v] \ge \frac{1}{2} \int_0^{2 A} v'(y)^2\,dy + \int_0^{2 A} y\,v(y)^2\,dy - C_0\,A^{-2} \|v\|^2 \tag{29}$$
uniformly in $t \in [0, 1]$ and $a \ge 1$ (since $A \ge 1$). Once $\widetilde{\mathcal{Q}}_{a,t}[v]$ is bounded above uniformly along eigenfunctions, (29) bounds $\|v'\|$ uniformly and the trace perturbation $|b| A^{-1}(v(0)^2 + v(2A)^2) \to 0$, recovering the full kinetic coefficient $1$.

Let $\mu_1 < \mu_2$ be the first two eigenvalues of the Neumann half-line Airy operator $-v'' + y v$ on $(0, \infty)$ with $v'(0) = 0$ (the simple positive roots of $\mathrm{Ai}'(-\mu) = 0$, $\mu_1 \approx 1.0188$, $\mu_2 \approx 3.2482$), with orthonormal eigenfunctions $\phi_1, \phi_2$. Given any $\delta > 0$, fix compactly supported approximations $\psi_1, \psi_2 \in C_c^\infty([0, \infty))$ within form-norm distance $\delta$ of $\phi_1, \phi_2$ (keeping them linearly independent for small $\delta$). For fixed $\delta$ and all sufficiently large $A$, both supports lie inside $[0, 2A)$, so the Gram matrix of $(\psi_1, \psi_2)$ on $(0, 2A)$ is independent of $A$, the boundary traces at $0$ and potential integrals satisfy $|\langle \psi_i, t A^{-2} V(A^{-1}\cdot - 1) \psi_j \rangle| \le \|\psi_i\|_{L^\infty} \|\psi_j\|_{L^\infty} \|V\|_{L^1} A^{-1} \to 0$ uniformly in $t \in [0, 1]$, and Courant-Fischer min-max on $\mathrm{span}\{\psi_1\}$ and $\mathrm{span}\{\psi_1, \psi_2\}$ yields $\limsup_{a \to +\infty} \sup_{t \in [0, 1]} \widetilde{\lambda}_j(a, t) \le \mu_j + O(\delta)$. Letting $\delta \to 0^+$ gives
$$\limsup_{a \to +\infty} \sup_{t \in [0, 1]} \widetilde{\lambda}_j(a, t) \le \mu_j \qquad (j = 1, 2). \tag{30}$$

Conversely, take a sequence $a_n \to +\infty$ ($A_n := a_n^{1/3}$) and $t_n \in [0, 1]$ realizing $\liminf_{a \to \infty} \inf_{t \in [0, 1]} \Gamma(a, t)$, and let $v_{1,n}, v_{2,n}$ be $L^2((0, 2A_n))$-orthonormal eigenfunctions for $\widetilde{\lambda}_{j,n} := \widetilde{\lambda}_j(a_n, t_n)$. By (29) and (30), $\int_0^{2 A_n} (v_{j,n}'^2 + y v_{j,n}^2)\,dy$ is uniformly bounded by a constant $C$ independently of $n$. In particular, for any fixed $R > 0$ and all sufficiently large $n$ (with $2A_n > R$), $\int_R^{2A_n} v_{j,n}^2\,dy \le C / R$ (uniform tightness) and $(v_{j,n}|_{[0,R]})_{n}$ is bounded in $H^1((0, R))$. Passing to a diagonal subsequence as $R \to \infty$, we obtain $v_{j,n} \rightharpoonup v_j$ weakly in $H^1_{\mathrm{loc}}([0, \infty))$ and strongly in $L^2_{\mathrm{loc}}([0, \infty))$, and hence strongly in $L^2((0, \infty))$ by uniform tightness (extending $v_{j,n}$ by zero outside $(0, 2A_n)$ only for the $L^2$ convergence, never in $H^1$), so $\langle v_i, v_j \rangle_{L^2((0,\infty))} = \delta_{ij}$ and $v_1, v_2$ remain orthonormal.

For any unit vector $c = (c_1, c_2) \in \mathbb{R}^2$ ($c_1^2 + c_2^2 = 1$), set $w_n := c_1 v_{1,n} + c_2 v_{2,n}$ and $w := c_1 v_1 + c_2 v_2 \in \mathrm{span}\{v_1, v_2\}$. Since $w_n$ is a linear combination of the first two eigenfunctions, $\widetilde{\mathcal{Q}}_{a_n, t_n}[w_n] = c_1^2 \widetilde{\lambda}_{1,n} + c_2^2 \widetilde{\lambda}_{2,n} \le \widetilde{\lambda}_{2,n}$. For every fixed $R > 0$ and large $n$ ($2 A_n > R$), using $t_n A_n^{-2} V \ge -(|c_0| + |k_0|) A_n^{-2}$ on $(0, 2A_n)$ together with vanishing trace error $|b| A_n^{-1}(w_n(0)^2 + w_n(2A_n)^2) \to 0$ and weak lower semicontinuity on $(0, R)$, we obtain
$$\int_0^R \bigl(w'(y)^2 + y w(y)^2\bigr)\,dy \le \liminf_{n \to \infty} \widetilde{\lambda}_{2,n}.$$
Letting $R \to \infty$ gives $\mathcal{Q}_{\mathrm{Airy}}[c_1 v_1 + c_2 v_2] \le \liminf_{n \to \infty} \widetilde{\lambda}_{2,n}$ for every unit vector $c$, so by Courant-Fischer min-max on the two-dimensional subspace $\mathrm{span}\{v_1, v_2\}$ inside the Airy form domain, $\mu_2 \le \liminf_{n \to \infty} \widetilde{\lambda}_{2,n}$. Combined with (30) this forces $\lim_{n \to \infty} \widetilde{\lambda}_{2,n} = \mu_2$, and the single-vector version for $v_1$ likewise gives $\lim_{n \to \infty} \widetilde{\lambda}_{1,n} = \mu_1$. Consequently $\Gamma(a_n, t_n) = A_n^2(\widetilde{\lambda}_{2,n} - \widetilde{\lambda}_{1,n}) = (\mu_2 - \mu_1) a_n^{2/3}(1 + o(1)) \to +\infty$, proving $\lim_{|a|\to\infty} \inf_{t \in [0,1]} \Gamma(a, t) = +\infty$. $\square$

## Two-crossing chord reduction and rigidity {#sec.chord}

We now complete the proof of Theorems \ref{thm:neg} and \ref{thm:main} across all real couplings $\alpha \in \mathbb{R}$.

*Proof of Theorems \ref{thm:neg} and \ref{thm:main}.* Fix any real coupling $b = -\alpha \in \mathbb{R}$ and any convex potential $V \in L^1((-1, 1))$. If $V$ is affine almost everywhere, $V(x) = a x + c$ a.e. for some $a, c \in \mathbb{R}$; then $\Gamma(V; -b) = g(a) \ge G(-b)$, with equality if and only if $a = 0$, by [ACH20, Theorem 1.3] when $b \le 1/2$ ($\alpha \ge -1/2$) and by Theorem \ref{thm:affine} when $b \ge 1/2$ ($\alpha \le -1/2$).

Assume now that $V \in L^1((-1, 1))$ is convex and not affine almost everywhere. By continuity of $\Gamma$ and Lemma \ref{lem:airy} (valid for every fixed $b \in \mathbb{R}$), $\Gamma$ attains its global minimum on $\mathbb{R} \times [0, 1]$ at some $(a_*, t_*)$. Suppose for contradiction that $t_* > 0$. Since $a_*$ minimizes $a \mapsto \Gamma(a, t_*)$ on $\mathbb{R}$, (27) gives $\int_{-1}^1 x D_{a_*, t_*}(x)\,dx = 0$ alongside $\int_{-1}^1 D_{a_*, t_*}(x)\,dx = 0$. By Lemma \ref{lem:crossings} (applied at $(a_* x + t_* V; -b)$), $D_{a_*, t_*}$ vanishes at two interior points $-1 < x_1 < x_2 < 1$, with $D_{a_*, t_*} > 0$ on $[-1, x_1) \cup (x_2, 1]$ and $D_{a_*, t_*} < 0$ on $(x_1, x_2)$.

Let $L(x) := V(x_1) + \frac{V(x_2) - V(x_1)}{x_2 - x_1}(x - x_1)$ be the affine secant chord through $(x_1, V(x_1))$ and $(x_2, V(x_2))$ (note $x_1, x_2 \in (-1, 1)$, so $V(x_1)$ and $V(x_2)$ are finite by interior continuity of convex functions). Because $V$ is convex on $(-1, 1)$, $V(x) \ge L(x)$ on $(-1, x_1) \cup (x_2, 1)$ and $V(x) \le L(x)$ on $(x_1, x_2)$. Consequently,
$$(V(x) - L(x))\,D_{a_*, t_*}(x) \ge 0 \qquad \text{for all } x \in (-1, 1). \tag{31}$$
Because $V$ is continuous on $(-1, 1)$ and not affine, $V(x) \neq L(x)$ on a nonempty open subset of $(-1, 1)$, while $D_{a_*, t_*}(x) \neq 0$ for every $x \in (-1, 1) \setminus \{x_1, x_2\}$. Hence $(V - L) D_{a_*, t_*}$ is integrable (since $D_{a_*, t_*} \in L^\infty$ and $V - L \in L^1$) and strictly positive on a set of positive measure. Since $L$ is affine and $\int_{-1}^1 D_{a_*, t_*}\,dx = \int_{-1}^1 x D_{a_*, t_*}\,dx = 0$, we have $\int_{-1}^1 L(x) D_{a_*, t_*}(x)\,dx = 0$, and (27) yields
$$\partial_t \Gamma(a_*, t_*) = \int_{-1}^1 V(x)\,D_{a_*, t_*}(x)\,dx = \int_{-1}^1 \bigl(V(x) - L(x)\bigr)\,D_{a_*, t_*}(x)\,dx > 0. \tag{32}$$
Decreasing $t$ slightly from $t_* > 0$ (or extending to $t < 1$ if $t_* = 1$) therefore strictly reduces $\Gamma$, contradicting the minimality of $(a_*, t_*)$. Thus $t_* = 0$. Furthermore, for non-affine $V$ the point $(0, 1)$ has $t = 1 > 0$ and cannot be a minimizer of $\Gamma$, so comparing against $(a_*, 0)$ and applying [ACH20, Theorem 1.3] ($b \le 1/2$) or Theorem \ref{thm:affine} ($b \ge 1/2$) yields
$$\lambda_2(V; -b) - \lambda_1(V; -b) = \Gamma(0, 1) > \Gamma(a_*, 0) = g(a_*) \ge G(-b). \tag{33}$$
(The discrete three-point convexity two-crossing chord reduction is formalized as `robin_convex_chord_reduction` in Lean 4.) This establishes both Theorem \ref{thm:neg} and Theorem \ref{thm:main} completely. $\square$

Figure \ref{fig:chord} illustrates the two-crossing profile $D(x)$ and the chord sign alignment $(V(x) - L(x)) D(x) \ge 0$ of Step 4.

![Left: the $(+, -, +)$ two-crossing profile of $D(x) = u_2(x)^2 - u_1(x)^2$ at $b = 0.55$, $a = 0.15$. Right: a convex potential $V(x)$ and its secant chord $L(x)$ through the crossings $x_1 < x_2$, showing $(V(x) - L(x)) D(x) \ge 0$ everywhere.\label{fig:chord}](figures/fig2_convex_chord.pdf){width=96%}

<!-- audio-description
Figure 2 has two panels. Panel (a) shows D(x) = u2(x)^2 - u1(x)^2 at b = 0.55, a = 0.15 crossing zero at x1 near -0.61 and x2 near +0.46, positive (shaded green) on [-1, x1) and (x2, 1] and negative (shaded vermilion) on (x1, x2). Panel (b) compares a convex potential V(x) = 1.2 x^2 (solid blue) against its affine secant chord L(x) (dashed vermilion) passing through (x1, V(x1)) and (x2, V(x2)), with green shading indicating V >= L on the outer regions where D > 0 and V <= L on the inner region where D < 0, yielding (V - L) D >= 0 everywhere.
-->

As shown in Figure \ref{fig:chord}, any asymmetry in the crossings $x_1 < x_2$ caused by negative boundary destabilization leaves the product $(V - L) D$ pointwise nonnegative on $(-1, 1)$, so eliminating curvature along $t$ reduces the gap strictly toward the affine floor.

# Scope {#sec.scope}

Theorem \ref{thm:main} settles the one-dimensional symmetric Robin fundamental gap comparison $\lambda_2(V; \alpha) - \lambda_1(V; \alpha) \ge G(\alpha)$ across all $\alpha \in \mathbb{R}$ and all integrable convex potentials $V \in L^1((-1, 1))$. Non-convex potentials, asymmetric Robin parameters at the two endpoints, quantitative lower bounds on the excess $\Gamma(V; \alpha) - G(\alpha)$, and multidimensional domains $d \ge 2$ (where negative Robin parameters can exhibit geometric gap degeneration [Kie23]) lie outside the scope of this work.

# Formal verification and numerical checks {#sec.checks}

## Lean 4 formalization {#sec.lean}

The standalone compiled Lean 4.36.0 library in `lean/RobinGapNeg/` (zero Mathlib dependency, zero `sorry`, verified with `lake env leanchecker RobinGapNeg`) formalizes all five algebraic and rational-polynomial reduction theorems over `Rat`: `robin_virial_identity`, `robin_free_ceiling_bound` (incorporating degree-19 Taylor lower bounds for $\sin$ and $\sinh$ across all three branches of $b \ge 1/2$), `robin_sum_rule_compression`, `robin_schur_positivity` (isolated purely to the algebraic determinant and $H - a + d > 0$ inequality, paired with `robin_schur_gap_from_minmax` connecting Rayleigh and Courant-Fischer bounds to the strict gap inequality), and `robin_convex_chord_reduction` (for discrete finite weighted rational convex lists). All compiled library theorems depend only on the standard axioms `propext`, `Classical.choice`, and `Quot.sound`. The compact statement-interface file `lean/Challenge.lean` holds only the `sorry`-stubbed declaration signatures audited against `RobinGapNeg` by the external statement-comparator check. Analytic operator theory (Sobolev trace bounds, KLMN form domain, Sturm oscillation, spectral theorem, transcendental root enclosures over $\mathbb{R}$, and Airy half-line compactness) is proved in prose in Sections \ref{sec.step1} through \ref{sec.step4} and is not formalized in Lean.

## Interval certification and numerical checks {#sec.numerics}

To verify the transcendental root enclosures independently of the rational hypotheses in Lean, `code/verify_robin_gap.c` implements a self-contained, zero-`libm` strict ISO C99 degree-21+ Taylor interval certifier under IEEE-754 binary64 arithmetic with gradual underflow and round-to-nearest assumptions (compiled with `-std=c99 -pedantic -Wall -Wextra -Werror -ffp-contract=off -mno-fma -fno-builtin`, zero `-lm`, and verified byte-identical across GCC 15.2.0 `-O0/-O1/-O2/-O3`, GCC ASan+UBSan, and Clang 21.1.8 `-O0/-O2/-O3` with `FMA=0` by disassembly). It encloses $\pi$ via Machin's formula, partitions $[0.5, 8.0]$ into $240$ dyadic subintervals of width $1/32$ (using the monotonicity of $E_2(b) + b^2$, $G_{\mathrm{free}}(b)$, and $E_3, E_4$ on each branch together with continuity at $b = 1$), and closes the asymptotic tail $[8.0, \infty)$ rigorously via $r := b - 0.01 < q < b < k_1$, $k_1 - q < 5 b e^{-2r}$, and decreasing $G_{\mathrm{free}}$-bound logarithmic derivative. It certifies all free-eigenvalue inequalities of Proposition \ref{prop:free} and the finite-dimensional scaled Schur determinant (25) across all $b \ge 1/2$ (note that the analytic sum-rule identities and operator-norm inequalities in (6) are established in Section \ref{sec.step2}). Complementary high-precision `mpmath` Airy shooting diagnostics (at 50 and 140 digits, ensuring $G_{\mathrm{free}}(100) \approx 1.107 \times 10^{-82} > 0$), $L^1$-convex finite-element diagnostics (including unbounded $V(x) = (1 - x)^{-1/2}$ and endpoint-singular $V(x) = -\sqrt{1 - x^2}$), exact rational checks, boundary scans, and paired sabotage controls are archived in `results/` and summarized in Table \ref{tab:checks}.

| Check | Coverage | Result / scope |
|:--|:--|:--|
| Lean 4 (`lean/RobinGapNeg/`) | 6 algebraic theorems (certificate) | 0 `sorry`, standard axioms only |
| C99 interval certifier | 240 intervals $[0.5, 8.0]$ + tail $[8.0, \infty)$ (certificate) | `max(E2+b^2) <= 1.608534`, `min(scaled Schur) >= 2.295853` |
| C99 sabotage (`--sabotage`) | Positive control + 4 mutants (sabotage) | Positive accepted, 4 mutants rejected |
| Exact rational (`--exact`) | Virial, Taylor-19, Schur, 2 chord lists (diagnostic) | Identities & rational inequalities pass |
| High-precision diagnostics (`--mpmath`) | $b \in [0.5, 100]$, 9 Airy pairs, 5 convex $V$ (diagnostic) | `lam1 <= E1-d`, `lam2 > E2-d`, `g > G` |
| Boundary scan (`--scan`) | $b \in \{0.5, 0.51, 1, 25\}$, $a = 100$, $(1-x)^{-1/2}$ (diagnostic) | Selected boundary diagnostics pass |

: Summary of formal Lean 4 verification, zero-libm C99 interval certification, and high-precision numerical diagnostics archived in `results/`.\label{tab:checks}

The double-precision finite-element and numerical shooting scripts evaluate finite grids as independent diagnostic cross-checks alongside the exact rational checks, rigorous C99 intervals, and analytic proofs.

# Code and data {#sec.code}

This archive contains the manuscript (`paper.md`), plain-language companion introduction (`intro/intro.md`), standalone Lean 4.36.0 proofs (`lean/`), zero-`libm` strict C99 interval certifier and 50-digit Python verification suite (`code/`, with wrappers in `c99_cert/` and `scripts/`), figure generation script (`figures/`), archived outputs (`results/`), and BibTeX bibliography (`references.bib`). The code and data are archived at https://github.com/mik-tf/robin-schrodinger-fundamental-gap-negative-coupling (DOI: 10.5281/zenodo.25798694).

# Acknowledgements {#sec.ack .unnumbered}

We are grateful to Ben Andrews, Julie Clutterbuck, and Daniel Hauer, whose work in *The fundamental gap for a one-dimensional Schrödinger operator with Robin boundary conditions* [ACH20] is the starting point of the present extension across negative couplings.

# Use of AI {#sec.ai .unnumbered}

Gemini (Google), ChatGPT (OpenAI), Grok (xAI) and Qwen (Alibaba) were used in December 2026, under the author's direction, for exploratory computation, derivations, code, checks, literature search and drafting.

# References {#sec.refs .unnumbered}

- **[AB89]** M. S. Ashbaugh, R. D. Benguria, *Optimal lower bound for the gap between the first two eigenvalues of one-dimensional Schrödinger operators with symmetric single-well potentials*, Proc. Amer. Math. Soc. **105** (1989), no. 2, 419-424, doi:10.1090/S0002-9939-1989-0942630-X.
- **[AC11]** B. Andrews, J. Clutterbuck, *Proof of the fundamental gap conjecture*, J. Amer. Math. Soc. **24** (2011), no. 3, 899-916, doi:10.1090/S0894-0347-2011-00699-1.
- **[ACH20]** B. Andrews, J. Clutterbuck, D. Hauer, *The fundamental gap for a one-dimensional Schrödinger operator with Robin boundary conditions*, Proc. Amer. Math. Soc. **149** (2021), no. 4, 1481-1493, doi:10.1090/proc/15140, arXiv:2002.06900.
- **[AK20]** M. S. Ashbaugh, D. Kielty, *Spectral gaps of 1-D Robin Schrödinger operators with single-well potentials*, J. Math. Phys. **61** (2020), no. 9, 091507, doi:10.1063/5.0015671, arXiv:2006.00308.
- **[Hor03]** M. Horváth, *On the first two eigenvalues of Sturm-Liouville operators*, Proc. Amer. Math. Soc. **131** (2003), no. 4, 1215-1224, doi:10.1090/S0002-9939-02-06637-6.
- **[Kat95]** T. Kato, *Perturbation Theory for Linear Operators*, Classics in Mathematics, Springer, 1995, doi:10.1007/978-3-642-66282-9.
- **[Kie23]** D. Kielty, *Degeneration of the spectral gap with negative Robin parameter*, Math. Nachr. **296** (2023), no. 11, 5305-5321, doi:10.1002/mana.202200121, arXiv:2105.02323.
- **[Lav94]** R. Lavine, *The eigenvalue gap for one-dimensional convex potentials*, Proc. Amer. Math. Soc. **121** (1994), no. 3, 815-821, doi:10.2307/2160281.
- **[RS78]** M. Reed, B. Simon, *Methods of Modern Mathematical Physics. IV. Analysis of Operators*, Academic Press, 1978.
- **[SWYY85]** I. M. Singer, B. Wong, S.-T. Yau, S. S.-T. Yau, *An estimate of the gap of the first two eigenvalues in the Schrödinger operator*, Ann. Sc. Norm. Super. Pisa Cl. Sci. **12** (1985), no. 2, 319-333.
