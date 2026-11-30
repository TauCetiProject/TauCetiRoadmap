import Mathlib

/-!
# Group testing and disjunct matrices: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib, each with `sorry`, together with the few definitions
they need; every definition has a real body. Every headline theorem of the README is statable at
the pins and is stated here.

A nonadaptive test design on a set `ι` of items and a set `τ` of tests is a family
`S : ι → Finset τ`: `S i` is the set of tests that contain item `i` (the support of column `i` of
the `0/1` test matrix). When the defective set is `K`, the positive tests are `K.biUnion S`. A
`t × n` test matrix is a family `Fin n → Finset (Fin t)`.
-/

noncomputable section

open Finset

namespace TauCetiRoadmap.GroupTestingAndDisjunctMatrices

/-! ## Layer 1: disjunct and separable designs -/

section Designs

variable {ι τ : Type*} [DecidableEq τ]

/-- 1.1 A design is `d`-disjunct when no item's tests are covered by the tests of at most `d`
other items: for every set `L` of at most `d` items and every item `i ∉ L`, `S i ⊄ ⋃_{l ∈ L} S l`.
For `L = ∅` this says that every item lies in some test. -/
def IsDisjunct (d : ℕ) (S : ι → Finset τ) : Prop :=
  ∀ (L : Finset ι) (i : ι), #L ≤ d → i ∉ L → ¬ S i ⊆ L.biUnion S

/-- 1.1 A design is `d̄`-separable (separable up to `d`) when distinct sets of at most `d` items
have distinct sets of positive tests. -/
def IsSeparableUpTo (d : ℕ) (S : ι → Finset τ) : Prop :=
  ∀ L L' : Finset ι, #L ≤ d → #L' ≤ d → L.biUnion S = L'.biUnion S → L = L'

/-- 1.2 For `d ≥ 1`, a `d̄`-separable design is `(d - 1)`-disjunct. -/
theorem IsSeparableUpTo.isDisjunct_sub_one {d : ℕ} {S : ι → Finset τ} (hd : 1 ≤ d)
    (h : IsSeparableUpTo d S) : IsDisjunct (d - 1) S := by
  sorry

end Designs

/-! ## Layer 2: lower bounds on the number of tests -/

/-- 2.1 (Bassalygo) A `d`-disjunct design with `n` items and `t` tests has
`t ≥ min(n, (d + 1)(d + 2)/2)`. -/
theorem min_card_choose_le_card_of_isDisjunct {ι τ : Type*} [Fintype ι] [Fintype τ]
    [DecidableEq τ] {d : ℕ} {S : ι → Finset τ} (h : IsDisjunct d S) :
    min (Fintype.card ι) ((d + 2).choose 2) ≤ Fintype.card τ := by
  sorry

/-- 2.2 (Sperner) For `t ≥ 1`, the largest number of items of a `1`-disjunct design with `t` tests
is `t choose ⌊t/2⌋`. -/
theorem isGreatest_card_isDisjunct_one {t : ℕ} (ht : 1 ≤ t) :
    IsGreatest {n : ℕ | ∃ S : Fin n → Finset (Fin t), IsDisjunct 1 S} (t.choose (t / 2)) := by
  sorry

/-! ## Layer 3: the Kautz–Singleton construction -/

/-- 3.1 The concatenated design of a family of words `c : ι → κ → α`: the tests are the pairs
`(r, a)` of a coordinate and a letter, and item `i` lies in the test `(r, a)` exactly when
`c i r = a`. Every item lies in `card κ` tests. -/
def concatenatedDesign {ι κ α : Type*} [Fintype κ] [DecidableEq κ] [DecidableEq α]
    (c : ι → κ → α) (i : ι) : Finset (κ × α) :=
  univ.image fun r ↦ (r, c i r)

/-- 3.1 (Kautz–Singleton) If any two distinct words of `c` agree in at most `λ` coordinates and
`d λ < card κ`, the concatenated design is `d`-disjunct. -/
theorem isDisjunct_concatenatedDesign {ι κ α : Type*} [Fintype κ] [DecidableEq κ]
    [DecidableEq α] (c : ι → κ → α) {d lam : ℕ}
    (hagree : ∀ i j, i ≠ j → #(univ.filter fun r ↦ c i r = c j r) ≤ lam)
    (hd : d * lam < Fintype.card κ) :
    IsDisjunct d (concatenatedDesign c) := by
  sorry

/-- 3.2 (Kautz–Singleton, Reed–Solomon case) For a prime power `q` and `d (k - 1) < q` there is a
`d`-disjunct design with `q ^ k` items and `q ^ 2` tests. -/
theorem exists_isDisjunct_of_isPrimePow {q k d : ℕ} (hq : IsPrimePow q) (h : d * (k - 1) < q) :
    ∃ S : Fin (q ^ k) → Finset (Fin (q ^ 2)), IsDisjunct d S := by
  sorry

/-! ## Layer 4: random designs -/

/-- 4.1 (Union bound for Bernoulli designs) If `p ≤ 1`, `d + 1 ≤ n` and
`n (n - 1 choose d) (1 - p (1 - p)^d)^t < 1`, there is a `d`-disjunct `t × n` design. For
`p < 0` the last hypothesis fails, so the statement concerns `0 ≤ p ≤ 1`. -/
theorem exists_isDisjunct_of_union_bound {n t d : ℕ} {p : ℝ} (hp₁ : p ≤ 1)
    (hdn : d + 1 ≤ n)
    (h : (n : ℝ) * ((n - 1).choose d : ℝ) * (1 - p * (1 - p) ^ d) ^ t < 1) :
    ∃ S : Fin n → Finset (Fin t), IsDisjunct d S := by
  sorry

/-- 4.2 If `t > e (d + 1)^2 log n`, there is a `d`-disjunct `t × n` design. -/
theorem exists_isDisjunct_of_exp_mul_log_lt {n t d : ℕ}
    (ht : Real.exp 1 * ((d : ℝ) + 1) ^ 2 * Real.log n < t) :
    ∃ S : Fin n → Finset (Fin t), IsDisjunct d S := by
  sorry

/-! ## Layer 5: Dorfman's two-stage pooling -/

/-- 5.1 The number of tests Dorfman's procedure uses on a pool of `k` items with defect pattern
`x`: one pooled test, followed by `k` individual tests when some item is defective. -/
def dorfmanTests (k : ℕ) (x : Fin k → Bool) : ℕ :=
  if ∃ i, x i = true then k + 1 else 1

/-- 5.1 The expected number of tests of Dorfman's procedure on a pool of `k` items that are
defective independently with probability `p`. -/
def dorfmanExpectedTests (p : ℝ) (k : ℕ) : ℝ :=
  ∑ x : Fin k → Bool, (∏ i, if x i then p else 1 - p) * (dorfmanTests k x : ℝ)

/-- 5.1 For `p ≤ 1` (in particular for every probability `p`), some pool size `k ≥ 2` makes
Dorfman's procedure use fewer tests in expectation than testing the `k` items individually if and
only if `p < 1 - 3^(-1/3)`. -/
theorem exists_dorfmanExpectedTests_lt_iff {p : ℝ} (hp₁ : p ≤ 1) :
    (∃ k, 2 ≤ k ∧ dorfmanExpectedTests p k < k) ↔ p < 1 - (3 : ℝ) ^ (-(1 / 3 : ℝ)) := by
  sorry

/-- 5.2 For `0 ≤ p ≤ 1`, every pool size `k ≥ 1` uses at least `2 √p - p` tests per item in
expectation, and for `0 < p ≤ 1` some pool size uses at most `2 √p + p`. -/
theorem dorfman_tests_per_item_bounds {p : ℝ} (hp₀ : 0 ≤ p) (hp₁ : p ≤ 1) :
    (∀ k : ℕ, 1 ≤ k → 2 * Real.sqrt p - p ≤ dorfmanExpectedTests p k / k) ∧
      (0 < p → ∃ k : ℕ, 1 ≤ k ∧ dorfmanExpectedTests p k / k ≤ 2 * Real.sqrt p + p) := by
  sorry

end TauCetiRoadmap.GroupTestingAndDisjunctMatrices
