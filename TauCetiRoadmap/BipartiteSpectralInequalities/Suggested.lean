import Mathlib

/-!
# Spectral inequalities from the colour sign of a bipartite graph: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need, which have real bodies. The README's API lists and Checks are not restated.

`G` is a simple graph on a finite vertex type `V` and `c : G.Coloring Bool` a proper 2-colouring.
The colour sign `signMatrix c R` is the diagonal matrix with entry `1` at a vertex of colour `true`
and `-1` at a vertex of colour `false`. For scalars `a b` the matrix of the roadmap is
`a • signMatrix c R + b • G.adjMatrix R`. Real spectra are Mathlib's `spectrum ℝ`.
-/

noncomputable section

open Matrix

namespace TauCetiRoadmap.BipartiteSpectralInequalities

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]

/-! ## Layer 1: The colour sign -/

/-- 1.1 The colour sign of a 2-colouring: `1` on colour `true`, `-1` on colour `false`. -/
def signMatrix (c : G.Coloring Bool) (R : Type*) [Zero R] [One R] [Neg R] : Matrix V V R :=
  Matrix.diagonal fun v => if c v then 1 else -1

/-- 1.1 The colour sign is an involution. -/
theorem signMatrix_mul_self (c : G.Coloring Bool) (R : Type*) [Ring R] :
    signMatrix c R * signMatrix c R = 1 := by
  sorry

/-- 1.1 The colour sign anticommutes with the adjacency matrix. -/
theorem signMatrix_mul_adjMatrix (c : G.Coloring Bool) (R : Type*) [Ring R] :
    signMatrix c R * G.adjMatrix R = -(G.adjMatrix R * signMatrix c R) := by
  sorry

/-- 1.2 The square of a sum of two anticommuting elements of a ring. -/
theorem add_mul_self_of_mul_add_mul_eq_zero {R : Type*} [NonUnitalNonAssocRing R] {x y : R}
    (h : x * y + y * x = 0) : (x + y) * (x + y) = x * x + y * y := by
  sorry

/-- 1.2 The square of `a • S + b • A`. -/
theorem smul_signMatrix_add_smul_adjMatrix_mul_self (c : G.Coloring Bool) {R : Type*}
    [CommRing R] (a b : R) :
    (a • signMatrix c R + b • G.adjMatrix R) * (a • signMatrix c R + b • G.adjMatrix R) =
      a ^ 2 • (1 : Matrix V V R) + b ^ 2 • (G.adjMatrix R * G.adjMatrix R) := by
  sorry

/-! ## Layer 2: The spectrum of `a • S + b • A` -/

/-- 2.1 The squares of the eigenvalues of `a • S + b • A` are the numbers `a² + b² λ²`, with `λ`
an eigenvalue of `A`. -/
theorem sq_image_spectrum (c : G.Coloring Bool) (a b : ℝ) :
    (fun μ : ℝ => μ ^ 2) '' spectrum ℝ (a • signMatrix c ℝ + b • G.adjMatrix ℝ) =
      (fun l : ℝ => a ^ 2 + b ^ 2 * l ^ 2) '' spectrum ℝ (G.adjMatrix ℝ) := by
  sorry

/-- 2.2 The pairing: `μ • S - a • 1` carries the `μ`-eigenvectors of `a • S + b • A` to
`-μ`-eigenvectors, over any commutative ring. -/
theorem mulVec_pair_eq_neg_smul (c : G.Coloring Bool) {R : Type*} [CommRing R] (a b μ : R)
    {v : V → R} (hv : (a • signMatrix c R + b • G.adjMatrix R) *ᵥ v = μ • v) :
    (a • signMatrix c R + b • G.adjMatrix R) *ᵥ ((μ • signMatrix c R - a • 1) *ᵥ v) =
      (-μ) • ((μ • signMatrix c R - a • 1) *ᵥ v) := by
  sorry

/-- 2.2 Off `μ² = a²` the eigenvalues `μ` and `-μ` of `a • S + b • A` have the same
multiplicity. -/
theorem rootMultiplicity_neg (c : G.Coloring Bool) (a b : ℝ) {μ : ℝ} (hμ : μ ^ 2 ≠ a ^ 2) :
    (a • signMatrix c ℝ + b • G.adjMatrix ℝ).charpoly.rootMultiplicity (-μ) =
      (a • signMatrix c ℝ + b • G.adjMatrix ℝ).charpoly.rootMultiplicity μ := by
  sorry

/-- 2.3 The lower bound: every eigenvalue of `a • S + b • A` has absolute value at least `|a|`. -/
theorem sq_le_sq_of_mem_spectrum (c : G.Coloring Bool) (a b : ℝ) {μ : ℝ}
    (hμ : μ ∈ spectrum ℝ (a • signMatrix c ℝ + b • G.adjMatrix ℝ)) : a ^ 2 ≤ μ ^ 2 := by
  sorry

/-- 2.3 The upper bound from a bound on the adjacency eigenvalues. -/
theorem sq_le_of_mem_spectrum (c : G.Coloring Bool) (a b : ℝ) {r : ℝ}
    (hr : ∀ l ∈ spectrum ℝ (G.adjMatrix ℝ), |l| ≤ r) {μ : ℝ}
    (hμ : μ ∈ spectrum ℝ (a • signMatrix c ℝ + b • G.adjMatrix ℝ)) :
    μ ^ 2 ≤ a ^ 2 + b ^ 2 * r ^ 2 := by
  sorry

/-- 2.3 The case of equality in the lower bound. -/
theorem exists_sq_eq_sq_iff (c : G.Coloring Bool) (a b : ℝ) :
    (∃ μ ∈ spectrum ℝ (a • signMatrix c ℝ + b • G.adjMatrix ℝ), μ ^ 2 = a ^ 2) ↔
      (b = 0 ∧ Nonempty V) ∨ (0 : ℝ) ∈ spectrum ℝ (G.adjMatrix ℝ) := by
  sorry

/-! ## Layer 3: Paths and box products -/

open SimpleGraph in
/-- 3.1 On a path with an odd number of vertices the lower bound is attained. -/
theorem isLeast_sq_pathGraph_of_odd {n : ℕ} (hn : Odd n) (a b : ℝ) :
    IsLeast ((fun μ : ℝ => μ ^ 2) ''
      spectrum ℝ (a • signMatrix (pathGraph.bicoloring n) ℝ + b • (pathGraph n).adjMatrix ℝ))
      (a ^ 2) := by
  sorry

open SimpleGraph Real in
/-- 3.1 On a path with an even, positive number of vertices the smallest square is
`a² + 4 b² sin² (π / (2 (n + 1)))`. -/
theorem isLeast_sq_pathGraph_of_even {n : ℕ} (hn : Even n) (h0 : n ≠ 0) (a b : ℝ) :
    IsLeast ((fun μ : ℝ => μ ^ 2) ''
      spectrum ℝ (a • signMatrix (pathGraph.bicoloring n) ℝ + b • (pathGraph n).adjMatrix ℝ))
      (a ^ 2 + 4 * b ^ 2 * sin (π / (2 * (n + 1))) ^ 2) := by
  sorry

variable {W : Type*} [Fintype W] [DecidableEq W] {H : SimpleGraph W} [DecidableRel H.Adj]

/-- 3.2 The product 2-colouring of a box product: a pair has colour `true` when its two colours
agree. -/
def boxProdColoring (c : G.Coloring Bool) (d : H.Coloring Bool) : (G □ H).Coloring Bool :=
  SimpleGraph.Coloring.mk (fun p => c p.1 == d p.2) <| by
    intro p q h
    rcases h with ⟨h, he⟩ | ⟨h, he⟩
    · have hc := c.valid h
      rw [he]
      revert hc
      cases c p.1 <;> cases c q.1 <;> cases d q.2 <;> decide
    · have hd := d.valid h
      rw [he]
      revert hd
      cases d p.2 <;> cases d q.2 <;> cases c q.1 <;> decide

/-- 3.2 The colour sign of the product colouring is the Kronecker product of the colour signs. -/
theorem signMatrix_boxProdColoring (c : G.Coloring Bool) (d : H.Coloring Bool) (R : Type*)
    [Ring R] : signMatrix (boxProdColoring c d) R =
      Matrix.kronecker (signMatrix c R) (signMatrix d R) := by
  sorry

/-- 3.2 If both factors have the eigenvalue `0`, so does the box product. -/
theorem zero_mem_spectrum_adjMatrix_boxProd [DecidableRel (G □ H).Adj]
    (hG : (0 : ℝ) ∈ spectrum ℝ (G.adjMatrix ℝ)) (hH : (0 : ℝ) ∈ spectrum ℝ (H.adjMatrix ℝ)) :
    (0 : ℝ) ∈ spectrum ℝ ((G □ H).adjMatrix ℝ) := by
  sorry

end TauCetiRoadmap.BipartiteSpectralInequalities
