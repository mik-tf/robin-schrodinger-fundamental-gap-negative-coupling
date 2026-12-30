/* Zero-libm strict C99 degree-21+ Taylor interval certifier for:
 * 1D Robin Schrodinger Fundamental Gap Across Negative Couplings alpha <= -1/2.
 *
 * Certifies uniformly for ALL b = -alpha >= 1/2:
 *   - 240 contiguous dyadic subintervals covering b in [0.5, 8.0] (db = 1/32,
 *     with exact nodes at b = 1.0 and b = 2.0)
 *   - Analytic asymptotic tail b in [8.0, +inf)
 *   - Free eigenvalue roots:
 *       E1 = -k1^2  (k1 * tanh(k1) = b, k1 > 0)
 *       E2 = +k2^2  (k2 * cot(k2) = b on (0, pi/2) for 1/2 <= b < 1), 0 at b=1,
 *            -q^2   (q * coth(q) = b on (0, inf) for b > 1)
 *       E3 =  t^2   (-t * tan(t) = b on (pi/2, pi))
 *       E4 =  s^2   (s * cot(s) = b on (pi, 3*pi/2))
 *   - Uniform bounds across ALL b >= 1/2:
 *       E2 + b^2 < 1.7,  G = E2 - E1 < 2.47,  H = E3 - E2 > 5.76,  E4 > pi^2,
 *       X^2 >= 1/3 - 1/(E4 - E1) > 0.23,  and Schur positivity at worst a = 1.7:
 *       2 * X^2 * (H - 1.7) - 2 * (G + 1.7) / H > 0.
 *   - Paired sabotage controls (--sabotage): positive baseline + 4 failing mutants.
 *
 * Pure ISO C99, zero <math.h>, zero <fenv.h>, zero -lm.
 * Assumes IEEE-754 binary64 arithmetic with gradual underflow and round-to-nearest-even
 * rounding mode (compile with: -std=c99 -pedantic -Wall -Wextra -Werror -ffp-contract=off -mno-fma -fno-builtin).
 * All printed hexadecimal floats (%a) are exact; decimal summaries are rounded strictly outward.
 */
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    double lo;
    double hi;
} iv;

static uint64_t dbl_to_bits(double x) {
    uint64_t u = 0;
    memcpy(&u, &x, sizeof(u));
    return u;
}

static double bits_to_dbl(uint64_t u) {
    double x = 0.0;
    memcpy(&x, &u, sizeof(x));
    return x;
}

static void check_finite(double x, const char *ctx) {
    uint64_t u = dbl_to_bits(x);
    uint64_t exp_bits = (u >> 52) & 0x7ffULL;
    if (exp_bits == 0x7ffULL) {
        fprintf(stderr, "FATAL: non-finite IEEE-754 double in %s\n", ctx);
        exit(2);
    }
}

/* Nudge strictly outward by 1 ULP under round-to-nearest-even (error <= 0.5 ulp). */
static double nudge_down(double x) {
    check_finite(x, "nudge_down");
    uint64_t u = dbl_to_bits(x);
    if ((u & 0x7fffffffffffffffULL) == 0ULL) {
        return bits_to_dbl(0x8000000000000001ULL); /* -DBL_TRUE_MIN */
    }
    if ((u >> 63) == 0ULL) {
        u -= 1ULL;
    } else {
        u += 1ULL;
    }
    double r = bits_to_dbl(u);
    check_finite(r, "nudge_down_out");
    return r;
}

static double nudge_up(double x) {
    check_finite(x, "nudge_up");
    uint64_t u = dbl_to_bits(x);
    if ((u & 0x7fffffffffffffffULL) == 0ULL) {
        return bits_to_dbl(0x0000000000000001ULL); /* +DBL_TRUE_MIN */
    }
    if ((u >> 63) == 0ULL) {
        u += 1ULL;
    } else {
        u -= 1ULL;
    }
    double r = bits_to_dbl(u);
    check_finite(r, "nudge_up_out");
    return r;
}

static iv iv_pt(double x) {
    check_finite(x, "iv_pt");
    iv r;
    r.lo = x;
    r.hi = x;
    return r;
}

static iv iv_mk(double lo, double hi) {
    check_finite(lo, "iv_mk_lo");
    check_finite(hi, "iv_mk_hi");
    if (lo > hi) {
        fprintf(stderr, "FATAL: inverted interval\n");
        exit(2);
    }
    iv r;
    r.lo = lo;
    r.hi = hi;
    return r;
}

static iv iv_neg(iv a) {
    iv r;
    r.lo = -a.hi;
    r.hi = -a.lo;
    return r;
}

static iv iv_add(iv a, iv b) {
    return iv_mk(nudge_down(a.lo + b.lo), nudge_up(a.hi + b.hi));
}

static iv iv_sub(iv a, iv b) {
    return iv_mk(nudge_down(a.lo - b.hi), nudge_up(a.hi - b.lo));
}

static iv iv_mul(iv a, iv b) {
    double p0 = a.lo * b.lo;
    double p1 = a.lo * b.hi;
    double p2 = a.hi * b.lo;
    double p3 = a.hi * b.hi;
    double mn = p0;
    if (p1 < mn) mn = p1;
    if (p2 < mn) mn = p2;
    if (p3 < mn) mn = p3;
    double mx = p0;
    if (p1 > mx) mx = p1;
    if (p2 > mx) mx = p2;
    if (p3 > mx) mx = p3;
    return iv_mk(nudge_down(mn), nudge_up(mx));
}

static iv iv_sq(iv a) {
    if (a.lo >= 0.0) {
        return iv_mk(nudge_down(a.lo * a.lo), nudge_up(a.hi * a.hi));
    }
    if (a.hi <= 0.0) {
        return iv_mk(nudge_down(a.hi * a.hi), nudge_up(a.lo * a.lo));
    }
    double p1 = a.lo * a.lo;
    double p2 = a.hi * a.hi;
    return iv_mk(0.0, nudge_up(p1 > p2 ? p1 : p2));
}

static iv iv_div(iv a, iv b) {
    if (b.lo <= 0.0 && b.hi >= 0.0) {
        fprintf(stderr, "FATAL: interval division straddling zero\n");
        exit(2);
    }
    double q0 = a.lo / b.lo;
    double q1 = a.lo / b.hi;
    double q2 = a.hi / b.lo;
    double q3 = a.hi / b.hi;
    double mn = q0;
    if (q1 < mn) mn = q1;
    if (q2 < mn) mn = q2;
    if (q3 < mn) mn = q3;
    double mx = q0;
    if (q1 > mx) mx = q1;
    if (q2 > mx) mx = q2;
    if (q3 > mx) mx = q3;
    return iv_mk(nudge_down(mn), nudge_up(mx));
}

static iv iv_abs(iv a) {
    if (a.lo >= 0.0) return a;
    if (a.hi <= 0.0) return iv_neg(a);
    return iv_mk(0.0, (-a.lo > a.hi) ? -a.lo : a.hi);
}

/* Machin's formula pi = 16*atan(1/5) - 4*atan(1/239) via degree-31 Taylor interval. */
static iv iv_atan_small(iv x) {
    iv x2 = iv_sq(x);
    iv sum = iv_pt(0.0);
    iv term = x;
    for (int k = 0; k <= 15; ++k) {
        iv denom = iv_pt((double)(2 * k + 1));
        iv piece = iv_div(term, denom);
        if (k % 2 == 0) {
            sum = iv_add(sum, piece);
        } else {
            sum = iv_sub(sum, piece);
        }
        term = iv_mul(term, x2);
    }
    /* Remainder <= |x|^33 / 33 */
    iv ax = iv_abs(x);
    iv rem_b = iv_div(iv_mul(term, iv_pt(1.0)), iv_pt(33.0));
    iv rem = iv_mk(-rem_b.hi, rem_b.hi);
    (void)ax;
    return iv_add(sum, rem);
}

static iv PI_IV;

static void init_pi(void) {
    iv a1 = iv_atan_small(iv_div(iv_pt(1.0), iv_pt(5.0)));
    iv a2 = iv_atan_small(iv_div(iv_pt(1.0), iv_pt(239.0)));
    PI_IV = iv_sub(iv_mul(iv_pt(16.0), a1), iv_mul(iv_pt(4.0), a2));
}

/* Degree-22 Taylor interval for exp(x) on [-20, 20] via 5 halvings (|t| <= 0.625). */
static iv iv_exp(iv x) {
    if (x.lo < -20.0 || x.hi > 20.0) {
        fprintf(stderr, "FATAL: iv_exp argument out of [-20, 20]\n");
        exit(2);
    }
    iv t = iv_div(x, iv_pt(32.0));
    iv sum = iv_pt(1.0);
    for (int k = 22; k >= 1; --k) {
        sum = iv_add(iv_pt(1.0), iv_div(iv_mul(sum, t), iv_pt((double)k)));
    }
    /* Lagrange remainder on [-0.625, 0.625]: |R_23(t)| <= 2 * |t|^23 / 23! */
    iv at = iv_abs(t);
    iv p23 = iv_pt(1.0);
    iv fact23 = iv_pt(1.0);
    for (int k = 1; k <= 23; ++k) {
        p23 = iv_mul(p23, at);
        fact23 = iv_mul(fact23, iv_pt((double)k));
    }
    iv rem_b = iv_div(iv_mul(iv_pt(2.0), p23), fact23);
    iv r = iv_add(sum, iv_mk(-rem_b.hi, rem_b.hi));
    if (r.lo <= 0.0) {
        fprintf(stderr, "FATAL: iv_exp scaled factor non-positive\n");
        exit(2);
    }
    for (int s = 0; s < 5; ++s) {
        r = iv_sq(r);
    }
    return r;
}

static iv iv_cosh(iv x) {
    iv ep = iv_exp(x);
    iv em = iv_exp(iv_neg(x));
    return iv_mul(iv_add(ep, em), iv_pt(0.5));
}

/* Degree-21 Taylor interval for sinh(x) when |x| <= 1, else (exp(x)-exp(-x))/2. */
static iv iv_sinh(iv x) {
    iv ax = iv_abs(x);
    if (ax.hi <= 1.0) {
        /* sinh(x) = sum_{m=0}^{10} x^{2m+1}/(2m+1)! + R_23(x), |R_23| <= 2*|x|^23/23! */
        iv x2 = iv_sq(x);
        iv poly = iv_pt(1.0);
        for (int m = 10; m >= 1; --m) {
            double denom = (double)(2 * m) * (double)(2 * m + 1);
            poly = iv_add(iv_pt(1.0), iv_div(iv_mul(poly, x2), iv_pt(denom)));
        }
        iv sum = iv_mul(x, poly);
        iv p23 = iv_pt(1.0);
        iv fact23 = iv_pt(1.0);
        for (int k = 1; k <= 23; ++k) {
            p23 = iv_mul(p23, ax);
            fact23 = iv_mul(fact23, iv_pt((double)k));
        }
        iv rem_b = iv_div(iv_mul(iv_pt(2.0), p23), fact23);
        return iv_add(sum, iv_mk(-rem_b.hi, rem_b.hi));
    }
    iv ep = iv_exp(x);
    iv em = iv_exp(iv_neg(x));
    return iv_mul(iv_sub(ep, em), iv_pt(0.5));
}

/* Degree-21 sin and degree-22 cos on [0, pi/2] with exact Lagrange remainder. */
static iv iv_sin_q1(iv u) {
    if (u.lo < 0.0 || u.hi > 1.6) {
        fprintf(stderr, "FATAL: iv_sin_q1 argument out of [0, 1.6]\n");
        exit(2);
    }
    iv u2 = iv_sq(u);
    iv poly = iv_pt(1.0);
    for (int m = 10; m >= 1; --m) {
        double denom = (double)(2 * m) * (double)(2 * m + 1);
        poly = iv_sub(iv_pt(1.0), iv_div(iv_mul(poly, u2), iv_pt(denom)));
    }
    iv sum = iv_mul(u, poly);
    iv p23 = iv_pt(1.0);
    iv fact23 = iv_pt(1.0);
    for (int k = 1; k <= 23; ++k) {
        p23 = iv_mul(p23, u);
        fact23 = iv_mul(fact23, iv_pt((double)k));
    }
    iv rem_b = iv_div(p23, fact23);
    iv res = iv_add(sum, iv_mk(-rem_b.hi, rem_b.hi));
    if (res.lo < 0.0) res.lo = 0.0;
    if (res.hi > 1.0) res.hi = 1.0;
    return res;
}

static iv iv_cos_q1(iv u) {
    if (u.lo < 0.0 || u.hi > 1.5707) {
        fprintf(stderr, "FATAL: iv_cos_q1 argument out of [0, 1.5707] subset (0, pi/2)\n");
        exit(2);
    }
    iv u2 = iv_sq(u);
    iv poly = iv_pt(1.0);
    for (int m = 11; m >= 1; --m) {
        double denom = (double)(2 * m - 1) * (double)(2 * m);
        poly = iv_sub(iv_pt(1.0), iv_div(iv_mul(poly, u2), iv_pt(denom)));
    }
    iv p24 = iv_pt(1.0);
    iv fact24 = iv_pt(1.0);
    for (int k = 1; k <= 24; ++k) {
        p24 = iv_mul(p24, u);
        fact24 = iv_mul(fact24, iv_pt((double)k));
    }
    iv rem_b = iv_div(p24, fact24);
    iv res = iv_add(poly, iv_mk(-rem_b.hi, rem_b.hi));
    if (res.hi > 1.0) res.hi = 1.0;
    return res;
}

/* Sign-verified interval bisection for monotone branch quotients. */
typedef iv (*res_fn)(iv x, iv b);

/* k * sinh(k) - b * cosh(k): unique branch root on k > 0 where k*tanh(k) = b is increasing.
 * Endpoint signs opposite: negative on left bracket, positive on right bracket. */
static iv res_k1(iv k, iv b) {
    return iv_sub(iv_mul(k, iv_sinh(k)), iv_mul(b, iv_cosh(k)));
}

/* k * cos(k) - b * sin(k) on (0, pi/2): quotient k*cot(k) strictly decreases with opposite endpoint signs. */
static iv res_k2_lt1(iv k, iv b) {
    return iv_sub(iv_mul(k, iv_cos_q1(k)), iv_mul(b, iv_sin_q1(k)));
}

/* q * cosh(q) - b * sinh(q) on (0, inf): quotient q*coth(q) strictly increases with opposite endpoint signs. */
static iv res_q_gt1(iv q, iv b) {
    return iv_sub(iv_mul(q, iv_cosh(q)), iv_mul(b, iv_sinh(q)));
}

/* t * sin(pi - t) - b * cos(pi - t) on (pi/2, pi): quotient -t*tan(t) strictly decreases with opposite signs. */
static iv res_t(iv t, iv b) {
    iv u = iv_sub(PI_IV, t);
    return iv_sub(iv_mul(t, iv_sin_q1(u)), iv_mul(b, iv_cos_q1(u)));
}

/* s * cos(s - pi) - b * sin(s - pi) on (pi, 3*pi/2): quotient s*cot(s) strictly decreases with opposite signs. */
static iv res_s(iv s, iv b) {
    iv u = iv_sub(s, PI_IV);
    return iv_sub(iv_mul(s, iv_cos_q1(u)), iv_mul(b, iv_sin_q1(u)));
}

static int bisect_root(res_fn fn, iv b, double lo, double hi, int increasing, const char *label, int quiet_ok) {
    iv flo = fn(iv_pt(lo), b);
    iv fhi = fn(iv_pt(hi), b);
    if (increasing) {
        if (!(flo.hi < 0.0 && fhi.lo > 0.0)) {
            if (!quiet_ok) {
                fprintf(stderr, "FAIL bracket (%s, inc): lo=%.6g [%.3g,%.3g], hi=%.6g [%.3g,%.3g]\n",
                        label, lo, flo.lo, flo.hi, hi, fhi.lo, fhi.hi);
            }
            return 0;
        }
    } else {
        if (!(flo.lo > 0.0 && fhi.hi < 0.0)) {
            if (!quiet_ok) {
                fprintf(stderr, "FAIL bracket (%s, dec): lo=%.6g [%.3g,%.3g], hi=%.6g [%.3g,%.3g]\n",
                        label, lo, flo.lo, flo.hi, hi, fhi.lo, fhi.hi);
            }
            return 0;
        }
    }
    for (int it = 0; it < 54; ++it) {
        double mid = 0.5 * (lo + hi);
        if (mid <= lo || mid >= hi) break;
        iv fmid = fn(iv_pt(mid), b);
        if (increasing) {
            if (fmid.hi < 0.0) {
                lo = mid;
            } else if (fmid.lo > 0.0) {
                hi = mid;
            } else {
                break;
            }
        } else {
            if (fmid.lo > 0.0) {
                lo = mid;
            } else if (fmid.hi < 0.0) {
                hi = mid;
            } else {
                break;
            }
        }
    }
    flo = fn(iv_pt(lo), b);
    fhi = fn(iv_pt(hi), b);
    if (increasing) {
        if (!(flo.hi < 0.0 && fhi.lo > 0.0)) {
            if (!quiet_ok) fprintf(stderr, "FAIL final enclosure (%s, inc)\n", label);
            return 0;
        }
    } else {
        if (!(flo.lo > 0.0 && fhi.hi < 0.0)) {
            if (!quiet_ok) fprintf(stderr, "FAIL final enclosure (%s, dec)\n", label);
            return 0;
        }
    }
    return 1;
}

static iv bisect_root_iv(res_fn fn, iv b, double lo, double hi, int increasing, const char *label, int quiet_ok, int *ok) {
    iv flo = fn(iv_pt(lo), b);
    iv fhi = fn(iv_pt(hi), b);
    *ok = 0;
    if (increasing) {
        if (!(flo.hi < 0.0 && fhi.lo > 0.0)) {
            if (!quiet_ok) fprintf(stderr, "FAIL bracket (%s, inc)\n", label);
            return iv_pt(0.0);
        }
    } else {
        if (!(flo.lo > 0.0 && fhi.hi < 0.0)) {
            if (!quiet_ok) fprintf(stderr, "FAIL bracket (%s, dec)\n", label);
            return iv_pt(0.0);
        }
    }
    for (int it = 0; it < 54; ++it) {
        double mid = 0.5 * (lo + hi);
        if (mid <= lo || mid >= hi) break;
        iv fmid = fn(iv_pt(mid), b);
        if (increasing) {
            if (fmid.hi < 0.0) lo = mid;
            else if (fmid.lo > 0.0) hi = mid;
            else break;
        } else {
            if (fmid.lo > 0.0) lo = mid;
            else if (fmid.hi < 0.0) hi = mid;
            else break;
        }
    }
    flo = fn(iv_pt(lo), b);
    fhi = fn(iv_pt(hi), b);
    if (increasing) {
        if (!(flo.hi < 0.0 && fhi.lo > 0.0)) {
            if (!quiet_ok) fprintf(stderr, "FAIL final enclosure (%s, inc)\n", label);
            return iv_pt(0.0);
        }
    } else {
        if (!(flo.lo > 0.0 && fhi.hi < 0.0)) {
            if (!quiet_ok) fprintf(stderr, "FAIL final enclosure (%s, dec)\n", label);
            return iv_pt(0.0);
        }
    }
    *ok = 1;
    (void)bisect_root;
    return iv_mk(lo, hi);
}

typedef struct {
    double b;
    iv E1;
    iv E2;
    iv E3;
    iv E4;
    iv E2_plus_b2;
} node_cert;

static iv rationalize_thresh(double x) {
    if (x == 1.7) return iv_div(iv_pt(17.0), iv_pt(10.0));
    if (x == 2.47) return iv_div(iv_pt(247.0), iv_pt(100.0));
    if (x == 5.76) return iv_div(iv_pt(576.0), iv_pt(100.0));
    if (x == 0.23) return iv_div(iv_pt(23.0), iv_pt(100.0));
    if (x == 0.30) return iv_div(iv_pt(30.0), iv_pt(100.0));
    return iv_pt(x);
}

static int certify_node(double b_val, iv a_ceil_iv, int quiet_ok, node_cert *out) {
    iv b = iv_pt(b_val);
    node_cert nc;
    int ok = 0;
    nc.b = b_val;

    /* E1 = -k1^2 where k1*tanh(k1) = b */
    double k1_lo = 0.4;
    double k1_hi = b_val + 1.5;
    iv k1 = bisect_root_iv(res_k1, b, k1_lo, k1_hi, 1, "k1", quiet_ok, &ok);
    if (!ok) return 0;
    nc.E1 = iv_neg(iv_sq(k1));

    /* E2 */
    if (b_val < 1.0) {
        iv k2 = bisect_root_iv(res_k2_lt1, b, 0.01, 1.5, 0, "k2", quiet_ok, &ok);
        if (!ok) return 0;
        nc.E2 = iv_sq(k2);
        iv sin_k2 = iv_sin_q1(k2);
        iv ratio = iv_div(k2, sin_k2);
        nc.E2_plus_b2 = iv_sq(ratio);
        if (!(nc.E2_plus_b2.hi < a_ceil_iv.lo)) {
            if (!quiet_ok) {
                fprintf(stderr, "FAIL ceiling E2+b^2=%a >= %a at b=%.6f\n",
                        nc.E2_plus_b2.hi, a_ceil_iv.lo, b_val);
            }
            return 0;
        }
    } else if (b_val == 1.0) {
        nc.E2 = iv_pt(0.0);
        nc.E2_plus_b2 = iv_pt(1.0);
        if (!(1.0 < a_ceil_iv.lo)) {
            if (!quiet_ok) fprintf(stderr, "FAIL ceiling at b=1\n");
            return 0;
        }
    } else {
        double q_lo = (b_val > 1.2) ? (b_val - 0.5) : 0.01;
        double q_hi = b_val + 0.1;
        iv q = bisect_root_iv(res_q_gt1, b, q_lo, q_hi, 1, "q", quiet_ok, &ok);
        if (!ok) return 0;
        nc.E2 = iv_neg(iv_sq(q));
        iv sh = iv_sinh(q);
        iv ratio = iv_div(q, sh);
        nc.E2_plus_b2 = iv_sq(ratio);
        if (!(nc.E2_plus_b2.hi < 1.0 && 1.0 < a_ceil_iv.lo)) {
            if (!quiet_ok) fprintf(stderr, "FAIL ceiling (q/sinh q)^2 >= 1 at b=%.6f\n", b_val);
            return 0;
        }
    }

    /* E3 = t^2 where -t*tan(t) = b on (pi/2, pi) */
    iv t = bisect_root_iv(res_t, b, 1.571, 3.141, 0, "t", quiet_ok, &ok);
    if (!ok) return 0;
    nc.E3 = iv_sq(t);

    /* E4 = s^2 where s*cot(s) = b on (pi, 3*pi/2) */
    iv s = bisect_root_iv(res_s, b, 3.142, 4.712, 0, "s", quiet_ok, &ok);
    if (!ok) return 0;
    nc.E4 = iv_sq(s);

    iv pi2 = iv_sq(PI_IV);
    if (!(nc.E4.lo > pi2.hi)) {
        if (!quiet_ok) fprintf(stderr, "FAIL E4 <= pi^2 at b=%.6f\n", b_val);
        return 0;
    }
    *out = nc;
    return 1;
}

static int run_certifier(double a_max, double x2_req, double h_req, double b_start, int quiet_ok) {
    const int N_SUB = 240; /* [0.5, 8.0] with step 1/32 = 0.03125 */
    const double db = 0.03125;
    iv a_ceil_iv = rationalize_thresh(a_max);
    iv G_247_iv = rationalize_thresh(2.47);
    iv h_req_iv = rationalize_thresh(h_req);
    iv x2_req_iv = rationalize_thresh(x2_req);
    node_cert prev;
    if (!certify_node(b_start, a_ceil_iv, quiet_ok, &prev)) return 4;

    double max_ceil = prev.E2_plus_b2.hi;
    double max_G = 0.0;
    double min_H = 1e9;
    double min_X2 = 1e9;
    double min_schur = 1e9;

    for (int i = 0; i < N_SUB; ++i) {
        double b_right = b_start + (double)(i + 1) * db;
        node_cert cur;
        if (!certify_node(b_right, a_ceil_iv, quiet_ok, &cur)) return 4;

        /* Uniform monotonicity enclosure over [b_left, b_right]:
         * E1, E2, E3, E4 are all strictly decreasing in b. */
        iv G_box = iv_sub(prev.E2, cur.E1);
        iv H_box = iv_sub(cur.E3, prev.E2);
        iv E4_minus_E1 = iv_sub(cur.E4, prev.E1);
        iv X2_lb_iv = iv_sub(iv_div(iv_pt(1.0), iv_pt(3.0)), iv_div(iv_pt(1.0), E4_minus_E1));

        if (!(G_box.hi < G_247_iv.lo)) {
            if (!quiet_ok) fprintf(stderr, "FAIL G_box.hi=%a >= 247/100 on [%.5f, %.5f]\n", G_box.hi, prev.b, cur.b);
            return 5;
        }
        if (!(H_box.lo > h_req_iv.hi)) {
            if (!quiet_ok) fprintf(stderr, "FAIL H_box.lo=%a <= %.4f on [%.5f, %.5f]\n", H_box.lo, h_req, prev.b, cur.b);
            return 5;
        }
        if (!(X2_lb_iv.lo > x2_req_iv.hi)) {
            if (!quiet_ok) fprintf(stderr, "FAIL X2_lb=%a <= %.4f on [%.5f, %.5f]\n", X2_lb_iv.lo, x2_req, prev.b, cur.b);
            return 5;
        }

        /* Schur margin: 2 * X2_lb * (H_lo - a_max) - 2 * (G_hi + a_max) / H_lo > 0 */
        iv H_lo_iv = iv_pt(H_box.lo);
        iv G_hi_iv = iv_pt(G_box.hi);
        iv X2_pt = iv_pt(X2_lb_iv.lo);
        iv lhs = iv_mul(iv_pt(2.0), iv_mul(X2_pt, iv_sub(H_lo_iv, a_ceil_iv)));
        iv rhs = iv_div(iv_mul(iv_pt(2.0), iv_add(G_hi_iv, a_ceil_iv)), H_lo_iv);
        iv margin = iv_sub(lhs, rhs);
        if (!(margin.lo > 0.0)) {
            if (!quiet_ok) fprintf(stderr, "FAIL Schur margin.lo=%.12f <= 0 on [%.5f, %.5f]\n", margin.lo, prev.b, cur.b);
            return 5;
        }

        if (cur.E2_plus_b2.hi > max_ceil) max_ceil = cur.E2_plus_b2.hi;
        if (G_box.hi > max_G) max_G = G_box.hi;
        if (H_box.lo < min_H) min_H = H_box.lo;
        if (X2_lb_iv.lo < min_X2) min_X2 = X2_lb_iv.lo;
        if (margin.lo < min_schur) min_schur = margin.lo;

        prev = cur;
    }

    /* Analytic asymptotic tail b in [8.0, +inf):
     * Proof of enclosure: set r(b) := b - 0.01. Since x -> 2x/(exp(2x)-1) decreases on (0, inf)
     * and 2*r(8)/(exp(2*r(8)) - 1) < 0.01 (checked below), we have r coth r = r + 2r/(exp(2r)-1) < b
     * for all b >= 8, forcing q(b) > r(b) = b - 0.01. Using k1 - b = 2b/(exp(2k1) - 1) and
     * b - q = 2b/(exp(2q) + 1), both bounded by the decreasing upper bound 2b/(exp(2r) - 1) < 0.01,
     * we obtain k1 + q < 2b + 0.01 and k1 - q < 5 b exp(-2r) (since exp(2r) > 5), so
     * G(b) = (k1 - q)(k1 + q) < 5 b (2b + 0.01) exp(-2r), whose upper bound decreases in b for b >= 8
     * because its logarithmic derivative 1/b + 2/(2b + 0.01) - 2 < 0. Meanwhile t > pi/2 gives
     * H(b) > (pi/2)^2 + r(8)^2, and E4 - E1 > pi^2 + r(8)^2 gives X^2 > 1/3 - 1/(pi^2 + r(8)^2).
     */
    iv b0 = iv_pt(8.0);
    iv q_tail_check = iv_sub(b0, iv_div(iv_pt(1.0), iv_pt(100.0)));
    iv exp_2q = iv_exp(iv_mul(iv_pt(2.0), q_tail_check));
    iv coth_err = iv_div(iv_mul(iv_pt(2.0), q_tail_check), iv_sub(exp_2q, iv_pt(1.0)));
    iv b_err = iv_div(iv_mul(iv_pt(2.0), b0), iv_sub(exp_2q, iv_pt(1.0)));
    iv err_limit = iv_div(iv_pt(1.0), iv_pt(100.0));
    if (!(coth_err.hi < err_limit.lo && b_err.hi < err_limit.lo && exp_2q.lo > 5.0)) {
        if (!quiet_ok) fprintf(stderr, "FAIL tail coth/exp bound at b=8.0\n");
        return 6;
    }
    iv num_tail = iv_mul(iv_pt(5.0), iv_mul(b0, iv_add(iv_mul(iv_pt(2.0), b0), err_limit)));
    iv G_tail_ub = iv_div(num_tail, exp_2q);
    iv pi_half = iv_mul(PI_IV, iv_pt(0.5));
    iv H_tail_lb = iv_add(iv_sq(pi_half), iv_sq(q_tail_check));
    iv X2_tail_lb = iv_sub(iv_div(iv_pt(1.0), iv_pt(3.0)),
                           iv_div(iv_pt(1.0), iv_add(iv_sq(PI_IV), iv_sq(q_tail_check))));
    iv tail_lhs = iv_mul(iv_pt(2.0), iv_mul(iv_pt(X2_tail_lb.lo), iv_sub(iv_pt(H_tail_lb.lo), a_ceil_iv)));
    iv tail_rhs = iv_div(iv_mul(iv_pt(2.0), iv_add(iv_pt(G_tail_ub.hi), a_ceil_iv)), iv_pt(H_tail_lb.lo));
    iv tail_margin = iv_sub(tail_lhs, tail_rhs);
    if (!(G_tail_ub.hi < G_247_iv.lo && H_tail_lb.lo > h_req_iv.hi && X2_tail_lb.lo > x2_req_iv.hi && tail_margin.lo > 0.0)) {
        if (!quiet_ok) fprintf(stderr, "FAIL tail [8.0, +inf) inequalities\n");
        return 6;
    }

    if (!quiet_ok) {
        double ceil_out = max_ceil + 1e-6;
        double G_out = max_G + 1e-6;
        double H_out = min_H - 1e-6;
        double X2_out = min_X2 - 1e-6;
        double schur_out = min_schur - 1e-6;
        double tail_G_out = G_tail_ub.hi + 1e-9;
        double tail_H_out = H_tail_lb.lo - 1e-5;
        double tail_S_out = tail_margin.lo - 1e-5;
        printf("=== Zero-libm Strict C99 Degree-21+ Taylor Interval Certifier ===\n");
        printf("  [PASS] pi hex enclosure (exact): [%a, %a] (approx [3.141592, 3.141593])\n",
               PI_IV.lo, PI_IV.hi);
        printf("  [PASS] Covered 240 intervals on [0.5, 8.0] (db=0.03125) + tail [8.0, +inf)\n");
        printf("  [PASS] max(E2 + b^2)     <= %a (outward approx <= %.6f) < 1.70\n", max_ceil, ceil_out);
        printf("  [PASS] max(G_box)        <= %a (outward approx <= %.6f) < 2.47\n", max_G, G_out);
        printf("  [PASS] min(H_box)        >= %a (outward approx >= %.6f) > 5.76\n", min_H, H_out);
        printf("  [PASS] min(X2_lb)        >= %a (outward approx >= %.6f) > 0.23\n", min_X2, X2_out);
        printf("  [PASS] min(scaled Schur) >= %a (outward approx >= %.6f) > 0\n", min_schur, schur_out);
        printf("  [PASS] Tail [8.0,+inf): G <= %a (outward <= %.6e), H >= %a (outward >= %.5f), scaled Schur >= %a (outward >= %.5f) > 0\n",
               G_tail_ub.hi, tail_G_out, H_tail_lb.lo, tail_H_out, tail_margin.lo, tail_S_out);
        printf("ALL C99 INTERVAL CERTIFICATES PASSED (ALL b >= 0.5)\n");
    }
    return 0;
}

static int run_sabotage(void) {
    printf("=== C99 Paired Sabotage Controls (MT-424) ===\n");
    /* Positive control: unsabotaged baseline passes */
    if (run_certifier(1.7, 0.23, 5.76, 0.5, 1) != 0) {
        fprintf(stderr, "FAIL: positive control rejected unexpectedly\n");
        return 1;
    }
    printf("  [PASS] Positive control (unsabotaged b >= 0.5, a <= 1.7): accepted\n");

    /* Sabotage mutant M1: violate Schur positivity by testing a_max = 5.0 (exceeding margin ~ 4.2) */
    if (run_certifier(5.0, 0.23, 5.76, 0.5, 1) == 0) {
        fprintf(stderr, "FAIL: sabotage mutant M1 (a_max=5.0) was not rejected!\n");
        return 1;
    }
    printf("  [PASS] Sabotage mutant M1 (overclaimed slope ceiling a_max = 5.0): rejected as expected\n");

    /* Sabotage mutant M2: violate global box X^2 lower bound by claiming X^2 > 0.30 (min_box ~ 0.2869) */
    if (run_certifier(1.7, 0.30, 5.76, 0.5, 1) == 0) {
        fprintf(stderr, "FAIL: sabotage mutant M2 (X^2 > 0.30) was not rejected!\n");
        return 1;
    }
    printf("  [PASS] Sabotage mutant M2 (overclaimed sum-rule bound X^2 > 0.30): rejected as expected\n");

    /* Sabotage mutant M3: step outside alpha <= -1/2 regime into b = 0.25 (E2+b^2 > 1.7) */
    if (run_certifier(1.7, 0.23, 5.76, 0.25, 1) == 0) {
        fprintf(stderr, "FAIL: sabotage mutant M3 (b=0.25 < 0.5) was not rejected!\n");
        return 1;
    }
    printf("  [PASS] Sabotage mutant M3 (outside regime b = 0.25 < 0.5): rejected as expected\n");

    /* Sabotage mutant M4: violate H > 8.0 (actual H(0.5) ~ 7.49) */
    if (run_certifier(1.7, 0.23, 8.0, 0.5, 1) == 0) {
        fprintf(stderr, "FAIL: sabotage mutant M4 (overclaimed H > 8.0) was not rejected!\n");
        return 1;
    }
    printf("  [PASS] Sabotage mutant M4 (overclaimed H > 8.0): rejected as expected\n");

    printf("ALL 4 C99 SABOTAGE CONTROLS PASSED\n");
    return 0;
}

int main(int argc, char **argv) {
    init_pi();
    if (argc >= 2 && strcmp(argv[1], "--sabotage") == 0) {
        return run_sabotage();
    }
    return run_certifier(1.7, 0.23, 5.76, 0.5, 0);
}
