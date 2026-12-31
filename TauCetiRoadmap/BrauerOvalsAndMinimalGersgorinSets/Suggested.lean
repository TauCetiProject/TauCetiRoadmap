import Mathlib

/-!
# Brauer ovals and minimal Geršgorin sets

Statements for the roadmap `TauCetiRoadmap/BrauerOvalsAndMinimalGersgorinSets/README.md`.
Matrices are complex, indexed by a finite type `n` with decidable equality; the radius of row
`i` of `A` is `∑ k ∈ Finset.univ.erase i, ‖A i k‖`, and `spectrum ℂ A` is the spectrum of `A` in
the algebra of matrices. Every definition has a real body and every theorem is `sorry`.
-/

namespace TauCetiRoadmap.BrauerOvalsAndMinimalGersgorinSets

open Finset

variable {n : Type*} [Fintype n] [DecidableEq n]

/-! ## Layer 1: Brauer's ovals of Cassini -/

/-- 1.1 The union of Brauer's ovals of Cassini of `A`: the points `z` with
`‖z - A i i‖ * ‖z - A j j‖ ≤ r i * r j` for some `i ≠ j`, where `r i` is the radius of row
`i`. -/
def brauerSet (A : Matrix n n ℂ) : Set ℂ :=
  {z | ∃ i j, i ≠ j ∧ ‖z - A i i‖ * ‖z - A j j‖ ≤
    (∑ k ∈ univ.erase i, ‖A i k‖) * ∑ k ∈ univ.erase j, ‖A j k‖}

/-- 1.1 Brauer's theorem: if `n` has at least two elements, every eigenvalue of `A` lies in the
union of its ovals of Cassini. -/
theorem spectrum_subset_brauerSet [Nontrivial n] (A : Matrix n n ℂ) :
    spectrum ℂ A ⊆ brauerSet A := by
  sorry

/-- 1.2 Ostrowski's theorem: for `0 ≤ α ≤ 1`, every eigenvalue `μ` of `A` satisfies
`‖μ - A i i‖ ≤ R i ^ α * C i ^ (1 - α)` for some `i`, with `R i` and `C i` the radius of row `i`
and of column `i`. -/
theorem exists_norm_sub_diag_le_rpow_mul_rpow (A : Matrix n n ℂ) {α : ℝ} (hα₀ : 0 ≤ α)
    (hα₁ : α ≤ 1) {μ : ℂ} (hμ : μ ∈ spectrum ℂ A) :
    ∃ i, ‖μ - A i i‖ ≤
      (∑ k ∈ univ.erase i, ‖A i k‖) ^ α * (∑ k ∈ univ.erase i, ‖A k i‖) ^ (1 - α) := by
  sorry

/-- 1.3 If `n` has at least two elements, the union of the ovals of Cassini of `A` is exactly
the set of eigenvalues of the matrices with the diagonal of `A` and row radii at most those of
`A`. -/
theorem setOf_mem_spectrum_rowRadius_le_eq_brauerSet [Nontrivial n] (A : Matrix n n ℂ) :
    {z | ∃ B : Matrix n n ℂ, (∀ i, B i i = A i i) ∧
      (∀ i, ∑ k ∈ univ.erase i, ‖B i k‖ ≤ ∑ k ∈ univ.erase i, ‖A i k‖) ∧
      z ∈ spectrum ℂ B} = brauerSet A := by
  sorry

/-- 1.4 If `n` has at least three elements, the union of the ovals of Cassini of `A` is exactly
the set of eigenvalues of the matrices with the diagonal and the row radii of `A`. -/
theorem setOf_mem_spectrum_rowRadius_eq_eq_brauerSet (A : Matrix n n ℂ)
    (hn : 3 ≤ Fintype.card n) :
    {z | ∃ B : Matrix n n ℂ, (∀ i, B i i = A i i) ∧
      (∀ i, ∑ k ∈ univ.erase i, ‖B i k‖ = ∑ k ∈ univ.erase i, ‖A i k‖) ∧
      z ∈ spectrum ℂ B} = brauerSet A := by
  sorry

/-! ## Layer 2: Brualdi's lemniscates -/

/-- 2.1 `A` is weakly irreducible: every index lies on a circuit of the directed graph of `A`,
that is, in the support of a cyclic permutation `c` with `A j (c j) ≠ 0` on its support. -/
def IsWeaklyIrreducible (A : Matrix n n ℂ) : Prop :=
  ∀ i, ∃ c : Equiv.Perm n, c.IsCycle ∧ i ∈ c.support ∧ ∀ j ∈ c.support, A j (c j) ≠ 0

/-- 2.1 The Brualdi set of `A`: the union, over the circuits of the directed graph of `A`
(cyclic permutations `c` with `A i (c i) ≠ 0` on their support), of the lemniscate regions
`∏ ‖z - A i i‖ ≤ ∏ r i`, both products over the support of `c`. -/
def brualdiSet (A : Matrix n n ℂ) : Set ℂ :=
  {z | ∃ c : Equiv.Perm n, c.IsCycle ∧ (∀ i ∈ c.support, A i (c i) ≠ 0) ∧
    ∏ i ∈ c.support, ‖z - A i i‖ ≤ ∏ i ∈ c.support, ∑ k ∈ univ.erase i, ‖A i k‖}

/-- 2.1 Brualdi's theorem: every eigenvalue of a weakly irreducible matrix lies in its Brualdi
set. -/
theorem spectrum_subset_brualdiSet {A : Matrix n n ℂ} (hA : IsWeaklyIrreducible A) :
    spectrum ℂ A ⊆ brualdiSet A := by
  sorry

/-- 2.2 The Brualdi set lies in the union of the ovals of Cassini. -/
theorem brualdiSet_subset_brauerSet (A : Matrix n n ℂ) : brualdiSet A ⊆ brauerSet A := by
  sorry

/-! ## Layer 3: the minimal Geršgorin set -/

/-- 3.1 The minimal Geršgorin set of `A`: the intersection, over all vectors `x` with positive
entries, of the union of the discs with centres `A i i` and radii
`(∑ j ≠ i, ‖A i j‖ * x j) / x i` (the Geršgorin discs of `X⁻¹ A X`, `X = diag x`). -/
noncomputable def minimalGersgorinSet (A : Matrix n n ℂ) : Set ℂ :=
  ⋂ x ∈ {x : n → ℝ | ∀ i, 0 < x i},
    ⋃ i, Metric.closedBall (A i i) ((∑ j ∈ univ.erase i, ‖A i j‖ * x j) / x i)

/-- 3.1 Varga's criterion: for nonempty `n` and any `c` with `‖z - A i i‖ ≤ c` for all `i`,
`z` lies in the minimal Geršgorin set exactly when `c` is at most the spectral radius of the
nonnegative matrix with diagonal `c - ‖z - A i i‖` and off-diagonal entries `‖A i j‖`. -/
theorem mem_minimalGersgorinSet_iff [Nonempty n] (A : Matrix n n ℂ) (z : ℂ) {c : ℝ}
    (hc : ∀ i, ‖z - A i i‖ ≤ c) :
    z ∈ minimalGersgorinSet A ↔ ENNReal.ofReal c ≤
      spectralRadius ℂ ((Matrix.of fun i j => if i = j then c - ‖z - A i i‖ else ‖A i j‖).map
        ((↑) : ℝ → ℂ)) := by
  sorry

/-- 3.2 The minimal Geršgorin set of `A` is the set of eigenvalues of the matrices with the
diagonal of `A` and off-diagonal entries of modulus at most those of `A`. -/
theorem minimalGersgorinSet_eq_setOf_mem_spectrum (A : Matrix n n ℂ) :
    minimalGersgorinSet A = {z | ∃ B : Matrix n n ℂ, (∀ i, B i i = A i i) ∧
      (∀ i j, i ≠ j → ‖B i j‖ ≤ ‖A i j‖) ∧ z ∈ spectrum ℂ B} := by
  sorry

/-- 3.3 Every boundary point of the minimal Geršgorin set of `A` is an eigenvalue of a matrix
with the diagonal of `A` and off-diagonal entries of the same moduli as those of `A`. -/
theorem frontier_minimalGersgorinSet_subset (A : Matrix n n ℂ) :
    frontier (minimalGersgorinSet A) ⊆ {z | ∃ B : Matrix n n ℂ, (∀ i, B i i = A i i) ∧
      (∀ i j, i ≠ j → ‖B i j‖ = ‖A i j‖) ∧ z ∈ spectrum ℂ B} := by
  sorry

/-- 3.4 The minimal Geršgorin set of a weakly irreducible matrix lies in its Brualdi set. -/
theorem minimalGersgorinSet_subset_brualdiSet {A : Matrix n n ℂ}
    (hA : IsWeaklyIrreducible A) : minimalGersgorinSet A ⊆ brualdiSet A := by
  sorry

/-- 3.5 For an entrywise nonnegative real matrix `A` on a nonempty index type with spectral
radius `r ≥ 0`, the point `r` lies on the boundary of the minimal Geršgorin set of `A`. -/
theorem ofReal_mem_frontier_minimalGersgorinSet [Nonempty n] {A : Matrix n n ℝ}
    (hA : ∀ i j, 0 ≤ A i j) {r : ℝ} (hr : 0 ≤ r)
    (hρ : spectralRadius ℂ (A.map ((↑) : ℝ → ℂ)) = ENNReal.ofReal r) :
    (r : ℂ) ∈ frontier (minimalGersgorinSet (A.map ((↑) : ℝ → ℂ))) := by
  sorry

end TauCetiRoadmap.BrauerOvalsAndMinimalGersgorinSets
