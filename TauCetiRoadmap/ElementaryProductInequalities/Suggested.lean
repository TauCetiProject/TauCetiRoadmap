module

public import Mathlib

/-!
# Elementary product inequalities: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and each with `sorry`, the targets of the README. The headlines are the Weierstrass inequality for
factors of one sign (`one_add_sum_le_prod_one_add_of_mul_nonneg`), the two reciprocal Weierstrass
bounds (`prod_one_sub_le_inv_one_add_sum`, `prod_one_add_le_inv_one_sub_sum`), the Bonferroni
inequalities for a product of factors in `[0, 1]` (`neg_one_pow_mul_prod_one_sub_sub_le`), the
product form of the AM–GM inequality over a linearly ordered field (`prod_le_sum_div_card_pow`),
the exponential lower bound `exp_neg_sum_sub_sum_sq_le_prod_one_sub`, and the convergence criteria
for infinite products of factors `1 + aᵢ` with `aᵢ ≥ 0` and `1 - aᵢ` with `aᵢ ∈ [0, 1]`
(`multipliable_one_add_iff_summable`, `tprod_one_sub_pos_iff`).
-/

@[expose] public section

noncomputable section

open Finset

namespace TauCetiRoadmap.ElementaryProductInequalities

/-! ## Layer 1: finite products in ordered rings and fields -/

section OrderedRing

variable {ι R : Type*} [CommRing R] [PartialOrder R] [IsOrderedRing R]

/-- 1.1: **Weierstrass inequality for factors of one sign.** If every `x i` with `i ∈ s` is at
least `-1` and any two of them with distinct indices have a nonnegative product, then
`1 + ∑ x ≤ ∏ (1 + x)`. -/
theorem one_add_sum_le_prod_one_add_of_mul_nonneg (s : Finset ι) {x : ι → R}
    (hx : ∀ i ∈ s, -1 ≤ x i) (hxx : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → 0 ≤ x i * x j) :
    1 + ∑ i ∈ s, x i ≤ ∏ i ∈ s, (1 + x i) := by
  sorry

/-- 1.2: **Weierstrass product inequality.** For `a i ∈ [0, 1]` on `s`,
`1 - ∑ a ≤ ∏ (1 - a)`. -/
theorem one_sub_sum_le_prod_one_sub (s : Finset ι) {a : ι → R}
    (ha₀ : ∀ i ∈ s, 0 ≤ a i) (ha₁ : ∀ i ∈ s, a i ≤ 1) :
    1 - ∑ i ∈ s, a i ≤ ∏ i ∈ s, (1 - a i) := by
  sorry

/-- 1.5: **Bonferroni inequalities for a product.** For `b i ∈ [0, 1]` on `s` and every `m`, the
truncation at subsets of size at most `m` of the expansion
`∏ (1 - b) = ∑_{t ⊆ s} (-1) ^ #t ∏_{i ∈ t} b i` is an upper bound for `∏ (1 - b)` when `m` is
even and a lower bound when `m` is odd. -/
theorem neg_one_pow_mul_prod_one_sub_sub_le (s : Finset ι) {b : ι → R}
    (hb₀ : ∀ i ∈ s, 0 ≤ b i) (hb₁ : ∀ i ∈ s, b i ≤ 1) (m : ℕ) :
    0 ≤ (-1) ^ (m + 1) *
      (∏ i ∈ s, (1 - b i) - ∑ t ∈ s.powerset with #t ≤ m, (-1) ^ #t * ∏ i ∈ t, b i) := by
  sorry

end OrderedRing

section OrderedField

variable {ι K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- 1.3: **Weierstrass upper bound for `∏ (1 - a)`.** For `a i ∈ [0, 1]` on `s`,
`∏ (1 - a) ≤ (1 + ∑ a)⁻¹`. -/
theorem prod_one_sub_le_inv_one_add_sum (s : Finset ι) {a : ι → K}
    (ha₀ : ∀ i ∈ s, 0 ≤ a i) (ha₁ : ∀ i ∈ s, a i ≤ 1) :
    ∏ i ∈ s, (1 - a i) ≤ (1 + ∑ i ∈ s, a i)⁻¹ := by
  sorry

/-- 1.4: **Weierstrass upper bound for `∏ (1 + a)`.** For `a i ≥ 0` on `s` with `∑ a < 1`,
`∏ (1 + a) ≤ (1 - ∑ a)⁻¹`. -/
theorem prod_one_add_le_inv_one_sub_sum (s : Finset ι) {a : ι → K}
    (ha₀ : ∀ i ∈ s, 0 ≤ a i) (ha : ∑ i ∈ s, a i < 1) :
    ∏ i ∈ s, (1 + a i) ≤ (1 - ∑ i ∈ s, a i)⁻¹ := by
  sorry

/-- 1.6: **AM–GM, product form**, over a linearly ordered field: for `z i ≥ 0` on `s`,
`∏ z ≤ (∑ z / #s) ^ #s`. For `s = ∅` both sides are `1`. -/
theorem prod_le_sum_div_card_pow (s : Finset ι) {z : ι → K} (hz : ∀ i ∈ s, 0 ≤ z i) :
    ∏ i ∈ s, z i ≤ ((∑ i ∈ s, z i) / #s) ^ #s := by
  sorry

end OrderedField

/-! ## Layer 2: an exponential lower bound for real products -/

section Exponential

variable {ι : Type*}

/-- 2.1: For `a i ∈ [0, 1/2]` on `s`, `exp (-∑ a - ∑ a²) ≤ ∏ (1 - a)`. -/
theorem exp_neg_sum_sub_sum_sq_le_prod_one_sub (s : Finset ι) {a : ι → ℝ}
    (ha₀ : ∀ i ∈ s, 0 ≤ a i) (ha₁ : ∀ i ∈ s, a i ≤ 1 / 2) :
    Real.exp (-(∑ i ∈ s, a i) - ∑ i ∈ s, a i ^ 2) ≤ ∏ i ∈ s, (1 - a i) := by
  sorry

end Exponential

/-! ## Layer 3: infinite products of real factors -/

section Infinite

variable {ι : Type*}

/-- 3.1: For `a ≥ 0`, the unconditional product `∏' (1 + a)` converges exactly when `a` is
summable. -/
theorem multipliable_one_add_iff_summable {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) :
    Multipliable (fun i ↦ 1 + a i) ↔ Summable a := by
  sorry

/-- 3.2: For `a i ∈ [0, 1]`, the product `∏' (1 - a)` is positive exactly when `a` is summable
and no factor vanishes. -/
theorem tprod_one_sub_pos_iff {a : ι → ℝ} (ha₀ : ∀ i, 0 ≤ a i) (ha₁ : ∀ i, a i ≤ 1) :
    0 < ∏' i, (1 - a i) ↔ Summable a ∧ ∀ i, a i < 1 := by
  sorry

/-- 3.3: Weierstrass lower bound for an infinite product of factors in `[0, 1]`: for
`a i ∈ [0, 1]` with `a` summable, `1 - ∑' a ≤ ∏' (1 - a)`. -/
theorem one_sub_tsum_le_tprod_one_sub {a : ι → ℝ} (ha₀ : ∀ i, 0 ≤ a i) (ha₁ : ∀ i, a i ≤ 1)
    (ha : Summable a) :
    1 - ∑' i, a i ≤ ∏' i, (1 - a i) := by
  sorry

/-- 3.3: Weierstrass lower bound for an infinite product of factors at least `1`: for `a ≥ 0`
summable, `1 + ∑' a ≤ ∏' (1 + a)`. -/
theorem one_add_tsum_le_tprod_one_add {a : ι → ℝ} (ha₀ : ∀ i, 0 ≤ a i) (ha : Summable a) :
    1 + ∑' i, a i ≤ ∏' i, (1 + a i) := by
  sorry

/-- 3.4: For `a i ∈ [0, 1]` with `a` summable, `∏' (1 - a) ≤ exp (-∑' a)`. -/
theorem tprod_one_sub_le_exp_neg_tsum {a : ι → ℝ} (ha₀ : ∀ i, 0 ≤ a i) (ha₁ : ∀ i, a i ≤ 1)
    (ha : Summable a) :
    ∏' i, (1 - a i) ≤ Real.exp (-(∑' i, a i)) := by
  sorry

end Infinite

end TauCetiRoadmap.ElementaryProductInequalities
