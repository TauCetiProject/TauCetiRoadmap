/- Suggested forms only. The README specifies the mathematical scope.
New coefficient-independent proof based on Richard J. Reyes, WCT research, F06,
tangent_square_identity (2026-10-26). ORCID 0009-0005-5975-8718. AI-assisted. -/
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

namespace QuadraticRootEnvelopes

def disc (b g c x : ℝ) : ℝ := c + 2 * g * x - b * x ^ 2

theorem tangent_gap {a b g c x y : ℝ}
    (hx : 0 ≤ disc b g c x) (hy : 0 ≤ disc b g c y)
    (hs : a * Real.sqrt (disc b g c y) = g - b * y) :
    (Real.sqrt (disc b g c y) + a * (x - y)) ^ 2 - Real.sqrt (disc b g c x) ^ 2 =
      (a ^ 2 + b) * (x - y) ^ 2 := by
  rw [add_sq, Real.sq_sqrt hx, Real.sq_sqrt hy]
  unfold disc at *
  linear_combination 2 * (x - y) * hs

theorem strict_min {a b g c x y : ℝ} (hb : 0 < b)
    (hx : 0 ≤ disc b g c x) (hy : 0 ≤ disc b g c y)
    (hs : a * Real.sqrt (disc b g c y) = g - b * y)
    (ht : 0 ≤ Real.sqrt (disc b g c y) + a * (x - y)) (hne : x ≠ y) :
    a * y - Real.sqrt (disc b g c y) < a * x - Real.sqrt (disc b g c x) := by
  have hp : 0 < (a ^ 2 + b) * (x - y) ^ 2 :=
    mul_pos (add_pos_of_nonneg_of_pos (sq_nonneg _) hb) (sq_pos_of_ne_zero (sub_ne_zero.mpr hne))
  rw [← tangent_gap hx hy hs] at hp
  have hlt := lt_of_pow_lt_pow_left₀ 2 ht (sub_pos.mp hp)
  linarith

end QuadraticRootEnvelopes
#print axioms QuadraticRootEnvelopes.tangent_gap
#print axioms QuadraticRootEnvelopes.strict_min
