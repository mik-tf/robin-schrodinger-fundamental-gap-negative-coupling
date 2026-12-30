/-!
Compact statement-audit boundary (`MT-434`) for the 1D Robin Schrodinger
fundamental gap proof across negative couplings alpha <= -1/2 (b = -alpha >= 1/2).
-/
namespace RobinGapNeg

def sinTaylor19 (x : Rat) : Rat :=
  let x2 := x * x
  x * (1 - x2 * (1 / 6 - x2 * (1 / 120 - x2 * (1 / 5040
    - x2 * (1 / 362880 - x2 * (1 / 39916800 - x2 * (1 / 6227020800
    - x2 * (1 / 1307674368000 - x2 * (1 / 355687428096000
    - x2 / 121645100408832000)))))))))

def sinhTaylor19 (x : Rat) : Rat :=
  let x2 := x * x
  x * (1 + x2 * (1 / 6 + x2 * (1 / 120 + x2 * (1 / 5040
    + x2 * (1 / 362880 + x2 * (1 / 39916800 + x2 * (1 / 6227020800
    + x2 * (1 / 1307674368000 + x2 * (1 / 355687428096000
    + x2 / 121645100408832000)))))))))

def IsConvexRat (V : Rat → Rat) : Prop :=
  ∀ x y z : Rat, x < y → y < z →
    (V y - V x) * (z - y) ≤ (V z - V y) * (y - x)

def weightedSum (f : Rat → Rat) (pts : List (Rat × Rat)) : Rat :=
  pts.foldr (fun p acc => p.2 * f p.1 + acc) 0

theorem robin_virial_identity
    (lam1 lam2 b a L1 R1 L2 R2 E1 E2 : Rat)
    (hv1 : (lam1 + b * b - a) * R1 - (lam1 + b * b + a) * L1 = -a)
    (hv2 : (lam2 + b * b - a) * R2 - (lam2 + b * b + a) * L2 = -a)
    (hD1 : 0 < R2 - R1)
    (hDm1 : 0 < L2 - L1)
    (hg_pos : 0 < lam2 - lam1)
    (hLR : R1 < L1)
    (hcoeff : 0 < lam2 + b * b + a)
    (hlam1 : lam1 ≤ E1)
    (hgap : lam2 - lam1 ≤ E2 - E1) :
    (lam2 + b * b - a) * (R2 - R1) =
      (lam2 + b * b + a) * (L2 - L1) + (lam2 - lam1) * (L1 - R1) ∧
    a < E2 + b * b := by
  sorry

theorem robin_free_ceiling_bound
    (b E1 E2 E3 E4 k s c t pi_lb pi_ub : Rat)
    (_hb : (1 / 2 : Rat) ≤ b)
    (hpi_lo : (31415 / 10000 : Rat) ≤ pi_lb)
    (hpi_ord : pi_lb ≤ pi_ub)
    (hpi_hi : pi_ub ≤ (31416 / 10000 : Rat))
    (hG_le : E2 - E1 ≤ pi_ub * pi_ub / 4)
    (hE4_gt : pi_lb * pi_lb < E4)
    (hE2_branch :
      (b < 1 ∧ 0 < k ∧ k ≤ (118 / 100 : Rat) ∧
        0 < s ∧ c * c + s * s ≤ 1 + (1 / 10000000000 : Rat) ∧
        E2 ≤ k * k ∧ b * s = k * c ∧ k / s ≤ (118 / 100 : Rat) / sinTaylor19 (118 / 100)) ∨
      (b = 1 ∧ E2 = 0) ∨
      (1 < b ∧ 0 < k ∧ sinhTaylor19 k ≤ s ∧ E2 = -(k * k) ∧ b * s ≤ k * c ∧
        c * c - s * s ≤ 1))
    (hH_branch :
      (b ≤ 1 ∧ (275 / 100 : Rat) < t ∧ E3 = t * t ∧ E2 ≤ (118 / 100 : Rat) * (118 / 100)) ∨
      (1 ≤ b ∧ b ≤ 2 ∧ (24 / 10 : Rat) < t ∧ E3 = t * t ∧ E2 ≤ 0) ∨
      (2 ≤ b ∧ pi_lb / 2 < t ∧ E3 = t * t ∧ E2 ≤ -((19 / 10 : Rat) * (19 / 10)))) :
    E2 + b * b < (17 / 10 : Rat) ∧
    E2 - E1 < (247 / 100 : Rat) ∧
    (576 / 100 : Rat) < E3 - E2 ∧
    (31415 / 10000 : Rat) * (31415 / 10000 : Rat) < E4 := by
  sorry

theorem robin_sum_rule_compression
    (E1 E2 E3 E4 X2 m2_1 Qx1_sq Qx2_sq QxP_sq : Rat)
    (hG_pos : 0 < E2 - E1)
    (hH_pos : 0 < E3 - E2)
    (hE4_gt : (31415 / 10000 : Rat) * (31415 / 10000 : Rat) < E4)
    (hE1_neg : E1 < 0)
    (hE4_ge_H : E3 - E2 ≤ E4 - E1)
    (hm2 : (1 / 3 : Rat) ≤ m2_1)
    (hsum1_parseval : m2_1 = X2 + Qx1_sq)
    (hsum1_rule : (E2 - E1) * X2 + (E4 - E1) * Qx1_sq ≤ 1)
    (hsum2_rule : (E3 - E2) * Qx2_sq ≤ 1 + (E2 - E1) * X2)
    (hX2_nonneg : 0 ≤ X2)
    (hQx1_nonneg : 0 ≤ Qx1_sq)
    (_hQx2_nonneg : 0 ≤ Qx2_sq)
    (hQxP : QxP_sq ≤ if Qx1_sq ≤ Qx2_sq then Qx2_sq else Qx1_sq) :
    (23 / 100 : Rat) < X2 ∧
    (E2 - E1) * X2 ≤ 1 ∧
    QxP_sq ≤ 2 / (E3 - E2) := by
  sorry

theorem robin_schur_positivity
    (a G H X2 d : Rat)
    (ha_pos : 0 < a)
    (ha_le : a ≤ (17 / 10 : Rat))
    (hG_pos : 0 < G)
    (hG_lt : G < (247 / 100 : Rat))
    (hH_gt : (576 / 100 : Rat) < H)
    (hX2_gt : (23 / 100 : Rat) < X2)
    (hd_pos : 0 < d)
    (hd_le : d ≤ a)
    (hd_eq : d * (G + d) = a * a * X2) :
    0 < H - a + d ∧
    2 * a * a / H < 2 * d * (H - a + d) := by
  sorry

theorem robin_schur_gap_from_minmax
    (E1 E2 d lam1 lam2 : Rat)
    (hlam1 : lam1 ≤ E1 - d)
    (hlam2 : E2 - d < lam2) :
    E2 - E1 < lam2 - lam1 := by
  sorry

theorem robin_convex_chord_reduction
    (V D : Rat → Rat) (c1 c2 : Rat) (pts : List (Rat × Rat))
    (hc : c1 < c2)
    (hV : IsConvexRat V)
    (hD_outer : ∀ x, x < c1 ∨ c2 < x → 0 ≤ D x)
    (hD_inner : ∀ x, c1 < x → x < c2 → D x ≤ 0)
    (hD_c1 : D c1 = 0)
    (hD_c2 : D c2 = 0)
    (hw : ∀ p ∈ pts, 0 ≤ p.2)
    (h_int0 : weightedSum D pts = 0)
    (h_int1 : weightedSum (fun x => x * D x) pts = 0)
    (x0 w0 : Rat) (hmem : (x0, w0) ∈ pts) (hw0 : 0 < w0)
    (hV_strict : V x0 ≠ V c1 + ((V c2 - V c1) / (c2 - c1)) * (x0 - c1))
    (hD_strict : D x0 ≠ 0) :
    0 < weightedSum (fun x => V x * D x) pts := by
  sorry

end RobinGapNeg
