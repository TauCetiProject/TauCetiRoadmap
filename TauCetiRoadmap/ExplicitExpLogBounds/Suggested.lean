module

public import Mathlib

/-!
# Explicit bounds for the exponential and the logarithm: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and each with `sorry`, the targets of the README. The headlines are the sign and size of the
Taylor remainder of `exp` on the real line (`neg_one_pow_mul_exp_sub_sum_range_mem_Icc`,
`abs_exp_sub_sum_range_le`), the lower bound `eˣ (1 − x²/n) ≤ (1 + x/n)ⁿ`
(`exp_mul_one_sub_sq_div_le_one_add_div_pow`), the alternating Taylor bounds for `log (1 + x)`
(`neg_one_pow_mul_log_one_add_sub_sum_range_mem_Icc`), `|sin (n x)| ≤ n |sin x|`
(`abs_sin_nat_mul_le`), and, in a complete normed algebra, the Taylor remainder of the
exponential (`norm_exp_sub_sum_range_le`), its Lipschitz bound (`norm_exp_sub_exp_le`) and the distance from `(1 + x/n)ⁿ` to `exp x`
(`norm_exp_sub_one_add_inv_smul_pow_le`).

There are no definitions. `exp`, `log` and `sin` are `Real.exp`, `Real.log` and `Real.sin`;
`NormedSpace.exp` is written out in full.
-/

@[expose] public section

noncomputable section

open Real Filter Finset Topology
open scoped Nat

namespace TauCetiRoadmap.ExplicitExpLogBounds

/-! ## Layer 1: the real exponential -/

/-- 1.1: for `x ≤ 0` the Taylor remainder `eˣ − ∑_{i<n} xⁱ/i!` has the sign `(−1)ⁿ` and size at
most `|x|ⁿ/n!`. -/
theorem neg_one_pow_mul_exp_sub_sum_range_mem_Icc {x : ℝ} (hx : x ≤ 0) (n : ℕ) :
    (-1) ^ n * (exp x - ∑ i ∈ range n, x ^ i / i !) ∈ Set.Icc 0 (|x| ^ n / n !) := by
  sorry

/-- 1.2: the Lagrange bound for the Taylor remainder of `exp` on the whole real line. -/
theorem abs_exp_sub_sum_range_le (x : ℝ) (n : ℕ) :
    |exp x - ∑ i ∈ range n, x ^ i / i !| ≤ |x| ^ n / n ! * max 1 (exp x) := by
  sorry

/-- 1.3: for `n ≠ 0` and `x ≥ −n`, `eˣ (1 − x²/n) ≤ (1 + x/n)ⁿ`. -/
theorem exp_mul_one_sub_sq_div_le_one_add_div_pow {n : ℕ} (hn : n ≠ 0) {x : ℝ}
    (hx : -(n : ℝ) ≤ x) :
    exp x * (1 - x ^ 2 / n) ≤ (1 + x / n) ^ n := by
  sorry

/-! ## Layer 2: the real logarithm -/

/-- 2.1: for `x ≥ 0` the Taylor remainder `log (1 + x) − ∑_{i<n} (−1)ⁱ xⁱ⁺¹/(i + 1)` has the
sign `(−1)ⁿ` and size at most `xⁿ⁺¹/(n + 1)`. -/
theorem neg_one_pow_mul_log_one_add_sub_sum_range_mem_Icc {x : ℝ} (hx : 0 ≤ x) (n : ℕ) :
    (-1) ^ n * (log (1 + x) - ∑ i ∈ range n, (-1) ^ i * x ^ (i + 1) / (i + 1)) ∈
      Set.Icc 0 (x ^ (n + 1) / (n + 1)) := by
  sorry

/-! ## Layer 3: a trigonometric companion -/

/-- 3.1: `|sin (n x)| ≤ n |sin x|` for every natural `n` and real `x`. -/
theorem abs_sin_nat_mul_le (n : ℕ) (x : ℝ) : |sin (n * x)| ≤ n * |sin x| := by
  sorry

/-! ## Layer 4: the exponential in a complete normed algebra -/

section NormedAlgebra

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [CompleteSpace 𝔸]

/-- 4.1: for `n ≠ 0` the Taylor remainder of `NormedSpace.exp` is bounded by the scalar remainder
at `‖x‖`, and hence by `‖x‖ⁿ/n! · e^‖x‖`. -/
theorem norm_exp_sub_sum_range_le {n : ℕ} (hn : n ≠ 0) (x : 𝔸) :
    ‖NormedSpace.exp x - ∑ k ∈ range n, (k ! : ℝ)⁻¹ • x ^ k‖ ≤
        Real.exp ‖x‖ - ∑ k ∈ range n, ‖x‖ ^ k / k ! ∧
      ‖NormedSpace.exp x - ∑ k ∈ range n, (k ! : ℝ)⁻¹ • x ^ k‖ ≤
        ‖x‖ ^ n / n ! * Real.exp ‖x‖ := by
  sorry

/-- 4.2: the exponential is Lipschitz on balls: `‖eᵃ − eᵇ‖ ≤ e^(max ‖a‖ ‖b‖) ‖a − b‖`, without
any commutation hypothesis. -/
theorem norm_exp_sub_exp_le (a b : 𝔸) :
    ‖NormedSpace.exp a - NormedSpace.exp b‖ ≤ Real.exp (max ‖a‖ ‖b‖) * ‖a - b‖ := by
  sorry

/-- 4.3: for `n ≠ 0`, `‖exp x − (1 + x/n)ⁿ‖ ≤ e^‖x‖ − (1 + ‖x‖/n)ⁿ ≤ ‖x‖² e^‖x‖ / (2n)`. -/
theorem norm_exp_sub_one_add_inv_smul_pow_le {n : ℕ} (hn : n ≠ 0) (x : 𝔸) :
    ‖NormedSpace.exp x - (1 + (n : ℝ)⁻¹ • x) ^ n‖ ≤ Real.exp ‖x‖ - (1 + ‖x‖ / n) ^ n ∧
      ‖NormedSpace.exp x - (1 + (n : ℝ)⁻¹ • x) ^ n‖ ≤ ‖x‖ ^ 2 / (2 * n) * Real.exp ‖x‖ := by
  sorry

/-- 4.3: `(1 + x/n)ⁿ → exp x` in a complete normed algebra. -/
theorem tendsto_one_add_inv_smul_pow_exp (x : 𝔸) :
    Tendsto (fun n : ℕ ↦ (1 + (n : ℝ)⁻¹ • x) ^ n) atTop (𝓝 (NormedSpace.exp x)) := by
  sorry

end NormedAlgebra

end TauCetiRoadmap.ExplicitExpLogBounds
