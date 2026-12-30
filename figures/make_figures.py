"""Generate publication figures for:
1D Robin Schrodinger Fundamental Gap Across Negative Couplings (alpha <= -1/2).

Uses Okabe-Ito colorblind-safe palette, translucent fills, attached callouts,
and vector PDF + high-DPI PNG outputs matching Rode MT-392 figure craft.
"""
import math
from pathlib import Path
import numpy as np
import mpmath as mp
from scipy import integrate, optimize
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
FIG_DIR = ROOT / "figures"
INTRO_FIG_DIR = ROOT / "intro" / "figures"
FIG_DIR.mkdir(parents=True, exist_ok=True)
INTRO_FIG_DIR.mkdir(parents=True, exist_ok=True)

# Okabe-Ito palette
OI_BLUE = "#0072B2"
OI_VERMILION = "#D55E00"
OI_GREEN = "#009E73"
OI_ORANGE = "#E69F00"
OI_PURPLE = "#CC79A7"
OI_DARK = "#222222"
OI_GRAY = "#666666"

plt.rcParams.update({
    "font.family": "serif",
    "font.size": 9.5,
    "axes.titlesize": 10.5,
    "axes.labelsize": 9.5,
    "xtick.labelsize": 8.5,
    "ytick.labelsize": 8.5,
    "legend.fontsize": 8.3,
    "axes.spines.top": False,
    "axes.spines.right": False,
})

mp.mp.dps = 30


def free_eigs(b_val):
    b = mp.mpf(b_val)
    k1 = mp.findroot(lambda k: k * mp.tanh(k) - b, mp.sqrt(b) + mp.mpf("0.4"))
    E1 = -k1 * k1
    if abs(b - 1) < 1e-12:
        E2 = mp.mpf(0)
        p2_info = ("lin", mp.mpf(0))
    elif b < 1:
        k2 = mp.findroot(lambda k: k / mp.tan(k) - b, mp.pi / 4 if b < 0.8 else mp.sqrt(3 * (1 - b)))
        E2 = k2 * k2
        p2_info = ("sin", k2)
    else:
        q = mp.findroot(lambda x: x / mp.tanh(x) - b, b + mp.mpf("0.05"))
        E2 = -q * q
        p2_info = ("sinh", q)
    t = mp.findroot(lambda x: x * mp.tan(x) + b, (mp.pi / 2 + 1e-5, mp.pi - 1e-5), solver="anderson")
    E3 = t * t
    n1 = mp.sqrt(mp.sinh(2 * k1) / (2 * k1) + 1)
    if p2_info[0] == "lin":
        n2 = mp.sqrt(mp.mpf(2) / 3)
        ip = mp.quad(lambda x: x * mp.cosh(k1 * x) * x, [-1, 1]) / (n1 * n2)
    elif p2_info[0] == "sin":
        v = p2_info[1]
        n2 = mp.sqrt(1 - mp.sin(2 * v) / (2 * v))
        ip = mp.quad(lambda x: x * mp.cosh(k1 * x) * mp.sin(v * x), [-1, 1]) / (n1 * n2)
    else:
        v = p2_info[1]
        n2 = mp.sqrt(mp.sinh(2 * v) / (2 * v) - 1)
        ip = mp.quad(lambda x: x * mp.cosh(k1 * x) * mp.sinh(v * x), [-1, 1]) / (n1 * n2)
    return float(E1), float(E2), float(E3), float(ip * ip)


def solve_affine_modes(a, b, xs):
    """Return (lam1, lam2, u1(xs), u2(xs)) for -u'' + a*x*u = lam*u, u'(-1)=-b*u(-1), u'(1)=b*u(1)."""
    def shoot(lam):
        sol = integrate.solve_ivp(
            lambda x, y: [y[1], (a * x - lam) * y[0]],
            (-1.0, 1.0), [1.0, -b], method="RK45", rtol=1e-7, atol=1e-9, max_step=0.05
        )
        return sol.y[1, -1] - b * sol.y[0, -1]

    E1, E2, _, _ = free_eigs(b)
    grid = np.linspace(E1 - a - 0.5, E2 + a + 2.0, 35)
    vals = [shoot(l) for l in grid]
    roots = []
    for i in range(len(grid) - 1):
        if vals[i] * vals[i + 1] < 0:
            roots.append(optimize.brentq(shoot, grid[i], grid[i + 1], xtol=1e-9))
            if len(roots) >= 2:
                break
    out_u = []
    for lam in roots[:2]:
        sol = integrate.solve_ivp(
            lambda x, y: [y[1], (a * x - lam) * y[0]],
            (-1.0, 1.0), [1.0, -b], t_eval=xs, method="RK45", rtol=1e-8, atol=1e-10, max_step=0.02
        )
        u = sol.y[0]
        norm = math.sqrt(float(np.trapezoid(u * u, xs)))
        out_u.append(u / norm)
    # Ensure u1 > 0 and u2(1) > 0
    if out_u[0][0] < 0:
        out_u[0] = -out_u[0]
    if out_u[1][-1] < 0:
        out_u[1] = -out_u[1]
    return roots[0], roots[1], out_u[0], out_u[1]


def make_fig1():
    bs = np.linspace(0.5, 4.0, 71)
    ceils, gs, hs = [], [], []
    for b in bs:
        E1, E2, E3, _ = free_eigs(b)
        ceils.append(E2 + b * b)
        gs.append(E2 - E1)
        hs.append(E3 - E2)

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.2, 4.0), constrained_layout=True)

    # Panel A: Uniform free bounds across b >= 0.5
    ax1.plot(bs, ceils, color=OI_BLUE, lw=2.0, label=r"Virial ceiling $E_2(b) + b^2$")
    ax1.plot(bs, gs, color=OI_VERMILION, lw=1.8, linestyle="--", label=r"Free gap $G_{\mathrm{free}}(b) = E_2 - E_1$")
    ax1.axhline(1.7, color=OI_BLUE, ls=":", lw=1.2)
    ax1.axhline(2.47, color=OI_VERMILION, ls=":", lw=1.1, alpha=0.8)
    ax1.fill_between(bs, ceils, 1.7, where=np.array(ceils) <= 1.7, color=OI_BLUE, alpha=0.08)
    ax1.scatter([0.5, 1.0], [ceils[0], 1.0], color=OI_BLUE, s=22, zorder=5)
    ax1.annotate(r"$1.609 < 1.7$ at $b=1/2$", xy=(0.5, ceils[0]), xytext=(1.22, 1.50),
                 arrowprops=dict(arrowstyle="->", color=OI_BLUE, lw=0.9), fontsize=8.3, color=OI_BLUE)
    ax1.annotate(r"$G_{\mathrm{free}}(1/2) = 1.954 < 2.47$", xy=(0.5, gs[0]), xytext=(1.1, 2.15),
                 arrowprops=dict(arrowstyle="->", color=OI_VERMILION, lw=0.9), fontsize=8.3, color=OI_VERMILION)
    ax1.set_xlim(0.45, 4.0)
    ax1.set_ylim(0.0, 2.65)
    ax1.set_xlabel(r"Destabilizing coupling $b = -\alpha \geq 1/2$")
    ax1.set_ylabel("Free spectral quantity")
    ax1.set_title(r"(a) Virial ceiling and free gap ($b \geq 1/2$)")
    ax1.legend(loc="upper right", frameon=True, framealpha=0.92)

    # Panel B: Shooting excess g(a) - G vs Schur margin at b = 2.0 (alpha = -2)
    b0 = 2.0
    E1, E2, E3, X2 = free_eigs(b0)
    G0 = E2 - E1
    H0 = E3 - E2
    a_vals = np.linspace(0.02, 2.1, 32)
    excess_exact = []
    schur_lb = []
    for a in a_vals:
        l1, l2, _, _ = solve_affine_modes(a, b0, np.linspace(-1, 1, 401))
        excess_exact.append((l2 - l1) - G0)
        if a <= 1.7 + 1e-9:
            d = 0.5 * (-G0 + math.sqrt(G0 * G0 + 4.0 * a * a * X2))
            # Lower eigenvalue of 2x2 matrix [[2d, -r], [-r, H-a+d]]
            r = a * math.sqrt(2.0 / H0)
            tr = 2.0 * d + (H0 - a + d)
            det = 2.0 * d * (H0 - a + d) - r * r
            mu_min = 0.5 * (tr - math.sqrt(max(0.0, tr * tr - 4.0 * det)))
            schur_lb.append(mu_min)
        else:
            schur_lb.append(np.nan)

    ax2.plot(a_vals, excess_exact, color=OI_BLUE, lw=2.0, label=r"Shooting excess $g(a; -2) - G(-2)$")
    mask = a_vals <= 1.7 + 1e-9
    ax2.plot(a_vals[mask], np.array(schur_lb)[mask], color=OI_GREEN, lw=1.8, ls="--",
             label=r"Schur lower bound $\mu_{\min}(M) > 0$")
    ax2.axvline(1.7, color=OI_VERMILION, ls=":", lw=1.4)
    ax2.axvspan(1.7, 2.15, color=OI_VERMILION, alpha=0.08, label=r"Virial exclusion $a \geq 1.7$")
    ax2.axhline(0.0, color=OI_GRAY, lw=0.8)
    ax2.annotate(r"Step 1 ceiling $a = 1.7$", xy=(1.7, 0.75), xytext=(1.02, 0.60),
                 arrowprops=dict(arrowstyle="->", color=OI_VERMILION, lw=0.9), fontsize=8.3, color=OI_VERMILION)
    ax2.set_xlim(0.0, 2.15)
    ax2.set_ylim(-0.05, 2.25)
    ax2.set_xlabel(r"Affine slope $a > 0$")
    ax2.set_ylabel(r"Gap excess over $G(-2)$")
    ax2.set_title(r"(b) Schur lower bound vs. shooting affine excess ($b = 2$)")
    ax2.legend(loc="upper left", frameon=True, framealpha=0.92)

    fig.savefig(FIG_DIR / "fig1_affine_closure.pdf")
    fig.savefig(FIG_DIR / "fig1_affine_closure.png", dpi=240)
    plt.close(fig)


def make_fig2():
    xs = np.linspace(-1.0, 1.0, 801)
    # At b = 0.55, a = 0.15 (< a_* ~ 0.46), D(x) = u2^2 - u1^2 has two asymmetric crossings (+, -, +)
    _, _, u1, u2 = solve_affine_modes(0.15, 0.55, xs)
    D = u2 * u2 - u1 * u1
    # Find two crossings
    idx = np.where(D[:-1] * D[1:] < 0)[0]
    assert len(idx) == 2, f"Expected 2 crossings, got {len(idx)}"
    x1 = xs[idx[0]] - D[idx[0]] * (xs[idx[0] + 1] - xs[idx[0]]) / (D[idx[0] + 1] - D[idx[0]])
    x2 = xs[idx[1]] - D[idx[1]] * (xs[idx[1] + 1] - xs[idx[1]]) / (D[idx[1] + 1] - D[idx[1]])

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.2, 3.9), constrained_layout=True)

    # Panel A: D(x) = u2^2 - u1^2 with +, -, + signs
    ax1.plot(xs, D, color=OI_BLUE, lw=2.0, label=r"$D(x) = u_2(x)^2 - u_1(x)^2$")
    ax1.axhline(0.0, color=OI_GRAY, lw=0.9)
    ax1.fill_between(xs, 0.0, D, where=D >= 0, color=OI_GREEN, alpha=0.18, label=r"$D(x) > 0$ outer regions")
    ax1.fill_between(xs, 0.0, D, where=D < 0, color=OI_VERMILION, alpha=0.16, label=r"$D(x) < 0$ inner region")
    ax1.scatter([x1, x2], [0.0, 0.0], color=OI_DARK, s=26, zorder=5)
    ax1.annotate(rf"$x_1 \approx {x1:.2f}$", xy=(x1, 0.0), xytext=(x1 - 0.36, -0.35),
                 arrowprops=dict(arrowstyle="->", color=OI_DARK, lw=0.9), fontsize=8.3)
    ax1.annotate(rf"$x_2 \approx {x2:.2f}$", xy=(x2, 0.0), xytext=(x2 + 0.14, -0.35),
                 arrowprops=dict(arrowstyle="->", color=OI_DARK, lw=0.9), fontsize=8.3)
    ax1.set_xlim(-1.02, 1.02)
    ax1.set_ylim(-0.46, 0.75)
    ax1.set_xlabel(r"Position $x \in [-1, 1]$")
    ax1.set_ylabel(r"$D(x) = u_2^2 - u_1^2$")
    ax1.set_title(r"(a) Two-crossing profile of $D$ ($b=0.55,\, a=0.15$)")
    ax1.legend(loc="upper center", frameon=True, framealpha=0.92)

    # Panel B: Convex V(x) = 1.2 * x^2 vs secant chord L(x) through x1, x2
    V = 1.2 * xs * xs
    V1 = 1.2 * x1 * x1
    V2 = 1.2 * x2 * x2
    L = V1 + ((V2 - V1) / (x2 - x1)) * (xs - x1)
    ax2.plot(xs, V, color=OI_BLUE, lw=2.0, label=r"Convex $V(x)$")
    ax2.plot(xs, L, color=OI_VERMILION, lw=1.7, ls="--", label=r"Chord $L(x)$ through $x_1, x_2$")
    ax2.fill_between(xs, L, V, where=V >= L, color=OI_GREEN, alpha=0.18, label=r"$(V-L)D \geq 0$")
    ax2.fill_between(xs, L, V, where=V < L, color=OI_GREEN, alpha=0.18)
    ax2.scatter([x1, x2], [V1, V2], color=OI_DARK, s=26, zorder=5)
    ax2.annotate(r"$(V-L)\geq 0,\, D>0$", xy=(-0.82, 0.80), xytext=(-0.92, 1.02),
                 arrowprops=dict(arrowstyle="->", color=OI_GREEN, lw=0.9), fontsize=8.2, color=OI_GREEN)
    ax2.annotate(r"$(V-L)\leq 0,\, D<0$", xy=(0.0, 0.08), xytext=(-0.32, 0.45),
                 arrowprops=dict(arrowstyle="->", color=OI_GREEN, lw=0.9), fontsize=8.2, color=OI_GREEN)
    ax2.set_xlim(-1.02, 1.02)
    ax2.set_ylim(-0.05, 1.32)
    ax2.set_xlabel(r"Position $x \in [-1, 1]$")
    ax2.set_ylabel("Potential value")
    ax2.set_title("(b) Convex two-crossing chord reduction")
    ax2.legend(loc="upper center", frameon=True, framealpha=0.92)

    fig.savefig(FIG_DIR / "fig2_convex_chord.pdf")
    fig.savefig(FIG_DIR / "fig2_convex_chord.png", dpi=240)
    plt.close(fig)


def make_intro_fig():
    xs = np.linspace(-1.0, 1.0, 601)
    _, _, u1_free, u2_free = solve_affine_modes(0.0, 2.0, xs)
    _, _, u1_tilt, u2_tilt = solve_affine_modes(0.4, 2.0, xs)

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(9.8, 3.7), constrained_layout=True)

    # Panel A: Ground state u1 curves upward at negative Robin walls (log-convex!)
    ax1.plot(xs, u1_free, color=OI_BLUE, lw=2.0, label=r"Free ground state ($a=0$)")
    ax1.plot(xs, u1_tilt, color=OI_VERMILION, lw=1.8, ls="--", label=r"Tilted ground state ($a=0.4$)")
    ax1.annotate("Boundary amplification\n" + r"($u'(\pm 1) = \mp \alpha u(\pm 1)$, $\alpha=-2$)",
                 xy=(-0.97, u1_free[8]), xytext=(-0.62, 1.08),
                 arrowprops=dict(arrowstyle="->", color=OI_BLUE, lw=0.9), fontsize=8.2, color=OI_BLUE)
    ax1.set_xlim(-1.03, 1.03)
    ax1.set_xlabel(r"Position $x \in [-1, 1]$")
    ax1.set_ylabel(r"Normalized amplitude $u_1(x)$")
    ax1.set_title(r"(a) Wall-clinging ground states for $\alpha = -2$")
    ax1.legend(loc="upper right", frameon=True, framealpha=0.92)

    # Panel B: Gap g(a) vs free gap G across a >= 0 for alpha = -0.6, -1.0, -2.0
    a_grid = np.linspace(0.0, 2.2, 23)
    for b_val, col, ls, lbl in [
        (0.6, OI_BLUE, "-", r"$\alpha = -0.6$"),
        (1.0, OI_GREEN, "--", r"$\alpha = -1.0$"),
        (2.0, OI_VERMILION, "-.", r"$\alpha = -2.0$"),
    ]:
        E1, E2, _, _ = free_eigs(b_val)
        G0 = E2 - E1
        gaps = []
        for a in a_grid:
            if a == 0.0:
                gaps.append(G0)
            else:
                l1, l2, _, _ = solve_affine_modes(a, b_val, np.linspace(-1, 1, 301))
                gaps.append(l2 - l1)
        ax2.plot(a_grid, gaps, color=col, ls=ls, lw=1.9, label=lbl)
        ax2.axhline(G0, color=col, ls=":", lw=0.9, alpha=0.7)
    ax2.set_xlim(0.0, 2.2)
    ax2.set_xlabel(r"Tilt slope $a \geq 0$")
    ax2.set_ylabel(r"Fundamental gap $\lambda_2 - \lambda_1$")
    ax2.set_title(r"(b) Tilt always widens the gap ($\alpha < -1/2$)")
    ax2.legend(loc="upper left", frameon=True, framealpha=0.92)

    fig.savefig(INTRO_FIG_DIR / "fig1_robin_gap_intro.pdf")
    fig.savefig(INTRO_FIG_DIR / "fig1_robin_gap_intro.png", dpi=240)
    plt.close(fig)


if __name__ == "__main__":
    make_fig1()
    make_fig2()
    make_intro_fig()
    print("Generated all figures in figures/ and intro/figures/")
