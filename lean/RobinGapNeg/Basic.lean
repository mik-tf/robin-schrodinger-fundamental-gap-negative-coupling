/-!
Shared definitions and rational helpers for the 1D Robin fundamental gap
proof across negative couplings alpha <= -1/2 (b = -alpha >= 1/2).
-/
namespace RobinGapNeg

/-- Degree-19 Taylor lower bound for sin(x) on (0, 2]. -/
def sinTaylor19 (x : Rat) : Rat :=
  let x2 := x * x
  x * (1 - x2 * (1 / 6 - x2 * (1 / 120 - x2 * (1 / 5040
    - x2 * (1 / 362880 - x2 * (1 / 39916800 - x2 * (1 / 6227020800
    - x2 * (1 / 1307674368000 - x2 * (1 / 355687428096000
    - x2 / 121645100408832000)))))))))

/-- Degree-19 Taylor lower bound for sinh(x) on (0, infinity). -/
def sinhTaylor19 (x : Rat) : Rat :=
  let x2 := x * x
  x * (1 + x2 * (1 / 6 + x2 * (1 / 120 + x2 * (1 / 5040
    + x2 * (1 / 362880 + x2 * (1 / 39916800 + x2 * (1 / 6227020800
    + x2 * (1 / 1307674368000 + x2 * (1 / 355687428096000
    + x2 / 121645100408832000)))))))))

/-- Three-point discrete convexity predicate on Rat. -/
def IsConvexRat (V : Rat → Rat) : Prop :=
  ∀ x y z : Rat, x < y → y < z →
    (V y - V x) * (z - y) ≤ (V z - V y) * (y - x)

/-- Weighted sum over a finite quadrature list (point, weight). -/
def weightedSum (f : Rat → Rat) (pts : List (Rat × Rat)) : Rat :=
  pts.foldr (fun p acc => p.2 * f p.1 + acc) 0

theorem mul_nonneg_rat {a b : Rat} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a * b :=
  Rat.mul_nonneg ha hb

theorem mul_pos_rat {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a * b :=
  Rat.mul_pos ha hb

theorem div_pos_rat {a b : Rat} (ha : 0 < a) (hb : 0 < b) : 0 < a / b := by
  rw [Rat.div_def]
  exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)

theorem div_nonneg_rat {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr hb))

theorem div_le_div_of_nonneg_left_rat {a b c : Rat} (ha : 0 ≤ a) (hb : 0 < b) (hbc : b ≤ c) :
    a / c ≤ a / b := by
  have hc : 0 < c := by grind
  have h1 : a * b ≤ a * c := by
    have := Rat.mul_nonneg ha (by grind : 0 ≤ c - b)
    grind
  have h2 : a / c * (b * c) ≤ a / b * (b * c) := by
    have hcb : (a / c) * c = a := Rat.div_mul_cancel (by grind)
    have hba : (a / b) * b = a := Rat.div_mul_cancel (by grind)
    grind
  have hbc_pos : 0 < b * c := Rat.mul_pos hb hc
  by_cases hle : a / c ≤ a / b
  · exact hle
  · have hlt : a / b < a / c := by grind
    have := Rat.mul_pos (by grind : 0 < a / c - a / b) hbc_pos
    grind

end RobinGapNeg
