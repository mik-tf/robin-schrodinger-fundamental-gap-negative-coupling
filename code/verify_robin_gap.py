"""Exact rational, 50-digit mpmath Airy shooting, boundary scan, and paired-sabotage
verifier for:
1D Robin Schrodinger Fundamental Gap for All Convex Potentials Across Negative Couplings.

Modes:
  --exact     Pure-Python fractions.Fraction verification of the virial algebraic
              identity, degree-19 Taylor sin/sinh ceiling bounds, sum-rule bounds,
              Schur determinant positivity, and discrete convex chord positivity.
  --mpmath    High-precision (50/140-digit) mpmath diagnostics for free eigenvalues and
              sum-rule bounds across b in [0.5, 100], 50-digit Airy shooting for affine
              potentials (checking lam1 <= E1 - d, lam2 > E2 - d, g(a) > G), and FEM
              diagnostics for non-affine convex L^1 potentials including -(1-x^2)^(1/2)
              and unbounded (1-x)^(-1/2).
  --scan      Adversarial boundary-hypothesis diagnostics (MT-425) across b = 0.5,
              b = 0.51 (unbounded L^1 convex potential), b = 1.0, b = 25.0, and a = 100.0
              Airy half-line scaling.
  --sabotage  Paired positive control + 4 failing sabotage controls (MT-424).
"""
import argparse
import math
import sys
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("verify_robin_gap.py refuses to run under python -O (assertions disabled)")


def check(cond, msg="verification check failed"):
    if not cond:
        raise AssertionError(msg)


def sin_taylor19_rat(x):
    x2 = x * x
    return x * (
        F(1)
        - x2
        * (
            F(1, 6)
            - x2
            * (
                F(1, 120)
                - x2
                * (
                    F(1, 5040)
                    - x2
                    * (
                        F(1, 362880)
                        - x2
                        * (
                            F(1, 39916800)
                            - x2
                            * (
                                F(1, 6227020800)
                                - x2
                                * (
                                    F(1, 1307674368000)
                                    - x2 * (F(1, 355687428096000) - x2 / F(121645100408832000))
                                )
                            )
                        )
                    )
                )
            )
        )
    )


def sinh_taylor19_rat(x):
    x2 = x * x
    return x * (
        F(1)
        + x2
        * (
            F(1, 6)
            + x2
            * (
                F(1, 120)
                + x2
                * (
                    F(1, 5040)
                    + x2
                    * (
                        F(1, 362880)
                        + x2
                        * (
                            F(1, 39916800)
                            + x2
                            * (
                                F(1, 6227020800)
                                + x2
                                * (
                                    F(1, 1307674368000)
                                    + x2 * (F(1, 355687428096000) + x2 / F(121645100408832000))
                                )
                            )
                        )
                    )
                )
            )
        )
    )


def check_exact():
    print("=== 1. Exact Rational Verification (fractions.Fraction) ===")
    # 1. Virial algebraic identity on sample exact rational parameters
    cases = [
        (F(-2), F(1), F(3, 2), F(1, 2), F(2), F(1), F(3), F(2)),
        (F(-1), F(2), F(1), F(3, 4), F(5, 2), F(3, 2), F(4), F(5, 2)),
    ]
    for lam1, lam2, b, a, L1, R1, L2, R2 in cases:
        # Enforce virial equations by computing consistent boundary values or checking algebraic identity
        lhs1 = (lam1 + b * b - a) * R1 - (lam1 + b * b + a) * L1
        lhs2 = (lam2 + b * b - a) * R2 - (lam2 + b * b + a) * L2
        diff = (lam2 + b * b - a) * (R2 - R1) - (lam2 + b * b + a) * (L2 - L1) - (lam2 - lam1) * (L1 - R1)
        check(diff == lhs2 - lhs1, "virial algebraic identity failed")
    print("  [PASS] Virial algebraic identity exact in Q")

    # 2. Degree-19 Taylor ceiling and H branch bounds
    s118 = sin_taylor19_rat(F(118, 100))
    check(s118 > F(924605, 1000000), f"sinTaylor19(1.18) too small: {s118}")
    ceil_ratio = (F(118, 100) / s118) ** 2 * (F(1) + F(1, 10**10))
    check(ceil_ratio < F(17, 10), f"branch 1 ceiling >= 1.7: {float(ceil_ratio)}")
    check(sinh_taylor19_rat(F(19, 10)) > F(19, 10), "sinhTaylor19(1.9) <= 1.9")
    pi_lb = F(31415, 10000)
    pi_ub = F(31416, 10000)
    check(pi_ub * pi_ub / 4 < F(247, 100), "pi_ub^2/4 >= 2.47")
    check(F(275, 100) ** 2 - F(118, 100) ** 2 > F(576, 100), "H branch 1 failed")
    check(F(24, 10) ** 2 >= F(576, 100), "H branch 2 failed")
    check((pi_lb / 2) ** 2 + F(19, 10) ** 2 > F(576, 100), "H branch 3 failed")
    print(f"  [PASS] Degree-19 Taylor ceiling {float(ceil_ratio):.6f} < 1.7 and all 3 H > 5.76 branches exact in Q")

    # 3. Sum-rule & Schur rational bounds
    x2_lb = F(1, 3) - F(1) / (pi_lb * pi_lb)
    check(x2_lb > F(23, 100), f"X^2 lb <= 0.23: {float(x2_lb)}")
    lhs_schur = 2 * F(23, 100) * (F(576, 100) - F(17, 10))
    rhs_schur = 2 * (F(247, 100) + F(17, 10)) / F(576, 100)
    check(lhs_schur > rhs_schur, "rational Schur margin failed")
    print(f"  [PASS] Sum-rule lb {float(x2_lb):.6f} > 0.23 and Schur {float(lhs_schur):.4f} > {float(rhs_schur):.4f} exact in Q")

    # 4. Exact discrete two-crossing convex chord reduction
    # Construct D with sum(w*D) = 0, sum(w*x*D) = 0, crossings at -1/2, +1/2, signs (+, -, +)
    pts = [F(-3, 4), F(-1, 4), F(1, 4), F(3, 4)]
    D_vals = [F(1), F(-1), F(-1), F(1)]
    check(sum(D_vals) == 0, "D integral != 0")
    check(sum(x * d for x, d in zip(pts, D_vals)) == 0, "x*D integral != 0")
    for V_fn, name in [(lambda x: x * x, "x^2"), (lambda x: abs(x), "|x|")]:
        c1, c2 = F(-1, 2), F(1, 2)
        m = (V_fn(c2) - V_fn(c1)) / (c2 - c1)
        L_vals = [V_fn(c1) + m * (x - c1) for x in pts]
        prod_VD = sum(V_fn(x) * d for x, d in zip(pts, D_vals))
        prod_LD = sum(l * d for l, d in zip(L_vals, D_vals))
        check(prod_LD == 0, f"L*D != 0 for {name}")
        check(prod_VD > 0, f"V*D <= 0 for {name}")
    print("  [PASS] Discrete convex chord reduction exact in Q for V(x)=x^2, |x|")
    print("ALL EXACT RATIONAL CHECKS PASSED")


def free_eigen_mp(b):
    import mpmath as mp

    b = mp.mpf(b)
    prev_dps = mp.mp.dps
    if b >= 20 and mp.mp.dps < 140:
        mp.mp.dps = 140
    try:
        k1 = mp.findroot(lambda k: k * mp.tanh(k) - b, mp.sqrt(b) + mp.mpf("0.4"))
        E1 = -k1 * k1
        if abs(b - 1) < mp.mpf("1e-40"):
            E2 = mp.mpf(0)
            p2_info = ("lin", mp.mpf(0))
        elif b < 1:
            guess = mp.pi / 4 if b < mp.mpf("0.8") else mp.sqrt(3 * (1 - b))
            k2 = mp.findroot(lambda k: k / mp.tan(k) - b, guess)
            E2 = k2 * k2
            p2_info = ("sin", k2)
        else:
            q = mp.findroot(lambda x: x / mp.tanh(x) - b, b + mp.mpf("0.01"))
            E2 = -q * q
            p2_info = ("sinh", q)
        t = mp.findroot(
            lambda x: x * mp.tan(x) + b,
            (mp.pi / 2 + mp.mpf("1e-6"), mp.pi - mp.mpf("1e-6")),
            solver="anderson",
        )
        E3 = t * t
        s = mp.findroot(
            lambda x: x / mp.tan(x) - b,
            (mp.pi + mp.mpf("1e-6"), mp.mpf("1.5") * mp.pi - mp.mpf("1e-6")),
            solver="anderson",
        )
        E4 = s * s
        return E1, E2, E3, E4, k1, p2_info
    finally:
        mp.mp.dps = prev_dps


def X_and_moment_mp(k1, p2_info):
    import mpmath as mp

    n1 = mp.sqrt(mp.sinh(2 * k1) / (2 * k1) + 1)
    m2_1 = mp.quad(lambda x: x * x * mp.cosh(k1 * x) ** 2, [-1, 1]) / (n1 * n1)
    kind, val = p2_info
    if kind == "lin":
        n2 = mp.sqrt(mp.mpf(2) / 3)
        ip = mp.quad(lambda x: x * mp.cosh(k1 * x) * x, [-1, 1]) / (n1 * n2)
    elif kind == "sin":
        n2 = mp.sqrt(1 - mp.sin(2 * val) / (2 * val))
        ip = mp.quad(lambda x: x * mp.cosh(k1 * x) * mp.sin(val * x), [-1, 1]) / (n1 * n2)
    else:
        n2 = mp.sqrt(mp.sinh(2 * val) / (2 * val) - 1)
        ip = mp.quad(lambda x: x * mp.cosh(k1 * x) * mp.sinh(val * x), [-1, 1]) / (n1 * n2)
    return abs(ip), m2_1


def airy_eigs_50(a_val, b_val):
    import mpmath as mp
    import numpy as np

    a = mp.mpf(a_val)
    b = mp.mpf(b_val)
    al = -b
    a13 = a ** (mp.mpf(1) / 3)
    beta = al / a13
    af = float(a)
    alf = float(al)

    def det_fn(s):
        zL = -a13 - s
        zR = a13 - s
        AL = mp.airyai(zL, derivative=1) - beta * mp.airyai(zL)
        BL = mp.airybi(zL, derivative=1) - beta * mp.airybi(zL)
        AR = mp.airyai(zR, derivative=1) + beta * mp.airyai(zR)
        BR = mp.airybi(zR, derivative=1) + beta * mp.airybi(zR)
        return AL * BR - BL * AR

    def shoot(lam):
        steps = 200
        h = 2.0 / steps
        x = -1.0
        u = 1.0
        du = alf
        for _ in range(steps):
            k1_u, k1_du = du, (af * x - lam) * u
            xm = x + 0.5 * h
            u2, du2 = u + 0.5 * h * k1_u, du + 0.5 * h * k1_du
            k2_u, k2_du = du2, (af * xm - lam) * u2
            u3, du3 = u + 0.5 * h * k2_u, du + 0.5 * h * k2_du
            k3_u, k3_du = du3, (af * xm - lam) * u3
            x_next = x + h
            u4, du4 = u + h * k3_u, du + h * k3_du
            k4_u, k4_du = du4, (af * x_next - lam) * u4
            u += (h / 6.0) * (k1_u + 2.0 * k2_u + 2.0 * k3_u + k4_u)
            du += (h / 6.0) * (k1_du + 2.0 * k2_du + 2.0 * k3_du + k4_du)
            x = x_next
        return du + alf * u

    E1, E2, _, _, _, _ = free_eigen_mp(b)
    lo_g = float(E1) - float(a) - 0.5
    hi_g = float(E2) + float(a) + 2.0
    grid = np.linspace(lo_g, hi_g, 120)
    vals = [shoot(l) for l in grid]
    roots = []
    for i in range(len(grid) - 1):
        if vals[i] * vals[i + 1] < 0:
            lo, hi = float(grid[i]), float(grid[i + 1])
            vlo = vals[i]
            for _ in range(52):
                mid = 0.5 * (lo + hi)
                vm = shoot(mid)
                if vlo * vm <= 0:
                    hi = mid
                else:
                    lo, vlo = mid, vm
            roots.append(0.5 * (lo + hi))
            if len(roots) >= 2:
                break
    check(len(roots) >= 2, f"Failed to bracket 2 Airy roots at b={b_val}, a={a_val}")
    a23 = a ** (mp.mpf(2) / 3)
    s1 = mp.findroot(det_fn, mp.mpf(roots[0]) / a23, solver="secant")
    s2 = mp.findroot(det_fn, mp.mpf(roots[1]) / a23, solver="secant")
    return s1 * a23, s2 * a23


def convex_L1_gap_fd(V_fn, b_val, N=600):
    import numpy as np

    # Piecewise-linear FEM diagnostic on [-1, 1] with 4-point Gauss quadrature
    # (interior quadrature points avoid endpoint evaluation for unbounded L^1 potentials)
    h = 2.0 / N
    xs = np.linspace(-1.0, 1.0, N + 1)
    M = N + 1
    A = np.zeros((M, M))
    B = np.zeros((M, M))
    gp, gw = np.polynomial.legendre.leggauss(4)
    for e in range(N):
        x0, x1 = xs[e], xs[e + 1]
        xm = 0.5 * (x0 + x1)
        half = 0.5 * h
        for xi, wi in zip(gp, gw):
            xq = xm + half * float(xi)
            phi = [0.5 * (1.0 - float(xi)), 0.5 * (1.0 + float(xi))]
            dphi = [-1.0 / h, 1.0 / h]
            vq = V_fn(xq)
            w = half * float(wi)
            for i in range(2):
                for j in range(2):
                    A[e + i, e + j] += w * (dphi[i] * dphi[j] + vq * phi[i] * phi[j])
                    B[e + i, e + j] += w * (phi[i] * phi[j])
    A[0, 0] -= b_val
    A[N, N] -= b_val
    L = np.linalg.cholesky(B)
    Linv = np.linalg.inv(L)
    C = Linv @ A @ Linv.T
    C = 0.5 * (C + C.T)
    evals = np.linalg.eigvalsh(C)[:3]
    return float(evals[0]), float(evals[1]), float(evals[1] - evals[0])


def check_mpmath():
    import mpmath as mp

    mp.mp.dps = 50
    print("=== 2. High-Precision (50/140-Digit) Free Estimates, Airy Shooting & L^1 FEM Diagnostics ===")
    b_grid = [
        "0.5", "0.501", "0.51", "0.60", "0.75", "0.90", "0.99", "0.999",
        "1.0", "1.001", "1.1", "1.5", "2.0", "3.0", "4.0", "6.0", "10.0", "25.0", "100.0",
    ]
    max_ceil = mp.mpf("-1e9")
    max_G = mp.mpf(0)
    min_H = mp.mpf("1e9")
    min_X2 = mp.mpf("1e9")
    min_schur = mp.mpf("1e9")
    G100 = mp.mpf(0)
    for bs in b_grid:
        b = mp.mpf(bs)
        prev_dps = mp.mp.dps
        if b >= 20:
            mp.mp.dps = 140
        E1, E2, E3, E4, k1, p2_info = free_eigen_mp(b)
        G = E2 - E1
        H = E3 - E2
        X, m2_1 = X_and_moment_mp(k1, p2_info)
        X2 = X * X
        ceil = E2 + b * b
        a = mp.mpf("1.7")
        d = (-G + mp.sqrt(G * G + 4 * a * a * X2)) / 2
        schur = 2 * d * (H - a + d) - 2 * a * a / H
        check(G > 0, f"G <= 0 (underflowed) at b={bs}")
        check(ceil < mp.mpf("1.7"), f"E2+b^2 failed at b={bs}")
        check(G < mp.mpf("2.47"), f"G failed at b={bs}")
        check(H > mp.mpf("5.76"), f"H failed at b={bs}")
        check(E4 > mp.pi ** 2, f"E4 failed at b={bs}")
        check(m2_1 >= mp.mpf(1) / 3 - mp.mpf("1e-40"), f"m2_1 failed at b={bs}")
        check(X2 > mp.mpf("0.23"), f"X^2 failed at b={bs}")
        check(G * X2 <= 1, f"G*X^2 > 1 at b={bs}")
        check(schur > 0, f"Schur failed at b={bs}")
        max_ceil = max(max_ceil, ceil)
        max_G = max(max_G, G)
        min_H = min(min_H, H)
        min_X2 = min(min_X2, X2)
        min_schur = min(min_schur, schur)
        if bs == "100.0":
            G100 = G
        mp.mp.dps = prev_dps
    print(f"  [PASS] 19-point b in [0.5, 100]: max(E2+b^2)={float(max_ceil):.6f}, max(G_free)={float(max_G):.6f}, "
          f"min(H)={float(min_H):.6f}, min(X^2)={float(min_X2):.6f}, min(raw Schur)={float(min_schur):.6f}, G_free(100)={mp.nstr(G100, 6)} > 0")

    airy_cases = [
        ("0.5", "0.2"), ("0.51", "0.5"), ("0.75", "1.0"), ("1.0", "0.8"),
        ("1.5", "1.7"), ("2.0", "0.2"), ("2.0", "1.5"), ("4.0", "0.5"), ("8.0", "1.0"),
    ]
    for bs, as_ in airy_cases:
        b = mp.mpf(bs)
        a = mp.mpf(as_)
        E1, E2, _, _, k1, p2_info = free_eigen_mp(b)
        G = E2 - E1
        X, _ = X_and_moment_mp(k1, p2_info)
        d = (-G + mp.sqrt(G * G + 4 * a * a * X * X)) / 2
        l1, l2 = airy_eigs_50(as_, bs)
        check(l1 <= E1 - d + mp.mpf("1e-35"), f"lam1 > E1-d at b={bs}, a={as_}")
        check(l2 > E2 - d, f"lam2 <= E2-d at b={bs}, a={as_}")
        check(l2 - l1 > G, f"gap <= G at b={bs}, a={as_}")
    print(f"  [PASS] 50-digit Airy shooting across {len(airy_cases)} (b, a) pairs: lam1 <= E1-d, lam2 > E2-d, g(a) > G")

    # Non-affine convex L^1 potentials including endpoint-singular and unbounded (1-x)^(-1/2)
    pots = [
        ("x^2", lambda x: x * x),
        ("|x|", lambda x: abs(x)),
        ("(x-0.3)_+", lambda x: max(0.0, x - 0.3)),
        ("-sqrt(1-x^2)", lambda x: -math.sqrt(max(0.0, 1.0 - x * x))),
        ("(1-x)^(-1/2)", lambda x: (1.0 - x) ** (-0.5)),
    ]
    for b_f in [0.51, 1.0, 2.0, 4.0]:
        E1, E2, _, _, _, _ = free_eigen_mp(str(b_f))
        G_f = float(E2 - E1)
        for name, vfn in pots:
            _, _, g_v = convex_L1_gap_fd(vfn, b_f)
            check(g_v > G_f, f"Convex potential {name} failed at b={b_f}: {g_v} <= {G_f}")
    print("  [PASS] Non-affine L^1 convex FEM diagnostics (x^2, |x|, hinge, -sqrt(1-x^2), (1-x)^(-1/2)) exceed G across b in {0.51, 1, 2, 4}")
    print("ALL HIGH-PRECISION MPMATH CHECKS PASSED")


def check_scan():
    import mpmath as mp

    mp.mp.dps = 30
    print("=== 3. Adversarial Boundary-Hypothesis Scan (MT-425; Theorem & Lemma Premises) ===")
    # 1. Exact threshold b = 0.5 (alpha = -0.5)
    E1, E2, E3, E4, k1, p2_info = free_eigen_mp("0.5")
    X, _ = X_and_moment_mp(k1, p2_info)
    ceil05 = E2 + mp.mpf("0.25")
    G05 = E2 - E1
    H05 = E3 - E2
    X205 = X * X
    check(ceil05 < mp.mpf("1.7"), "E2+b^2 >= 1.7 at b=0.5")
    check(G05 < mp.mpf("2.47"), "G >= 2.47 at b=0.5")
    check(H05 > mp.mpf("5.76"), "H <= 5.76 at b=0.5")
    check(X205 > mp.mpf("0.23"), "X^2 <= 0.23 at b=0.5")
    print(f"  [PASS] Boundary b=0.50: E2+b^2={float(ceil05):.6f} < 1.7, G={float(G05):.6f} < 2.47, "
          f"H={float(H05):.6f} > 5.76, X^2={float(X205):.6f} > 0.23")
    # 2. Spectral sign-flip transition b = 1.0 (E2 = 0, p2(x) = sqrt(3/2)*x)
    E1, E2, E3, E4, k1, p2_info = free_eigen_mp("1.0")
    X, _ = X_and_moment_mp(k1, p2_info)
    check(abs(E2) < mp.mpf("1e-40"), "E2(1) != 0")
    print(f"  [PASS] Transition b=1.00: E2=0, E2+b^2=1.0 < 1.7, G={float(E2-E1):.6f}, H={float(E3-E2):.6f}, X^2={float(X*X):.6f}")
    # 3. Large-b collapse b = 25.0 (G exponentially small, Schur stays > 0 without dividing by G)
    mp.mp.dps = 140
    E1, E2, E3, E4, k1, p2_info = free_eigen_mp("25.0")
    G25 = E2 - E1
    H25 = E3 - E2
    X25, _ = X_and_moment_mp(k1, p2_info)
    check(G25 > 0, "G(25) <= 0")
    a = mp.mpf("1.7")
    d25 = (-G25 + mp.sqrt(G25 * G25 + 4 * a * a * X25 * X25)) / 2
    schur25 = 2 * d25 * (H25 - a + d25) - 2 * a * a / H25
    check(schur25 > 0, "Schur failed at b=25")
    mp.mp.dps = 30
    print(f"  [PASS] Asymptotic b=25.0: G_free={float(G25):.3e} (no division by G_free), H={float(H25):.3f}, X^2={float(X25*X25):.6f}, raw Schur={float(schur25):.3f} > 0")
    # 4. Large-a Airy half-line scaling at b=2.0, a=100.0 (a^(-2/3)*(lam_j + a) -> Neumann Airy roots)
    l1, l2 = airy_eigs_50("100.0", "2.0")
    a100 = mp.mpf("100.0")
    mu1_lim = mp.findroot(lambda z: mp.airyai(-z, derivative=1), mp.mpf("1.02"))
    mu2_lim = mp.findroot(lambda z: mp.airyai(-z, derivative=1), mp.mpf("3.25"))
    s1 = (l1 + a100) / (a100 ** (mp.mpf(2) / 3))
    s2 = (l2 + a100) / (a100 ** (mp.mpf(2) / 3))
    check(l2 - l1 > float(free_eigen_mp("2.0")[1] - free_eigen_mp("2.0")[0]), "Large-a Airy gap failed")
    check(abs((s2 - s1) - (mu2_lim - mu1_lim)) < mp.mpf("0.5"), "Large-a scaled gap far from Neumann Airy gap")
    print(f"  [PASS] Large-a Airy b=2.0, a=100.0: scaled ({float(s1):.4f}, {float(s2):.4f}) -> Neumann Airy ({float(mu1_lim):.4f}, {float(mu2_lim):.4f}), g={float(l2-l1):.4f}")
    # 5. Unbounded L^1 convex potential V(x) = (1-x)^(-1/2) at b=0.51
    _, _, g_unb = convex_L1_gap_fd(lambda x: (1.0 - x) ** (-0.5), 0.51)
    G051 = float(free_eigen_mp("0.51")[1] - free_eigen_mp("0.51")[0])
    check(g_unb > G051, "Unbounded L^1 convex test failed")
    print(f"  [PASS] Unbounded L^1 convex V(x)=(1-x)^(-1/2) at b=0.51: g={g_unb:.6f} > G={G051:.6f}")
    print("ALL BOUNDARY SCANS PASSED")


def check_sabotage():
    import mpmath as mp

    mp.mp.dps = 30
    print("=== 4. Paired Sabotage Controls (MT-424) ===")
    # Positive control: unsabotaged baseline passes
    E1, E2, E3, E4, k1, p2_info = free_eigen_mp("0.5")
    G = E2 - E1
    H = E3 - E2
    X, _ = X_and_moment_mp(k1, p2_info)
    X2 = X * X
    a_ok = mp.mpf("1.7")
    d_ok = (-G + mp.sqrt(G * G + 4 * a_ok * a_ok * X2)) / 2
    schur_ok = 2 * d_ok * (H - a_ok + d_ok) - 2 * a_ok * a_ok / H
    check(E2 + mp.mpf("0.25") < mp.mpf("1.7") and schur_ok > 0, "Positive control failed")
    print("  [PASS] Positive control (unsabotaged b=0.5, a=1.7): accepted")

    # Mutant S1: overclaimed ceiling a = 25.0 breaks Schur positivity at b=0.5 (a - d > H)
    a_bad = mp.mpf("25.0")
    d_bad = (-G + mp.sqrt(G * G + 4 * a_bad * a_bad * X2)) / 2
    schur_bad = 2 * d_bad * (H - a_bad + d_bad) - 2 * a_bad * a_bad / H
    check(schur_bad < 0, "Sabotage S1 failed to break Schur")
    print(f"  [PASS] Sabotage mutant S1 (a=25.0 breaks H-a+d, raw Schur={float(schur_bad):.3f} < 0): rejected as expected")

    # Mutant S2: stepping outside b >= 0.5 to b = 0.2 breaks E2 + b^2 < 1.7
    _, E2_02, _, _, _, _ = free_eigen_mp("0.2")
    ceil_02 = E2_02 + mp.mpf("0.04")
    check(ceil_02 > mp.mpf("1.7"), "Sabotage S2 failed to break ceiling at b=0.2")
    print(f"  [PASS] Sabotage mutant S2 (b=0.2 < 0.5 gives E2+b^2={float(ceil_02):.4f} > 1.7): rejected as expected")

    # Mutant S3: replacing convex chord with non-convex -x^2 breaks gap >= G
    _, _, g_nonconv = convex_L1_gap_fd(lambda x: -x * x, 2.0)
    G2 = float(free_eigen_mp("2.0")[1] - free_eigen_mp("2.0")[0])
    check(g_nonconv < G2, "Sabotage S3 failed: concave -x^2 did not reduce gap")
    print(f"  [PASS] Sabotage mutant S3 (concave V(x)=-x^2 gives g={g_nonconv:.5f} < G={G2:.5f}): rejected as expected")

    # Mutant S4: overclaimed H > 8.0 fails at b=0.5 (H=7.4926)
    check(H < mp.mpf("8.0"), "Sabotage S4 failed")
    print(f"  [PASS] Sabotage mutant S4 (overclaimed H > 8.0 at b=0.5 where H={float(H):.4f}): rejected as expected")

    print("ALL 4 SABOTAGE CHECKS PASSED")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exact", action="store_true")
    ap.add_argument("--mpmath", action="store_true")
    ap.add_argument("--scan", action="store_true")
    ap.add_argument("--sabotage", action="store_true")
    args = ap.parse_args()
    if not (args.exact or args.mpmath or args.scan or args.sabotage):
        ap.print_help()
        sys.exit(2)
    if args.exact:
        check_exact()
    if args.mpmath:
        check_mpmath()
    if args.scan:
        check_scan()
    if args.sabotage:
        check_sabotage()


if __name__ == "__main__":
    main()
