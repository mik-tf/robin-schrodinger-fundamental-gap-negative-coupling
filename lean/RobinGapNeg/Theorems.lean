import RobinGapNeg.Basic

/-!
Five core algebraic and analytic reduction theorems for the 1D Robin
Schrodinger fundamental gap across negative couplings alpha <= -1/2
(b = -alpha >= 1/2).
-/
namespace RobinGapNeg

private theorem lt_of_lt_of_le_rat {a b c : Rat} (hab : a < b) (hbc : b ≤ c) : a < c := by
  grind

private theorem le_of_lt_rat {a b : Rat} (hab : a < b) : a ≤ b := by
  grind

/-- For any x > 0, the degree-19 Taylor lower bound satisfies x <= sinhTaylor19 x. -/
theorem le_sinhTaylor19 {x : Rat} (hx : 0 < x) : x ≤ sinhTaylor19 x := by
  unfold sinhTaylor19
  have hx2 : 0 ≤ x * x := Rat.mul_nonneg (le_of_lt_rat hx) (le_of_lt_rat hx)
  have h1 : (0 : Rat) ≤ 1 / 355687428096000 + x * x / 121645100408832000 := by
    have := div_nonneg_rat hx2 (by grind : (0 : Rat) < 121645100408832000)
    grind
  have h2 : (0 : Rat) ≤ 1 / 1307674368000 + x * x * (1 / 355687428096000 + x * x / 121645100408832000) := by
    have := Rat.mul_nonneg hx2 h1; grind
  have h3 : (0 : Rat) ≤ 1 / 6227020800 + x * x * (1 / 1307674368000 + x * x * (1 / 355687428096000 + x * x / 121645100408832000)) := by
    have := Rat.mul_nonneg hx2 h2; grind
  have h4 : (0 : Rat) ≤ 1 / 39916800 + x * x * (1 / 6227020800 + x * x * (1 / 1307674368000 + x * x * (1 / 355687428096000 + x * x / 121645100408832000))) := by
    have := Rat.mul_nonneg hx2 h3; grind
  have h5 : (0 : Rat) ≤ 1 / 362880 + x * x * (1 / 39916800 + x * x * (1 / 6227020800 + x * x * (1 / 1307674368000 + x * x * (1 / 355687428096000 + x * x / 121645100408832000)))) := by
    have := Rat.mul_nonneg hx2 h4; grind
  have h6 : (0 : Rat) ≤ 1 / 5040 + x * x * (1 / 362880 + x * x * (1 / 39916800 + x * x * (1 / 6227020800 + x * x * (1 / 1307674368000 + x * x * (1 / 355687428096000 + x * x / 121645100408832000))))) := by
    have := Rat.mul_nonneg hx2 h5; grind
  have h7 : (0 : Rat) ≤ 1 / 120 + x * x * (1 / 5040 + x * x * (1 / 362880 + x * x * (1 / 39916800 + x * x * (1 / 6227020800 + x * x * (1 / 1307674368000 + x * x * (1 / 355687428096000 + x * x / 121645100408832000)))))) := by
    have := Rat.mul_nonneg hx2 h6; grind
  have h8 : (0 : Rat) ≤ 1 / 6 + x * x * (1 / 120 + x * x * (1 / 5040 + x * x * (1 / 362880 + x * x * (1 / 39916800 + x * x * (1 / 6227020800 + x * x * (1 / 1307674368000 + x * x * (1 / 355687428096000 + x * x / 121645100408832000))))))) := by
    have := Rat.mul_nonneg hx2 h7; grind
  have h9 : (0 : Rat) ≤ x * x * (1 / 6 + x * x * (1 / 120 + x * x * (1 / 5040 + x * x * (1 / 362880 + x * x * (1 / 39916800 + x * x * (1 / 6227020800 + x * x * (1 / 1307674368000 + x * x * (1 / 355687428096000 + x * x / 121645100408832000)))))))) :=
    Rat.mul_nonneg hx2 h8
  have h10 : 0 ≤ x * (x * x * (1 / 6 + x * x * (1 / 120 + x * x * (1 / 5040 + x * x * (1 / 362880 + x * x * (1 / 39916800 + x * x * (1 / 6227020800 + x * x * (1 / 1307674368000 + x * x * (1 / 355687428096000 + x * x / 121645100408832000))))))))) :=
    Rat.mul_nonneg (le_of_lt_rat hx) h9
  grind

private theorem sinTaylor19_118_gt : (924605 / 1000000 : Rat) < sinTaylor19 (118 / 100) := by
  unfold sinTaylor19
  grind

private theorem sinTaylor19_118_pos : (0 : Rat) < sinTaylor19 (118 / 100) := by
  have := sinTaylor19_118_gt
  grind

private theorem branch1_ceiling_eval :
    let q := (118 / 100 : Rat) / sinTaylor19 (118 / 100)
    q * q * (1 + (1 / 10000000000 : Rat)) < (17 / 10 : Rat) := by
  have hsin := sinTaylor19_118_gt
  have hs0_pos : 0 < sinTaylor19 (118 / 100) := by grind
  have hs0_sq : (924605 / 1000000 : Rat) * (924605 / 1000000) <
      sinTaylor19 (118 / 100) * sinTaylor19 (118 / 100) := by
    have h1 : (924605 / 1000000 : Rat) * (924605 / 1000000) <
        (924605 / 1000000) * sinTaylor19 (118 / 100) := by
      have := Rat.mul_pos (by grind : (0 : Rat) < 924605 / 1000000)
        (by grind : 0 < sinTaylor19 (118 / 100) - 924605 / 1000000)
      grind
    have h2 : (924605 / 1000000 : Rat) * sinTaylor19 (118 / 100) <
        sinTaylor19 (118 / 100) * sinTaylor19 (118 / 100) := by
      have := Rat.mul_pos (by grind : 0 < sinTaylor19 (118 / 100) - 924605 / 1000000) hs0_pos
      grind
    grind
  have hnum : (118 / 100 : Rat) * (118 / 100) * (1 + 1 / 10000000000) <
      (17 / 10 : Rat) * ((924605 / 1000000) * (924605 / 1000000)) := by
    grind
  have h17 : (17 / 10 : Rat) * ((924605 / 1000000) * (924605 / 1000000)) <
      (17 / 10 : Rat) * (sinTaylor19 (118 / 100) * sinTaylor19 (118 / 100)) := by
    have := Rat.mul_pos (by grind : (0 : Rat) < 17 / 10)
      (by grind : 0 < sinTaylor19 (118 / 100) * sinTaylor19 (118 / 100) -
        (924605 / 1000000) * (924605 / 1000000))
    grind
  have hid : ((118 / 100 : Rat) / sinTaylor19 (118 / 100)) * sinTaylor19 (118 / 100) =
      (118 / 100 : Rat) := Rat.div_mul_cancel (by grind)
  have hmul : ((118 / 100 : Rat) / sinTaylor19 (118 / 100)) *
        ((118 / 100 : Rat) / sinTaylor19 (118 / 100)) * (1 + 1 / 10000000000) *
        (sinTaylor19 (118 / 100) * sinTaylor19 (118 / 100)) =
      (118 / 100 : Rat) * (118 / 100) * (1 + 1 / 10000000000) := by
    have ha : ((118 / 100 : Rat) / sinTaylor19 (118 / 100)) *
        ((118 / 100 : Rat) / sinTaylor19 (118 / 100)) *
        (sinTaylor19 (118 / 100) * sinTaylor19 (118 / 100)) =
        (((118 / 100 : Rat) / sinTaylor19 (118 / 100)) * sinTaylor19 (118 / 100)) *
        (((118 / 100 : Rat) / sinTaylor19 (118 / 100)) * sinTaylor19 (118 / 100)) := by grind
    rw [hid] at ha
    grind
  have hs0_sq_pos : 0 < sinTaylor19 (118 / 100) * sinTaylor19 (118 / 100) :=
    Rat.mul_pos hs0_pos hs0_pos
  change ((118 / 100 : Rat) / sinTaylor19 (118 / 100)) *
      ((118 / 100 : Rat) / sinTaylor19 (118 / 100)) * (1 + 1 / 10000000000) < (17 / 10 : Rat)
  by_cases hlt : ((118 / 100 : Rat) / sinTaylor19 (118 / 100)) *
      ((118 / 100 : Rat) / sinTaylor19 (118 / 100)) * (1 + 1 / 10000000000) < (17 / 10 : Rat)
  · exact hlt
  · have := Rat.mul_nonneg
      (by grind : 0 ≤ ((118 / 100 : Rat) / sinTaylor19 (118 / 100)) *
        ((118 / 100 : Rat) / sinTaylor19 (118 / 100)) * (1 + 1 / 10000000000) - (17 / 10 : Rat))
      (le_of_lt_rat hs0_sq_pos)
    grind

/-- Theorem 1 (Virial identity & slope ceiling):
Integrating (u_j'^2 + (lam_j - a x) u_j^2)' = -a u_j^2 yields the endpoint
virial identity for j = 1, 2 and forces a < E2 + b^2 at any bad minimum. -/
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
  have hid : (lam2 + b * b - a) * (R2 - R1) =
      (lam2 + b * b + a) * (L2 - L1) + (lam2 - lam1) * (L1 - R1) := by
    grind
  refine ⟨hid, ?_⟩
  have ht1 : 0 < (lam2 + b * b + a) * (L2 - L1) := Rat.mul_pos hcoeff hDm1
  have ht2 : 0 < (lam2 - lam1) * (L1 - R1) := Rat.mul_pos hg_pos (by grind)
  have hrhs : 0 < (lam2 + b * b - a) * (R2 - R1) := by grind
  have hpos : 0 < lam2 + b * b - a := by
    by_cases hgt : 0 < lam2 + b * b - a
    · exact hgt
    · have := Rat.mul_nonneg (by grind : 0 ≤ -(lam2 + b * b - a)) (by grind : 0 ≤ R2 - R1)
      grind
  grind

/-- Theorem 2 (Uniform free estimates across all b >= 1/2):
Certifies E2 + b^2 < 1.7, G < 2.47, H > 5.76, and E4 > pi_lb^2 across the
three branches b in [1/2, 1), b = 1, and b > 1 (and H subregimes [1/2,1],
[1,2], [2,inf)) using degree-19 Taylor lower bounds and rational enclosures. -/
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
  have hpi_lb_pos : (0 : Rat) ≤ pi_lb := by grind
  have hpi_ub_pos : (0 : Rat) ≤ pi_ub := by grind
  have hpi_ub_sq : pi_ub * pi_ub ≤ (31416 / 10000 : Rat) * (31416 / 10000 : Rat) := by
    have h1 : pi_ub * pi_ub ≤ pi_ub * (31416 / 10000 : Rat) := by
      have := Rat.mul_nonneg hpi_ub_pos (by grind : 0 ≤ (31416 / 10000 : Rat) - pi_ub)
      grind
    have h2 : pi_ub * (31416 / 10000 : Rat) ≤ (31416 / 10000 : Rat) * (31416 / 10000 : Rat) := by
      have := Rat.mul_nonneg (by grind : (0 : Rat) ≤ 31416 / 10000) (by grind : 0 ≤ (31416 / 10000 : Rat) - pi_ub)
      grind
    grind
  have hG_lt : E2 - E1 < (247 / 100 : Rat) := by
    have hnum : (31416 / 10000 : Rat) * (31416 / 10000 : Rat) / 4 < (247 / 100 : Rat) := by grind
    grind
  have hpi_lb_sq : (31415 / 10000 : Rat) * (31415 / 10000 : Rat) ≤ pi_lb * pi_lb := by
    have h1 : (31415 / 10000 : Rat) * (31415 / 10000 : Rat) ≤ (31415 / 10000 : Rat) * pi_lb := by
      have := Rat.mul_nonneg (by grind : (0 : Rat) ≤ 31415 / 10000) (by grind : 0 ≤ pi_lb - (31415 / 10000 : Rat))
      grind
    have h2 : (31415 / 10000 : Rat) * pi_lb ≤ pi_lb * pi_lb := by
      have := Rat.mul_nonneg hpi_lb_pos (by grind : 0 ≤ pi_lb - (31415 / 10000 : Rat))
      grind
    grind
  have hE4_out : (31415 / 10000 : Rat) * (31415 / 10000 : Rat) < E4 := by grind
  have hCeil : E2 + b * b < (17 / 10 : Rat) := by
    rcases hE2_branch with ⟨_, hk_pos, _, hs_pos, hcs, hE2_le, hbs, hks⟩ | ⟨hb1, hE2_0⟩ | ⟨_, hk_pos, hs_lb, hE2_eq, hbs, hcs⟩
    · let q0 := (118 / 100 : Rat) / sinTaylor19 (118 / 100)
      have hq_nonneg : 0 ≤ k / s := div_nonneg_rat (le_of_lt_rat hk_pos) hs_pos
      have hq0_pos : 0 < q0 := div_pos_rat (by grind) sinTaylor19_118_pos
      have hks_sq : (k / s) * (k / s) ≤ q0 * q0 := by
        have h1 : (k / s) * (k / s) ≤ (k / s) * q0 := by
          have := Rat.mul_nonneg hq_nonneg (by grind : 0 ≤ q0 - k / s); grind
        have h2 : (k / s) * q0 ≤ q0 * q0 := by
          have := Rat.mul_nonneg (le_of_lt_rat hq0_pos) (by grind : 0 ≤ q0 - k / s); grind
        grind
      have hs_sq_pos : 0 < s * s := Rat.mul_pos hs_pos hs_pos
      have hbs_sq : (b * s) * (b * s) = (k * c) * (k * c) := by grind
      have hratio : (E2 + b * b) * (s * s) ≤ (k * k) * (c * c + s * s) := by
        have : E2 * (s * s) ≤ (k * k) * (s * s) := by
          have := Rat.mul_nonneg (le_of_lt_rat hs_sq_pos) (by grind : 0 ≤ k * k - E2); grind
        grind
      have hk_sq_nonneg : 0 ≤ k * k := Rat.mul_nonneg (le_of_lt_rat hk_pos) (le_of_lt_rat hk_pos)
      have hcs_nonneg : 0 ≤ c * c + s * s := by
        have hc2 : 0 ≤ c * c := by
          by_cases hc : 0 ≤ c
          · exact Rat.mul_nonneg hc hc
          · have := Rat.mul_nonneg (by grind : 0 ≤ -c) (by grind : 0 ≤ -c); grind
        have hs2 : 0 ≤ s * s := le_of_lt_rat hs_sq_pos
        grind
      have hsum_step : (k * k) * (c * c + s * s) ≤ (k * k) * (1 + (1 / 10000000000 : Rat)) := by
        have := Rat.mul_nonneg hk_sq_nonneg (by grind : 0 ≤ (1 + (1 / 10000000000 : Rat)) - (c * c + s * s))
        grind
      have h_div : (k / s) * (k / s) * (s * s) = k * k := by
        have hks_id : (k / s) * s = k := Rat.div_mul_cancel (by grind)
        have ha : (k / s) * (k / s) * (s * s) = ((k / s) * s) * ((k / s) * s) := by grind
        rw [hks_id] at ha
        exact ha
      have hq_sq_nonneg : 0 ≤ (k / s) * (k / s) := Rat.mul_nonneg hq_nonneg hq_nonneg
      have h_upper : (k / s) * (k / s) * (1 + (1 / 10000000000 : Rat)) ≤ q0 * q0 * (1 + (1 / 10000000000 : Rat)) := by
        have := Rat.mul_nonneg (by grind : (0 : Rat) ≤ 1 + 1 / 10000000000) (by grind : 0 ≤ q0 * q0 - (k / s) * (k / s))
        grind
      have h_ev : q0 * q0 * (1 + (1 / 10000000000 : Rat)) < (17 / 10 : Rat) := branch1_ceiling_eval
      have h_mul_s2 : (E2 + b * b) * (s * s) < (17 / 10 : Rat) * (s * s) := by
        have h_assoc : (k / s) * (k / s) * (1 + (1 / 10000000000 : Rat)) * (s * s) =
            (k * k) * (1 + (1 / 10000000000 : Rat)) := by
          have ha : (k / s) * (k / s) * (1 + (1 / 10000000000 : Rat)) * (s * s) =
              ((k / s) * (k / s) * (s * s)) * (1 + (1 / 10000000000 : Rat)) := by grind
          rw [h_div] at ha
          exact ha
        have h_step1 : (E2 + b * b) * (s * s) ≤ (k / s) * (k / s) * (1 + (1 / 10000000000 : Rat)) * (s * s) := by
          rw [h_assoc]; grind
        have h_step2 : (k / s) * (k / s) * (1 + (1 / 10000000000 : Rat)) * (s * s) ≤
            (q0 * q0 * (1 + (1 / 10000000000 : Rat))) * (s * s) := by
          have := Rat.mul_nonneg (le_of_lt_rat hs_sq_pos)
            (by grind : 0 ≤ q0 * q0 * (1 + (1 / 10000000000 : Rat)) - (k / s) * (k / s) * (1 + (1 / 10000000000 : Rat)))
          grind
        have h_strict : (q0 * q0 * (1 + (1 / 10000000000 : Rat))) * (s * s) < (17 / 10 : Rat) * (s * s) := by
          have := Rat.mul_pos (by grind : 0 < (17 / 10 : Rat) - q0 * q0 * (1 + (1 / 10000000000 : Rat))) hs_sq_pos
          grind
        grind
      by_cases hlt : E2 + b * b < (17 / 10 : Rat)
      · exact hlt
      · have := Rat.mul_nonneg (by grind : 0 ≤ E2 + b * b - (17 / 10 : Rat)) (le_of_lt_rat hs_sq_pos)
        grind
    · rw [hb1, hE2_0]; grind
    · have hk_le_s : k ≤ s := by
        have := le_sinhTaylor19 hk_pos
        grind
      have hs_pos : 0 < s := by grind
      have hk_sq_le_s_sq : k * k ≤ s * s := by
        have h1 : k * k ≤ k * s := by
          have := Rat.mul_nonneg (le_of_lt_rat hk_pos) (by grind : 0 ≤ s - k); grind
        have h2 : k * s ≤ s * s := by
          have := Rat.mul_nonneg (le_of_lt_rat hs_pos) (by grind : 0 ≤ s - k); grind
        grind
      have hbs_sq : (b * s) * (b * s) ≤ (k * c) * (k * c) := by
        have h0 : 0 ≤ b * s := Rat.mul_nonneg (by grind) (le_of_lt_rat hs_pos)
        have hkc_nonneg : 0 ≤ k * c := by grind
        have h1 : (b * s) * (b * s) ≤ (b * s) * (k * c) := by
          have := Rat.mul_nonneg h0 (by grind : 0 ≤ k * c - b * s); grind
        have h2 : (b * s) * (k * c) ≤ (k * c) * (k * c) := by
          have := Rat.mul_nonneg hkc_nonneg (by grind : 0 ≤ k * c - b * s); grind
        grind
      have hk2_nonneg : 0 ≤ k * k := Rat.mul_nonneg (le_of_lt_rat hk_pos) (le_of_lt_rat hk_pos)
      have h_mul : (E2 + b * b) * (s * s) ≤ (k * k) * (c * c - s * s) := by
        have ha1 : (b * b) * (s * s) = (b * s) * (b * s) := by grind
        have ha2 : (k * c) * (k * c) = (k * k) * (c * c) := by grind
        have hstep : (b * b) * (s * s) ≤ (k * k) * (c * c) := by grind
        rw [hE2_eq]
        grind
      have h_rhs : (k * k) * (c * c - s * s) ≤ k * k := by
        have := Rat.mul_nonneg hk2_nonneg (by grind : 0 ≤ 1 - (c * c - s * s))
        grind
      have hs2_pos : 0 < s * s := Rat.mul_pos hs_pos hs_pos
      have h_le_1 : E2 + b * b ≤ 1 := by
        by_cases hle : E2 + b * b ≤ 1
        · exact hle
        · have := Rat.mul_pos (by grind : 0 < E2 + b * b - 1) hs2_pos
          grind
      grind
  have hH_gt : (576 / 100 : Rat) < E3 - E2 := by
    rcases hH_branch with ⟨_, ht, hE3, hE2⟩ | ⟨_, _, ht, hE3, hE2⟩ | ⟨_, ht, hE3, hE2⟩
    · have h1 : (275 / 100 : Rat) * (275 / 100) < (275 / 100) * t := by
        have := Rat.mul_pos (by grind : (0 : Rat) < 275 / 100) (by grind : 0 < t - 275 / 100); grind
      have h2 : (275 / 100 : Rat) * t ≤ t * t := by
        have := Rat.mul_nonneg (by grind : 0 ≤ t) (by grind : 0 ≤ t - 275 / 100); grind
      have hnum : (576 / 100 : Rat) < (275 / 100 : Rat) * (275 / 100) - (118 / 100) * (118 / 100) := by grind
      grind
    · have h1 : (24 / 10 : Rat) * (24 / 10) < (24 / 10) * t := by
        have := Rat.mul_pos (by grind : (0 : Rat) < 24 / 10) (by grind : 0 < t - 24 / 10); grind
      have h2 : (24 / 10 : Rat) * t ≤ t * t := by
        have := Rat.mul_nonneg (by grind : 0 ≤ t) (by grind : 0 ≤ t - 24 / 10); grind
      have hnum : (576 / 100 : Rat) = (24 / 10 : Rat) * (24 / 10) := by grind
      grind
    · have hhalf : (31415 / 20000 : Rat) ≤ pi_lb / 2 := by grind
      have h1 : (31415 / 20000 : Rat) * (31415 / 20000) < (31415 / 20000) * t := by
        have := Rat.mul_pos (by grind : (0 : Rat) < 31415 / 20000) (by grind : 0 < t - 31415 / 20000); grind
      have h2 : (31415 / 20000 : Rat) * t ≤ t * t := by
        have := Rat.mul_nonneg (by grind : 0 ≤ t) (by grind : 0 ≤ t - 31415 / 20000); grind
      have hnum : (576 / 100 : Rat) < (31415 / 20000 : Rat) * (31415 / 20000) + (19 / 10) * (19 / 10) := by grind
      grind
  exact ⟨hCeil, hG_lt, hH_gt, hE4_out⟩

/-- Theorem 3 (Weak sum-rule compression):
From the weak form sum rules on x p1 and x p2, parity orthogonality, and
int x^2 p1^2 >= 1/3 with E4 > pi_lb^2, deduces X^2 > 0.23, G * X^2 <= 1,
and ||Q x P||^2 <= 2 / H. -/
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
  have hE4_E1_pos : 0 < E4 - E1 := by grind
  have hQx1_term_nonneg : 0 ≤ (E4 - E1) * Qx1_sq := Rat.mul_nonneg (le_of_lt_rat hE4_E1_pos) hQx1_nonneg
  have hGX2_le : (E2 - E1) * X2 ≤ 1 := by grind
  have hGX2_nonneg : 0 ≤ (E2 - E1) * X2 := Rat.mul_nonneg (le_of_lt_rat hG_pos) hX2_nonneg
  have hQx1_le_inv : Qx1_sq ≤ 1 / (E4 - E1) := by
    have hmul : (E4 - E1) * Qx1_sq ≤ 1 := by grind
    have h1 : Qx1_sq * (E4 - E1) ≤ (1 / (E4 - E1)) * (E4 - E1) := by
      have hid : (1 / (E4 - E1)) * (E4 - E1) = 1 := Rat.div_mul_cancel (by grind)
      grind
    by_cases hle : Qx1_sq ≤ 1 / (E4 - E1)
    · exact hle
    · have := Rat.mul_pos (by grind : 0 < Qx1_sq - 1 / (E4 - E1)) hE4_E1_pos
      grind
  have hinv_lt : Qx1_sq < (1 / 3 : Rat) - (23 / 100 : Rat) := by
    have hmul1 : Qx1_sq * (E4 - E1) ≤ 1 := by grind
    have hpi2_pos : (0 : Rat) < (31415 / 10000 : Rat) * (31415 / 10000) := by grind
    have h1 : (1 : Rat) < ((1 / 3 : Rat) - (23 / 100 : Rat)) * (E4 - E1) := by
      have hnum : (1 : Rat) < ((1 / 3 : Rat) - (23 / 100 : Rat)) * ((31415 / 10000 : Rat) * (31415 / 10000)) := by grind
      have hstep : ((1 / 3 : Rat) - (23 / 100 : Rat)) * ((31415 / 10000 : Rat) * (31415 / 10000)) <
          ((1 / 3 : Rat) - (23 / 100 : Rat)) * (E4 - E1) := by
        have := Rat.mul_pos (by grind : (0 : Rat) < (1 / 3 : Rat) - 23 / 100)
          (by grind : 0 < (E4 - E1) - (31415 / 10000 : Rat) * (31415 / 10000))
        grind
      grind
    by_cases hlt : Qx1_sq < (1 / 3 : Rat) - (23 / 100 : Rat)
    · exact hlt
    · have := Rat.mul_nonneg (by grind : 0 ≤ Qx1_sq - ((1 / 3 : Rat) - 23 / 100)) (le_of_lt_rat hE4_E1_pos)
      grind
  have hX2_gt : (23 / 100 : Rat) < X2 := by grind
  have hinv_le_H : 1 / (E4 - E1) ≤ 1 / (E3 - E2) :=
    div_le_div_of_nonneg_left_rat (by grind) hH_pos hE4_ge_H
  have h1_le_2H : 1 / (E3 - E2) ≤ 2 / (E3 - E2) := by
    have hpos : 0 < 1 / (E3 - E2) := div_pos_rat (by grind) hH_pos
    have : 2 / (E3 - E2) = 2 * (1 / (E3 - E2)) := by
      rw [Rat.div_def, Rat.div_def]; grind
    grind
  have hQx1_le_2H : Qx1_sq ≤ 2 / (E3 - E2) := by grind
  have hQx2_le_2H : Qx2_sq ≤ 2 / (E3 - E2) := by
    have hmul : (E3 - E2) * Qx2_sq ≤ 2 := by grind
    have hid : (2 / (E3 - E2)) * (E3 - E2) = 2 := Rat.div_mul_cancel (by grind)
    by_cases hle : Qx2_sq ≤ 2 / (E3 - E2)
    · exact hle
    · have := Rat.mul_pos (by grind : 0 < Qx2_sq - 2 / (E3 - E2)) hH_pos
      grind
  have hQxP_le : QxP_sq ≤ 2 / (E3 - E2) := by
    by_cases hcmp : Qx1_sq ≤ Qx2_sq
    · simp only [hcmp, ↓reduceIte] at hQxP; grind
    · simp only [hcmp, ↓reduceIte] at hQxP; grind
  exact ⟨hX2_gt, hGX2_le, hQxP_le⟩

/-- Theorem 4a (Schur complement determinant positivity):
For all a in (0, 1.7], G in (0, 2.47), H > 5.76, X2 > 0.23, and d*(G+d) = a^2*X2
with 0 < d <= a, the 2x2 Schur complement matrix is strictly positive definite:
H - a + d > 0 and 2*d*(H - a + d) > 2*a^2/H. -/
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
  have hHad_pos : 0 < H - a + d := by grind
  have hHa_gt : (406 / 100 : Rat) < H - a + d := by grind
  have hlhs_lb : (18676 / 10000 : Rat) < 2 * X2 * (H - a + d) := by
    have h1 : (23 / 100 : Rat) * (406 / 100) < (23 / 100) * (H - a + d) := by
      have := Rat.mul_pos (by grind : (0 : Rat) < 23 / 100) (by grind : 0 < (H - a + d) - 406 / 100)
      grind
    have h2 : (23 / 100 : Rat) * (H - a + d) < X2 * (H - a + d) := by
      have := Rat.mul_pos (by grind : 0 < X2 - 23 / 100) hHad_pos
      grind
    have hnum : (18676 / 10000 : Rat) = 2 * ((23 / 100 : Rat) * (406 / 100)) := by grind
    grind
  have hGd_lt : G + d < (417 / 100 : Rat) := by grind
  have hH_pos : 0 < H := by grind
  have hrhs_ub : 2 * (G + d) / H < (145 / 100 : Rat) := by
    have hmul : 2 * (G + d) < (145 / 100 : Rat) * H := by
      have h1 : (145 / 100 : Rat) * (576 / 100) < (145 / 100) * H := by
        have := Rat.mul_pos (by grind : (0 : Rat) < 145 / 100) (by grind : 0 < H - 576 / 100)
        grind
      have hnum : 2 * (417 / 100 : Rat) < (145 / 100 : Rat) * (576 / 100) := by grind
      grind
    have hid : (2 * (G + d) / H) * H = 2 * (G + d) := Rat.div_mul_cancel (by grind)
    by_cases hlt : 2 * (G + d) / H < (145 / 100 : Rat)
    · exact hlt
    · have := Rat.mul_nonneg (by grind : 0 ≤ 2 * (G + d) / H - 145 / 100) (le_of_lt_rat hH_pos)
      grind
  have hscaled : 2 * (G + d) / H < 2 * X2 * (H - a + d) := by grind
  have ha2_pos : 0 < a * a := Rat.mul_pos ha_pos ha_pos
  have hGd_pos : 0 < G + d := by grind
  have hschur : 2 * a * a / H < 2 * d * (H - a + d) := by
    have hmul_Gd : (2 * a * a / H) * (G + d) < (2 * d * (H - a + d)) * (G + d) := by
      have h_id1 : (2 * a * a / H) * (G + d) = a * a * (2 * (G + d) / H) := by
        rw [Rat.div_def, Rat.div_def]; grind
      have h_id2 : (2 * d * (H - a + d)) * (G + d) = a * a * (2 * X2 * (H - a + d)) := by
        have : d * (G + d) = a * a * X2 := hd_eq
        grind
      have h_diff := Rat.mul_pos ha2_pos (by grind : 0 < 2 * X2 * (H - a + d) - 2 * (G + d) / H)
      grind
    by_cases hlt : 2 * a * a / H < 2 * d * (H - a + d)
    · exact hlt
    · have := Rat.mul_nonneg (by grind : 0 ≤ 2 * a * a / H - 2 * d * (H - a + d)) (le_of_lt_rat hGd_pos)
      grind
  exact ⟨hHad_pos, hschur⟩

/-- Theorem 4b (Spectral gap strictness from Rayleigh and Courant-Fischer bounds):
Combines Rayleigh upper bound lam1 <= E1 - d and Courant-Fischer strict lower bound
lam2 > E2 - d into the strict gap inequality E2 - E1 < lam2 - lam1. -/
theorem robin_schur_gap_from_minmax
    (E1 E2 d lam1 lam2 : Rat)
    (hlam1 : lam1 ≤ E1 - d)
    (hlam2 : E2 - d < lam2) :
    E2 - E1 < lam2 - lam1 := by
  grind

/-- Pointwise two-crossing chord inequality for convex V : Rat -> Rat. -/
theorem convex_chord_pointwise
    (V D : Rat → Rat)
    (c1 c2 : Rat)
    (hc : c1 < c2)
    (hV : IsConvexRat V)
    (hD_outer : ∀ x, x < c1 ∨ c2 < x → 0 ≤ D x)
    (hD_inner : ∀ x, c1 < x → x < c2 → D x ≤ 0)
    (hD_c1 : D c1 = 0)
    (hD_c2 : D c2 = 0) :
    let m := (V c2 - V c1) / (c2 - c1)
    ∀ x, 0 ≤ (V x - (V c1 + m * (x - c1))) * D x := by
  intro m x
  have hcd_pos : 0 < c2 - c1 := by grind
  have hm_mul : m * (c2 - c1) = V c2 - V c1 := Rat.div_mul_cancel (by grind)
  by_cases hx1 : x < c1
  · have hconv := hV x c1 c2 hx1 hc
    have hD_nn : 0 ≤ D x := hD_outer x (Or.inl hx1)
    have hVL_mul : 0 ≤ (V x - (V c1 + m * (x - c1))) * (c2 - c1) := by
      have : (V x - V c1) * (c2 - c1) - m * (x - c1) * (c2 - c1) =
          (V c2 - V c1) * (c1 - x) - (V c1 - V x) * (c2 - c1) := by
        grind
      grind
    have hVL : 0 ≤ V x - (V c1 + m * (x - c1)) := by
      by_cases hle : 0 ≤ V x - (V c1 + m * (x - c1))
      · exact hle
      · have := Rat.mul_pos (by grind : 0 < -(V x - (V c1 + m * (x - c1)))) hcd_pos
        grind
    exact Rat.mul_nonneg hVL hD_nn
  · by_cases hx1e : x = c1
    · subst hx1e; simp [hD_c1]
    · by_cases hx2 : x < c2
      · have hx1_lt : c1 < x := by grind
        have hconv := hV c1 x c2 hx1_lt hx2
        have hD_np : D x ≤ 0 := hD_inner x hx1_lt hx2
        have hVL_mul : (V x - (V c1 + m * (x - c1))) * (c2 - c1) ≤ 0 := by
          have : (V x - V c1) * (c2 - c1) - m * (x - c1) * (c2 - c1) =
              (V x - V c1) * (c2 - x) - (V c2 - V x) * (x - c1) := by
            grind
          grind
        have hVL : V x - (V c1 + m * (x - c1)) ≤ 0 := by
          by_cases hle : V x - (V c1 + m * (x - c1)) ≤ 0
          · exact hle
          · have := Rat.mul_pos (by grind : 0 < V x - (V c1 + m * (x - c1))) hcd_pos
            grind
        have := Rat.mul_nonneg (by grind : 0 ≤ -(V x - (V c1 + m * (x - c1)))) (by grind : 0 ≤ -D x)
        grind
      · by_cases hx2e : x = c2
        · subst hx2e; simp [hD_c2]
        · have hx2_lt : c2 < x := by grind
          have hconv := hV c1 c2 x hc hx2_lt
          have hD_nn : 0 ≤ D x := hD_outer x (Or.inr hx2_lt)
          have hVL_mul : 0 ≤ (V x - (V c1 + m * (x - c1))) * (c2 - c1) := by
            have : (V x - V c1) * (c2 - c1) - m * (x - c1) * (c2 - c1) =
                (V x - V c2) * (c2 - c1) - (V c2 - V c1) * (x - c2) := by
              grind
            grind
          have hVL : 0 ≤ V x - (V c1 + m * (x - c1)) := by
            by_cases hle : 0 ≤ V x - (V c1 + m * (x - c1))
            · exact hle
            · have := Rat.mul_pos (by grind : 0 < -(V x - (V c1 + m * (x - c1)))) hcd_pos
              grind
          exact Rat.mul_nonneg hVL hD_nn

private theorem weightedSum_add (f g : Rat → Rat) (pts : List (Rat × Rat)) :
    weightedSum (fun x => f x + g x) pts = weightedSum f pts + weightedSum g pts := by
  induction pts with
  | nil => simp [weightedSum, List.foldr]; grind
  | cons p rest ih =>
    rcases p with ⟨x, w⟩
    simp only [weightedSum, List.foldr] at *
    grind

private theorem weightedSum_sub (f g : Rat → Rat) (pts : List (Rat × Rat)) :
    weightedSum (fun x => f x - g x) pts = weightedSum f pts - weightedSum g pts := by
  induction pts with
  | nil => simp [weightedSum, List.foldr]; grind
  | cons p rest ih =>
    rcases p with ⟨x, w⟩
    simp only [weightedSum, List.foldr] at *
    grind

private theorem weightedSum_const_mul (c : Rat) (f : Rat → Rat) (pts : List (Rat × Rat)) :
    weightedSum (fun x => c * f x) pts = c * weightedSum f pts := by
  induction pts with
  | nil => simp [weightedSum, List.foldr]
  | cons p rest ih =>
    rcases p with ⟨x, w⟩
    simp only [weightedSum, List.foldr] at *
    grind

private theorem weightedSum_nonneg_of_mem
    (f : Rat → Rat) (pts : List (Rat × Rat))
    (hw : ∀ p ∈ pts, 0 ≤ p.2)
    (hf : ∀ x, 0 ≤ f x) :
    0 ≤ weightedSum f pts := by
  induction pts with
  | nil => simp [weightedSum, List.foldr]
  | cons p rest ih =>
    rcases p with ⟨x, w⟩
    have hw0 : 0 ≤ w := hw (x, w) (by simp)
    have hrest : 0 ≤ weightedSum f rest := ih (fun q hq => hw q (by simp [hq]))
    have hterm : 0 ≤ w * f x := Rat.mul_nonneg hw0 (hf x)
    simp only [weightedSum, List.foldr] at hrest ⊢
    grind

private theorem weightedSum_pos_of_witness
    (f : Rat → Rat) (pts : List (Rat × Rat))
    (hw : ∀ p ∈ pts, 0 ≤ p.2)
    (hf : ∀ x, 0 ≤ f x)
    (x0 w0 : Rat) (hmem : (x0, w0) ∈ pts) (hw0 : 0 < w0) (hf0 : 0 < f x0) :
    0 < weightedSum f pts := by
  induction pts with
  | nil => simp at hmem
  | cons p rest ih =>
    rcases p with ⟨x, w⟩
    rcases List.mem_cons.mp hmem with heq | hrest_mem
    · have hw_rest : 0 ≤ weightedSum f rest :=
        weightedSum_nonneg_of_mem f rest (fun q hq => hw q (by simp [hq])) hf
      have hterm : 0 < w * f x := by
        have hx_eq : x = x0 := by grind
        have hw_eq : w = w0 := by grind
        rw [hx_eq, hw_eq]
        exact Rat.mul_pos hw0 hf0
      simp only [weightedSum, List.foldr] at hw_rest ⊢
      grind
    · have hw_head : 0 ≤ w * f x := Rat.mul_nonneg (hw (x, w) (by simp)) (hf x)
      have hpos_rest : 0 < weightedSum f rest := ih (fun q hq => hw q (by simp [hq])) hrest_mem
      simp only [weightedSum, List.foldr] at hpos_rest ⊢
      grind

/-- Theorem 5 (L1-convex two-crossing chord reduction):
Given a convex function V, a weight function D with mean zero and first moment zero
and two crossings c1 < c2 (signs +, -, +), subtracting the chord L through
(c1, V c1) and (c2, V c2) gives weightedSum (V * D) > 0 whenever a quadrature
node (x0, w0) has w0 > 0, V x0 != L x0, and D x0 != 0. -/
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
  let m := (V c2 - V c1) / (c2 - c1)
  let L : Rat → Rat := fun x => V c1 + m * (x - c1)
  have hpt : ∀ x, 0 ≤ (V x - L x) * D x :=
    convex_chord_pointwise V D c1 c2 hc hV hD_outer hD_inner hD_c1 hD_c2
  have h0_le : 0 ≤ (V x0 - L x0) * D x0 := hpt x0
  have h0_pos : 0 < (V x0 - L x0) * D x0 := by
    by_cases hlt : 0 < (V x0 - L x0) * D x0
    · exact hlt
    · have hzero : (V x0 - L x0) * D x0 = 0 := by grind
      have hV_nonneg_or : V x0 - L x0 ≠ 0 := by grind
      have hD_pos_or_neg : 0 < D x0 ∨ D x0 < 0 := by grind
      rcases hD_pos_or_neg with hDp | hDn
      · by_cases hVp : 0 < V x0 - L x0
        · have := Rat.mul_pos hVp hDp; grind
        · have hVn : 0 < -(V x0 - L x0) := by grind
          have := Rat.mul_pos hVn hDp; grind
      · have hDn' : 0 < -D x0 := by grind
        by_cases hVp : 0 < V x0 - L x0
        · have := Rat.mul_pos hVp hDn'; grind
        · have hVn : 0 < -(V x0 - L x0) := by grind
          have := Rat.mul_pos hVn hDn'; grind
  have hdiff_pos : 0 < weightedSum (fun x => (V x - L x) * D x) pts :=
    weightedSum_pos_of_witness (fun x => (V x - L x) * D x) pts hw hpt x0 w0 hmem hw0 h0_pos
  have h_L_zero : weightedSum (fun x => L x * D x) pts = 0 := by
    have h1 : (fun x => L x * D x) = (fun x => (V c1 - m * c1) * D x + m * (x * D x)) := by
      funext x; simp only [L]; grind
    rw [h1, weightedSum_add, weightedSum_const_mul, weightedSum_const_mul, h_int0, h_int1]
    grind
  have h_split : weightedSum (fun x => (V x - L x) * D x) pts =
      weightedSum (fun x => V x * D x) pts - weightedSum (fun x => L x * D x) pts := by
    have h2 : (fun x => (V x - L x) * D x) = (fun x => V x * D x - L x * D x) := by
      funext x; grind
    rw [h2, weightedSum_sub]
  grind

end RobinGapNeg
