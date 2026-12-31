module

public import Mathlib
public import TauCeti.Analysis.Normed.Ring.StableSequence
public import TauCeti.Analysis.Semigroups.BoundedGenerator.Basic

/-!
# Finite difference stability and the method of lines: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs and the
definitions they need. These are suggested forms; the README's other headlines are targets of the
same standing, stated in prose.

Conventions (README, Conventions). Operators on a finite-dimensional complex normed space `E` are
`E →L[ℂ] E` with the operator norm; a complex matrix `A` acts on `EuclideanSpace ℂ (Fin n)` through
`Matrix.toEuclideanCLM`, whose operator norm is the spectral norm, and on `WithLp p (Fin n → ℂ)`
through `Matrix.toLpLin p p`. Real matrices that are measured carry Mathlib's scoped
`Matrix.Norms.L2Operator` norm. The inverse of an operator is `Ring.inverse`, `0` at a non-unit,
and every statement that uses it says what makes it genuine or what happens otherwise. Spectral
radii are Mathlib's `spectralRadius ℂ` in `ℝ≥0∞`. Kreiss constants and power bounds take values
in `ℝ≥0∞`. Grid functions on the unit square are `ℕ → ℕ → ℝ` indexed by `(i, j)` for the point
`(i/N, j/N)`, and only the values with `i, j ≤ N` enter; grid functions on the line are `ℤ → ℂ` or
`ℤ → ℝ`. Vectors and matrices are ordered entrywise by the Pi order; strict positivity of a matrix
is stated entry by entry. Smooth test functions are `ContDiff ℝ ∞`; Mathlib's `ContDiff ℝ ⊤` means
analytic and is not used. Periodic grid functions `ZMod N → ℂ` belong to
LaxEquivalenceAndFiniteDifferenceSchemes and are not used here. The spectral radius of a real
matrix `A` is that of `A.map (algebraMap ℝ ℂ)`, and an inverse is made genuine by `IsUnit A` or
`A.det ≠ 0` (MatrixFactorizationsAndSparseElimination, Conventions).

`stencilSymbol` is a verbatim copy of the definition of LaxEquivalenceAndFiniteDifferenceSchemes
§2.1, and `IsIrreduciblyDiagDominant` of RegularSplittingsAndMMatrices §3.1; the docstrings of the
copies name their owners.

The declarations `fivePointLaplacian_add` and `isLocalScheme_id` are proved
Checks; everything else is a `sorry` target. The `#check` lines at the end pin the Mathlib and
Tau Ceti declarations that the README names.
-/

@[expose] public section

noncomputable section

open Matrix Filter Topology Set
open scoped NNReal ENNReal ContDiff InnerProductSpace

namespace TauCetiRoadmap.FiniteDifferenceStabilityAndMethodOfLines

/-! ## Layer 1: discrete Laplacians, M-matrices and the five-point scheme -/

/-! ### 1.1 Tridiagonal Toeplitz matrices -/

/-- 1.1 The symmetric tridiagonal Toeplitz matrix of order `n` with diagonal `a` and
off-diagonal `b`. -/
def tridiagonalToeplitz (n : ℕ) (a b : ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  fun i j => if i = j then a else if i.val + 1 = j.val ∨ j.val + 1 = i.val then b else 0

/-- 1.1 The discrete sine vector of frequency `j + 1` on `n` interior points:
`ℓ ↦ sin (π (j + 1) (ℓ + 1) / (n + 1))`. -/
def sineVector (n : ℕ) (j : Fin n) : Fin n → ℝ :=
  fun l => Real.sin (Real.pi * ((j : ℝ) + 1) * ((l : ℝ) + 1) / (n + 1))

/-- 1.1 The sine vectors are eigenvectors of every symmetric tridiagonal Toeplitz matrix. -/
theorem tridiagonalToeplitz_mulVec_sineVector (n : ℕ) (a b : ℝ) (j : Fin n) :
    sineVector n j ≠ 0 ∧
      tridiagonalToeplitz n a b *ᵥ sineVector n j =
        (a + 2 * b * Real.cos (Real.pi * ((j : ℝ) + 1) / (n + 1))) • sineVector n j := by
  sorry

/-- 1.1 The sine vectors are pairwise orthogonal, with squared norm `(n + 1) / 2`. -/
theorem sineVector_dotProduct (n : ℕ) (j k : Fin n) :
    sineVector n j ⬝ᵥ sineVector n k = if j = k then ((n : ℝ) + 1) / 2 else 0 := by
  sorry

/-! ### 1.2 The five-point matrix -/

/-- 1.2 The matrix of `-Δ_h` on the `(N - 1)²` interior points of the unit square with mesh
`h = 1/N` and zero boundary values: `N² (T ⊗ 1 + 1 ⊗ T)` with `T = tridiag(-1, 2, -1)`. -/
def fivePointMatrix (N : ℕ) : Matrix (Fin (N - 1) × Fin (N - 1)) (Fin (N - 1) × Fin (N - 1)) ℝ :=
  ((N : ℝ) ^ 2) • (kronecker (tridiagonalToeplitz (N - 1) 2 (-1)) 1 +
    kronecker 1 (tridiagonalToeplitz (N - 1) 2 (-1)))

/-- 1.2 The grid sine product `2h sin (jπx) sin (kπy)` at the interior points, indexed from `0`. -/
def gridSine (N : ℕ) (jk : Fin (N - 1) × Fin (N - 1)) : Fin (N - 1) × Fin (N - 1) → ℝ :=
  fun pq => 2 / N * Real.sin (Real.pi * ((jk.1 : ℝ) + 1) * ((pq.1 : ℝ) + 1) / N) *
    Real.sin (Real.pi * ((jk.2 : ℝ) + 1) * ((pq.2 : ℝ) + 1) / N)

/-- 1.2 The eigenpairs of the five-point matrix: the grid sines form an orthonormal eigenbasis with
eigenvalues `4h⁻² (sin² (jπh/2) + sin² (kπh/2))`. -/
theorem fivePointMatrix_mulVec_gridSine (N : ℕ) (jk : Fin (N - 1) × Fin (N - 1)) :
    fivePointMatrix N *ᵥ gridSine N jk =
        (4 * (N : ℝ) ^ 2 * (Real.sin (Real.pi * ((jk.1 : ℝ) + 1) / (2 * N)) ^ 2 +
          Real.sin (Real.pi * ((jk.2 : ℝ) + 1) / (2 * N)) ^ 2)) • gridSine N jk ∧
      ∀ jk', gridSine N jk ⬝ᵥ gridSine N jk' = if jk = jk' then 1 else 0 := by
  sorry

section L2

open scoped Matrix.Norms.L2Operator

/-- 1.2 For `N ≥ 2` the five-point matrix is positive definite, its spectral norm is
`8h⁻² cos² (πh/2)`, the spectral norm of its inverse is `h²/(8 sin² (πh/2))`, and its spectral
condition number is `cot² (πh/2)`. -/
theorem fivePointMatrix_posDef_and_norm (N : ℕ) (hN : 2 ≤ N) :
    (fivePointMatrix N).PosDef ∧
      ‖fivePointMatrix N‖ = 8 * (N : ℝ) ^ 2 * Real.cos (Real.pi / (2 * N)) ^ 2 ∧
      ‖(fivePointMatrix N)⁻¹‖ = 1 / (8 * (N : ℝ) ^ 2 * Real.sin (Real.pi / (2 * N)) ^ 2) ∧
      TauCeti.conditionNumber (fivePointMatrix N) = Real.cot (Real.pi / (2 * N)) ^ 2 := by
  sorry

end L2

/-! ### 1.3 M-matrices from irreducible diagonal dominance -/

section Dominance

variable {ι K : Type*} [Fintype ι] [DecidableEq ι] [NormedField K]

/-- Verbatim copy of RegularSplittingsAndMMatrices §3.1, which owns it: `A` is irreducibly
diagonally dominant (by rows): the matrix of moduli `‖A i j‖` is irreducible, every row
satisfies `∑_(j ≠ i) ‖A i j‖ ≤ ‖A i i‖`, and some row satisfies it strictly. -/
def IsIrreduciblyDiagDominant (A : Matrix ι ι K) : Prop :=
  (Matrix.of fun i j => ‖A i j‖).IsIrreducible ∧
    (∀ i, ∑ j ∈ Finset.univ.erase i, ‖A i j‖ ≤ ‖A i i‖) ∧
    ∃ i, ∑ j ∈ Finset.univ.erase i, ‖A i j‖ < ‖A i i‖

end Dominance

/-- 1.3 A real matrix with positive diagonal and nonpositive off-diagonal entries that is
irreducibly diagonally dominant is a nonsingular M-matrix with an entrywise positive inverse. -/
theorem isUnit_and_inv_pos_of_isIrreduciblyDiagDominant {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A : Matrix ι ι ℝ} (hdiag : ∀ i, 0 < A i i) (hoff : ∀ i j, i ≠ j → A i j ≤ 0)
    (hA : IsIrreduciblyDiagDominant A) :
    IsUnit A ∧ ∀ i j, 0 < A⁻¹ i j := by
  sorry

/-- 1.3 For `N ≥ 2` the five-point matrix is symmetric with nonpositive off-diagonal entries,
irreducibly diagonally dominant, and a nonsingular M-matrix with an entrywise positive inverse. -/
theorem fivePointMatrix_isMMatrix (N : ℕ) (hN : 2 ≤ N) :
    (fivePointMatrix N).IsSymm ∧ (∀ p q, p ≠ q → fivePointMatrix N p q ≤ 0) ∧
      IsIrreduciblyDiagDominant (fivePointMatrix N) ∧ IsUnit (fivePointMatrix N) ∧
      ∀ p q, 0 < (fivePointMatrix N)⁻¹ p q := by
  sorry

/-! ### 1.4 Truncation error and the discrete maximum principle -/

/-- 1.4 The five-point difference quotient `Δ_h v` at `(i, j)` for the mesh `h = 1/N`. Natural
number subtraction makes `v (i - 1) j = v i j` at `i = 0`, so it is used at interior points only. -/
def fivePointLaplacian (N : ℕ) (v : ℕ → ℕ → ℝ) (i j : ℕ) : ℝ :=
  (N : ℝ) ^ 2 * (v (i + 1) j + v (i - 1) j + v i (j + 1) + v i (j - 1) - 4 * v i j)

/-- Check: `Δ_h` is additive. -/
theorem fivePointLaplacian_add (N : ℕ) (v w : ℕ → ℕ → ℝ) (i j : ℕ) :
    fivePointLaplacian N (v + w) i j = fivePointLaplacian N v i j + fivePointLaplacian N w i j := by
  simp only [fivePointLaplacian, Pi.add_apply]
  ring

/-- 1.4 The second difference quotient of a `C⁴` function differs from its second derivative by
at most `h² M / 12`, where `M` bounds the fourth derivative on `[x - h, x + h]`. -/
theorem abs_secondDifference_sub_le {f : ℝ → ℝ} {x h M : ℝ} (hh : 0 < h)
    (hf : ContDiffOn ℝ 4 f (Icc (x - h) (x + h)))
    (hM : ∀ y ∈ Icc (x - h) (x + h), |iteratedDerivWithin 4 f (Icc (x - h) (x + h)) y| ≤ M) :
    |(f (x + h) - 2 * f x + f (x - h)) / h ^ 2 -
        iteratedDerivWithin 2 f (Icc (x - h) (x + h)) x| ≤ h ^ 2 * M / 12 := by
  sorry

/-- 1.4 The truncation error of the five-point formula: if every horizontal and vertical line
section of `u` is `C⁴` on `[0, 1]` with fourth derivatives bounded by `Mx` and `My`, then at every
interior grid point `|Δ_h u - Δu| ≤ h² (Mx + My) / 12`. -/
theorem abs_fivePointLaplacian_sub_le {u : ℝ → ℝ → ℝ} {Mx My : ℝ} (N : ℕ)
    (hx : ∀ y ∈ Icc (0 : ℝ) 1, ContDiffOn ℝ 4 (fun x => u x y) (Icc 0 1) ∧
      ∀ x ∈ Icc (0 : ℝ) 1, |iteratedDerivWithin 4 (fun x => u x y) (Icc 0 1) x| ≤ Mx)
    (hy : ∀ x ∈ Icc (0 : ℝ) 1, ContDiffOn ℝ 4 (u x) (Icc 0 1) ∧
      ∀ y ∈ Icc (0 : ℝ) 1, |iteratedDerivWithin 4 (u x) (Icc 0 1) y| ≤ My)
    {i j : ℕ} (hi : 0 < i) (hiN : i < N) (hj : 0 < j) (hjN : j < N) :
    |fivePointLaplacian N (fun a b => u (a / N) (b / N)) i j -
        (iteratedDerivWithin 2 (fun x => u x (j / N)) (Icc 0 1) (i / N) +
          iteratedDerivWithin 2 (u (i / N)) (Icc 0 1) (j / N))| ≤
      (Mx + My) / (12 * (N : ℝ) ^ 2) := by
  sorry

/-- 1.4 The discrete maximum principle: if `Δ_h v ≥ 0` at the interior points and `v ≤ M` at the
boundary points of the grid, then `v ≤ M` at every grid point. -/
theorem le_of_fivePointLaplacian_nonneg (N : ℕ) (v : ℕ → ℕ → ℝ) (M : ℝ)
    (hsub : ∀ i j, 0 < i → i < N → 0 < j → j < N → 0 ≤ fivePointLaplacian N v i j)
    (hbdry : ∀ i j, i ≤ N → j ≤ N → (i = 0 ∨ i = N ∨ j = 0 ∨ j = N) → v i j ≤ M) :
    ∀ i j, i ≤ N → j ≤ N → v i j ≤ M := by
  sorry

/-! ### 1.5 The discrete Dirichlet problem and convergence -/

/-- 1.5 The discrete Dirichlet problem `-Δ_h U = f` at the interior points, `U = g` at the boundary
points, has a solution, and two solutions agree at every grid point. -/
theorem exists_fivePoint_solution (N : ℕ) (f g : ℕ → ℕ → ℝ) :
    (∃ U : ℕ → ℕ → ℝ, (∀ i j, 0 < i → i < N → 0 < j → j < N →
        -fivePointLaplacian N U i j = f i j) ∧
      ∀ i j, i ≤ N → j ≤ N → (i = 0 ∨ i = N ∨ j = 0 ∨ j = N) → U i j = g i j) ∧
    ∀ U V : ℕ → ℕ → ℝ,
      (∀ i j, 0 < i → i < N → 0 < j → j < N →
        fivePointLaplacian N U i j = fivePointLaplacian N V i j) →
      (∀ i j, i ≤ N → j ≤ N → (i = 0 ∨ i = N ∨ j = 0 ∨ j = N) → U i j = V i j) →
      ∀ i j, i ≤ N → j ≤ N → U i j = V i j := by
  sorry

/-- 1.5 Convergence of the five-point scheme: with the line hypotheses of
`abs_fivePointLaplacian_sub_le`, if `-Δ_h U = -Δu` at the interior points and `U = u` at the
boundary points, then `|u - U| ≤ h² (Mx + My) / 96` at every grid point, and the scaled Euclidean
norm `h (∑ |u - U|²)^(1/2)` of the interior error obeys the same bound. -/
theorem abs_sub_le_of_fivePoint {u : ℝ → ℝ → ℝ} {Mx My : ℝ} (N : ℕ) (hN : 0 < N)
    (hx : ∀ y ∈ Icc (0 : ℝ) 1, ContDiffOn ℝ 4 (fun x => u x y) (Icc 0 1) ∧
      ∀ x ∈ Icc (0 : ℝ) 1, |iteratedDerivWithin 4 (fun x => u x y) (Icc 0 1) x| ≤ Mx)
    (hy : ∀ x ∈ Icc (0 : ℝ) 1, ContDiffOn ℝ 4 (u x) (Icc 0 1) ∧
      ∀ y ∈ Icc (0 : ℝ) 1, |iteratedDerivWithin 4 (u x) (Icc 0 1) y| ≤ My)
    (U : ℕ → ℕ → ℝ)
    (hU : ∀ i j, 0 < i → i < N → 0 < j → j < N →
      fivePointLaplacian N U i j =
        iteratedDerivWithin 2 (fun x => u x (j / N)) (Icc 0 1) (i / N) +
          iteratedDerivWithin 2 (u (i / N)) (Icc 0 1) (j / N))
    (hbdry : ∀ i j, i ≤ N → j ≤ N → (i = 0 ∨ i = N ∨ j = 0 ∨ j = N) → U i j = u (i / N) (j / N)) :
    (∀ i j, i ≤ N → j ≤ N → |u (i / N) (j / N) - U i j| ≤ (Mx + My) / (96 * (N : ℝ) ^ 2)) ∧
      (1 / (N : ℝ)) * Real.sqrt (∑ i ∈ Finset.Ioo 0 N, ∑ j ∈ Finset.Ioo 0 N,
        (u (i / N) (j / N) - U i j) ^ 2) ≤ (Mx + My) / (96 * (N : ℝ) ^ 2) := by
  sorry

/-! ## Layer 2: pseudospectra -/

section Pseudospectra

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- 2.1 The open `ε`-pseudospectrum of `T`: for `ε > 0` the spectrum of `T`, together with the
points `z` with a unit vector `v` whose residual `‖z v - T v‖` is less than `ε`. On a
finite-dimensional space every spectral point is an eigenvalue, with residual `0` at a unit
eigenvector, so there the set is the residual set `{z | ∃ v : E, ‖v‖ = 1 ∧ ‖z • v - T v‖ < ε}`
alone, for every `ε`. -/
def pseudospectrum (T : E →L[ℂ] E) (ε : ℝ) : Set ℂ :=
  {z | 0 < ε ∧ z ∈ spectrum ℂ T ∨ ∃ v : E, ‖v‖ = 1 ∧ ‖z • v - T v‖ < ε}

variable [FiniteDimensional ℂ E]

/-- 2.1 The pseudospectrum is the union of the spectra of the perturbations of norm less than
`ε`. -/
theorem mem_pseudospectrum_iff_exists_mem_spectrum_add (T : E →L[ℂ] E) (ε : ℝ) (z : ℂ) :
    z ∈ pseudospectrum T ε ↔ ∃ Δ : E →L[ℂ] E, ‖Δ‖ < ε ∧ z ∈ spectrum ℂ (T + Δ) := by
  sorry

/-- 2.1 The resolvent description: for `ε > 0`, `z` is in the pseudospectrum iff it is an
eigenvalue or the resolvent norm exceeds `ε⁻¹`. -/
theorem mem_pseudospectrum_iff_resolvent (T : E →L[ℂ] E) {ε : ℝ} (hε : 0 < ε) (z : ℂ) :
    z ∈ pseudospectrum T ε ↔
      z ∈ spectrum ℂ T ∨ ε⁻¹ < ‖Ring.inverse (z • (1 : E →L[ℂ] E) - T)‖ := by
  sorry

/-- 2.2 Every pseudospectrum contains the `ε`-neighbourhood of the spectrum, in every norm. -/
theorem iUnion_ball_subset_pseudospectrum (T : E →L[ℂ] E) (ε : ℝ) :
    (⋃ μ ∈ spectrum ℂ T, Metric.ball μ ε) ⊆ pseudospectrum T ε := by
  sorry

/-- 2.3 For `ε > 0` on a nonzero space the pseudospectrum is nonempty, open and bounded. -/
theorem pseudospectrum_nonempty_isOpen_isBounded [Nontrivial E] (T : E →L[ℂ] E) {ε : ℝ}
    (hε : 0 < ε) :
    (pseudospectrum T ε).Nonempty ∧ IsOpen (pseudospectrum T ε) ∧
      Bornology.IsBounded (pseudospectrum T ε) := by
  sorry

/-- 2.3 Every connected component of the pseudospectrum contains an eigenvalue, so there are at
most `dim E` components. -/
theorem connectedComponentIn_pseudospectrum (T : E →L[ℂ] E) (ε : ℝ) :
    (∀ z ∈ pseudospectrum T ε,
      (connectedComponentIn (pseudospectrum T ε) z ∩ spectrum ℂ T).Nonempty) ∧
    (Set.range fun z : pseudospectrum T ε =>
      connectedComponentIn (pseudospectrum T ε) z).encard ≤ Module.finrank ℂ E := by
  sorry

end Pseudospectra

section PseudospectraMatrix

/-- 2.1 In the Euclidean norm, `z` is in the pseudospectrum of a matrix of order `n + 1` iff the
smallest singular value of `z - A` is less than `ε`. -/
theorem mem_pseudospectrum_toEuclideanCLM_iff {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ)
    (ε : ℝ) (z : ℂ) :
    z ∈ pseudospectrum (Matrix.toEuclideanCLM (𝕜 := ℂ) A) ε ↔
      (z • (1 : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) - A).toEuclideanLin.singularValues n < ε := by
  sorry

open scoped Matrix.Norms.L2Operator

/-- 2.2 The Bauer–Fike inclusion: if `A = V D V⁻¹` with `D` diagonal, the Euclidean
`ε`-pseudospectrum lies in the union of the discs of radius `ε κ₂(V)` about the `d i`. -/
theorem pseudospectrum_subset_iUnion_ball_conditionNumber {n : ℕ}
    {A V : Matrix (Fin n) (Fin n) ℂ} {d : Fin n → ℂ} (hV : IsUnit V)
    (hA : A = V * diagonal d * V⁻¹) (ε : ℝ) :
    pseudospectrum (Matrix.toEuclideanCLM (𝕜 := ℂ) A) ε ⊆
      ⋃ i, Metric.ball (d i) (ε * TauCeti.conditionNumber V) := by
  sorry

/-- 2.2 In the Euclidean norm the pseudospectra are the `ε`-neighbourhoods of the spectrum for
every `ε > 0` iff the matrix is normal. -/
theorem pseudospectrum_eq_iUnion_ball_iff_isStarNormal {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) :
    (∀ ε > 0, pseudospectrum (Matrix.toEuclideanCLM (𝕜 := ℂ) A) ε =
      ⋃ μ ∈ spectrum ℂ A, Metric.ball μ ε) ↔ IsStarNormal A := by
  sorry

end PseudospectraMatrix

/-! ## Layer 3: the Kreiss matrix theorem -/

section Kreiss

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

open scoped Classical in
/-- 3.1 The Kreiss constant of `T` for the unit disc: the supremum over `|z| > 1` of
`(|z| - 1) ‖(z - T)⁻¹‖`, in `ℝ≥0∞`, where a point of the spectrum contributes `⊤`. -/
def kreissConstant (T : E →L[ℂ] E) : ℝ≥0∞ :=
  ⨆ (z : ℂ) (_ : 1 < ‖z‖),
    if z ∈ spectrum ℂ T then ⊤
    else ENNReal.ofReal ((‖z‖ - 1) * ‖Ring.inverse (z • (1 : E →L[ℂ] E) - T)‖)

/-- 3.1 The power bound `sup_k ‖T^k‖`, in `ℝ≥0∞`. -/
def powerBound (T : E →L[ℂ] E) : ℝ≥0∞ :=
  ⨆ k : ℕ, (‖T ^ k‖₊ : ℝ≥0∞)

open scoped Classical in
/-- 3.4 The Kreiss constant of `T` for the left half-plane: the supremum over `Re z > 0` of
`Re z ‖(z - T)⁻¹‖`, in `ℝ≥0∞`, where a point of the spectrum contributes `⊤`. -/
def halfPlaneKreissConstant (T : E →L[ℂ] E) : ℝ≥0∞ :=
  ⨆ (z : ℂ) (_ : 0 < z.re),
    if z ∈ spectrum ℂ T then ⊤
    else ENNReal.ofReal (z.re * ‖Ring.inverse (z • (1 : E →L[ℂ] E) - T)‖)

/-- 3.1 The easy half of the Kreiss matrix theorem: the Kreiss constant is at most the power
bound. -/
theorem kreissConstant_le_powerBound [FiniteDimensional ℂ E] (T : E →L[ℂ] E) :
    kreissConstant T ≤ powerBound T := by
  sorry

/-- 3.1 Power-bounded operators: the powers are bounded iff the spectrum lies in the closed unit
disc and every eigenvalue on the unit circle is semisimple. -/
theorem exists_forall_norm_pow_le_iff_spectrum [FiniteDimensional ℂ E] (T : E →L[ℂ] E) :
    (∃ C : ℝ, ∀ k : ℕ, ‖T ^ k‖ ≤ C) ↔
      (∀ z ∈ spectrum ℂ T, ‖z‖ ≤ 1) ∧
        ∀ z ∈ spectrum ℂ T, ‖z‖ = 1 →
          Module.End.maxGenEigenspace (T : E →ₗ[ℂ] E) z =
            Module.End.eigenspace (T : E →ₗ[ℂ] E) z := by
  sorry

/-- 3.2 Spijker's lemma: the image of the unit circle under a rational function of order `N`
has arc length at most `2πN` times the maximum modulus of the function on the circle. -/
theorem integral_norm_deriv_rational_le (p q : Polynomial ℂ) {N : ℕ} (hp : p.natDegree ≤ N)
    (hq : q.natDegree ≤ N) (hq0 : ∀ θ : ℝ, q.eval (Complex.exp (θ * Complex.I)) ≠ 0) {M : ℝ}
    (hM : ∀ θ : ℝ,
      ‖p.eval (Complex.exp (θ * Complex.I)) / q.eval (Complex.exp (θ * Complex.I))‖ ≤ M) :
    ∫ θ in (0 : ℝ)..(2 * Real.pi),
        ‖deriv (fun s : ℝ => p.eval (Complex.exp (s * Complex.I)) /
          q.eval (Complex.exp (s * Complex.I))) θ‖ ≤ 2 * Real.pi * N * M := by
  sorry

/-- 3.3 The Kreiss matrix theorem with Spijker's constant: in any norm on a space of dimension
`N`, the power bound is at most `e N` times the Kreiss constant. -/
theorem powerBound_le_exp_one_mul_finrank_mul_kreissConstant [FiniteDimensional ℂ E]
    (T : E →L[ℂ] E) :
    powerBound T ≤ ENNReal.ofReal (Real.exp 1) * Module.finrank ℂ E * kreissConstant T := by
  sorry

/-- 3.4 The Kreiss matrix theorem for exponentials: the half-plane Kreiss constant is at most
`sup_{t ≥ 0} ‖exp (tT)‖`, which is at most `e N` times it. -/
theorem halfPlaneKreissConstant_le_and_le [FiniteDimensional ℂ E] (T : E →L[ℂ] E) :
    halfPlaneKreissConstant T ≤ ⨆ t : ℝ≥0, (‖NormedSpace.exp ((t : ℂ) • T)‖₊ : ℝ≥0∞) ∧
      (⨆ t : ℝ≥0, (‖NormedSpace.exp ((t : ℂ) • T)‖₊ : ℝ≥0∞)) ≤
        ENNReal.ofReal (Real.exp 1) * Module.finrank ℂ E * halfPlaneKreissConstant T := by
  sorry

end Kreiss

/-! ## Layer 4: logarithmic norms -/

section LogNorm

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- 4.1 The logarithmic norm of `T`: the infimum over `τ > 0` of `(‖1 + τ T‖ - 1) / τ`, which is
the limit of the quotient as `τ ↓ 0` on a nonzero space (`tendsto_logNorm`). -/
def logNorm (T : E →L[ℂ] E) : ℝ :=
  ⨅ τ : Set.Ioi (0 : ℝ), (‖1 + ((τ : ℝ) : ℂ) • T‖ - 1) / τ

/-- 4.1 On a nonzero space the difference quotient is monotone in `τ > 0`, tends to the
logarithmic norm as `τ ↓ 0`, and `-‖T‖ ≤ μ(T) ≤ ‖T‖`. -/
theorem tendsto_logNorm [Nontrivial E] (T : E →L[ℂ] E) :
    MonotoneOn (fun τ : ℝ => (‖1 + (τ : ℂ) • T‖ - 1) / τ) (Ioi 0) ∧
      Tendsto (fun τ : ℝ => (‖1 + (τ : ℂ) • T‖ - 1) / τ) (𝓝[>] 0) (𝓝 (logNorm T)) ∧
      -‖T‖ ≤ logNorm T ∧ logNorm T ≤ ‖T‖ := by
  sorry

/-- 4.1 `μ(s + t T) = s + t μ(T)` for real `s` and `t ≥ 0`. -/
theorem logNorm_smul_one_add_smul [Nontrivial E] (T : E →L[ℂ] E) (s : ℝ) {t : ℝ} (ht : 0 ≤ t) :
    logNorm ((s : ℂ) • (1 : E →L[ℂ] E) + (t : ℂ) • T) = s + t * logNorm T := by
  sorry

/-- 4.1 Subadditivity of the logarithmic norm. -/
theorem logNorm_add_le [Nontrivial E] (S T : E →L[ℂ] E) :
    logNorm (S + T) ≤ logNorm S + logNorm T := by
  sorry

/-- 4.1 The logarithmic norm is `1`-Lipschitz for the operator norm. -/
theorem abs_logNorm_sub_le [Nontrivial E] (S T : E →L[ℂ] E) :
    |logNorm S - logNorm T| ≤ ‖S - T‖ := by
  sorry

/-- 4.1 The lower bound `‖T v‖ ≥ -μ(T) ‖v‖`. -/
theorem neg_logNorm_mul_norm_le [Nontrivial E] (T : E →L[ℂ] E) (v : E) :
    -logNorm T * ‖v‖ ≤ ‖T v‖ := by
  sorry

/-- 4.1 The spectral abscissa is at most the logarithmic norm. -/
theorem re_le_logNorm_of_mem_spectrum [Nontrivial E] [FiniteDimensional ℂ E] (T : E →L[ℂ] E)
    {z : ℂ} (hz : z ∈ spectrum ℂ T) : z.re ≤ logNorm T := by
  sorry

/-- 4.2 On a nonzero Banach space, `μ(T) ≤ w` iff `‖exp (tT)‖ ≤ e^{tw}` for every `t ≥ 0`. -/
theorem logNorm_le_iff_norm_exp_le [Nontrivial E] [CompleteSpace E] (T : E →L[ℂ] E) (w : ℝ) :
    logNorm T ≤ w ↔ ∀ t : ℝ, 0 ≤ t → ‖NormedSpace.exp ((t : ℂ) • T)‖ ≤ Real.exp (t * w) := by
  sorry

/-- 4.2 On a nonzero Banach space, `μ(T) ≤ w` iff for every `τ > 0` with `τ w < 1` the operator
`1 - τ T` is invertible with `‖(1 - τ T)⁻¹‖ ≤ 1 / (1 - τ w)`. -/
theorem logNorm_le_iff_norm_resolvent_le [Nontrivial E] [CompleteSpace E] (T : E →L[ℂ] E)
    (w : ℝ) :
    logNorm T ≤ w ↔ ∀ τ : ℝ, 0 < τ → τ * w < 1 →
      IsUnit (1 - (τ : ℂ) • T) ∧ ‖Ring.inverse (1 - (τ : ℂ) • T)‖ ≤ 1 / (1 - τ * w) := by
  sorry

end LogNorm

section LogNormMatrix

variable {n : ℕ}

/-- 4.3 The Euclidean logarithmic norm is the largest eigenvalue of the Hermitian part
`(A + Aᴴ)/2`, and the largest real part of a Rayleigh quotient. -/
theorem logNorm_toEuclideanCLM (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) :
    IsGreatest (Set.range fun i => (isHermitian_add_transpose_self A).eigenvalues₀ i / 2)
        (logNorm (Matrix.toEuclideanCLM (𝕜 := ℂ) A)) ∧
      IsGreatest {r : ℝ | ∃ v : EuclideanSpace ℂ (Fin (n + 1)), ‖v‖ = 1 ∧
          r = (⟪v, Matrix.toEuclideanCLM (𝕜 := ℂ) A v⟫_ℂ).re}
        (logNorm (Matrix.toEuclideanCLM (𝕜 := ℂ) A)) := by
  sorry

/-- 4.3 The logarithmic norm for the maximum norm is the largest row value
`Re a_ii + ∑_(j ≠ i) |a_ij|`. -/
theorem logNorm_toLpLin_top (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) :
    IsGreatest (Set.range fun i => (A i i).re + ∑ j ∈ Finset.univ.erase i, ‖A i j‖)
      (logNorm (LinearMap.toContinuousLinearMap (Matrix.toLpLin ⊤ ⊤ A))) := by
  sorry

/-- 4.3 The logarithmic norm for the `ℓ¹` norm is the largest column value
`Re a_jj + ∑_(i ≠ j) |a_ij|`. -/
theorem logNorm_toLpLin_one (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ) :
    IsGreatest (Set.range fun j => (A j j).re + ∑ i ∈ Finset.univ.erase j, ‖A i j‖)
      (logNorm (LinearMap.toContinuousLinearMap (Matrix.toLpLin 1 1 A))) := by
  sorry

end LogNormMatrix

/-! ## Layer 5: Fourier and normal-matrix stability -/

section Normal

open scoped Matrix.Norms.L2Operator

variable {n : ℕ}

/-- 5.1 For a normal matrix of order `n + 1` the spectral norm of every power is the power of the
spectral radius (at order `0`, `‖B⁰‖ = 0` while `ρ(B)⁰ = 1`). -/
theorem nnnorm_pow_eq_spectralRadius_pow {B : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ} [IsStarNormal B]
    (k : ℕ) :
    (‖B ^ k‖₊ : ℝ≥0∞) = spectralRadius ℂ B ^ k := by
  sorry

/-- 5.1 The von Neumann condition is sufficient for normal step matrices: if
`ρ(B) ≤ 1 + K τ` with `K ≥ 0`, then `‖Bᵏ‖ ≤ e^{K T}` whenever `k τ ≤ T`. -/
theorem norm_pow_le_exp_of_spectralRadius_le {B : Matrix (Fin n) (Fin n) ℂ} [IsStarNormal B]
    {K τ T : ℝ} (hK : 0 ≤ K) (hτ : 0 ≤ τ)
    (hρ : spectralRadius ℂ B ≤ ENNReal.ofReal (1 + K * τ)) {k : ℕ} (hk : k * τ ≤ T) :
    ‖B ^ k‖ ≤ Real.exp (K * T) := by
  sorry

/-- 5.1 Semi-discrete form: for a normal matrix whose eigenvalues have real part at most `η`,
`‖exp (tP)‖ ≤ e^{ηt}` for `t ≥ 0`. -/
theorem norm_exp_le_of_isStarNormal {P : Matrix (Fin n) (Fin n) ℂ} [IsStarNormal P] {η : ℝ}
    (hη : ∀ z ∈ spectrum ℂ P, z.re ≤ η) {t : ℝ} (ht : 0 ≤ t) :
    ‖NormedSpace.exp ((t : ℂ) • P)‖ ≤ Real.exp (η * t) := by
  sorry

/-- 5.3 The θ-method for the Dirichlet heat equation: with `A = (d/h²) tridiag(1, -2, 1)`, the
matrix `1 - θτA` is invertible and every power of the step matrix
`(1 - θτA)⁻¹ (1 + (1 - θ)τA)` has spectral norm at most `1`, if `θ ≥ 1/2`, or if `θ < 1/2` and
`dτ(2 - 4θ) ≤ h²`. -/
theorem norm_thetaStep_pow_le_one (m : ℕ) {d h τ θ : ℝ} (hd : 0 ≤ d) (hh : 0 < h) (hτ : 0 ≤ τ)
    (hθ : 0 ≤ θ) (hstep : 1 / 2 ≤ θ ∨ (θ < 1 / 2 ∧ d * τ * (2 - 4 * θ) ≤ h ^ 2)) :
    IsUnit ((1 : Matrix (Fin m) (Fin m) ℝ) - (θ * τ * d / h ^ 2) • tridiagonalToeplitz m (-2) 1) ∧
      ∀ k : ℕ, ‖(((1 : Matrix (Fin m) (Fin m) ℝ) -
          (θ * τ * d / h ^ 2) • tridiagonalToeplitz m (-2) 1)⁻¹ *
          (1 + ((1 - θ) * τ * d / h ^ 2) • tridiagonalToeplitz m (-2) 1)) ^ k‖ ≤ 1 := by
  sorry

end Normal

section Infinite

/-- Verbatim copy of LaxEquivalenceAndFiniteDifferenceSchemes §2.1, which owns it: the symbol of a
stencil `a`, `θ ↦ ∑ₘ aₘ e^{i m θ}`. -/
noncomputable def stencilSymbol (a : ℤ →₀ ℂ) (θ : ℝ) : ℂ :=
  a.sum fun m c => c * Complex.exp (m * θ * Complex.I)

/-- 5.2 The stencil `a` acting on a grid function on `ℤ`: `j ↦ ∑ₘ aₘ u (j + m)`. -/
def stencilApply (a : ℤ →₀ ℂ) (u : ℤ → ℂ) : ℤ → ℂ :=
  fun j => a.sum fun m c => c * u (j + m)

/-- 5.2 Von Neumann's criterion on `ℓ²(ℤ)`: if the symbol of `b` has no zero on the circle, the
two-level scheme `b u^{n+1} = a u^n` has exactly one square-summable next level for each
square-summable old level, and its solutions are bounded in `ℓ²` uniformly in the number of steps
iff `|ρ_a| ≤ |ρ_b|` everywhere. -/
theorem exists_forall_tsum_le_iff (a b : ℤ →₀ ℂ) (hb : ∀ θ : ℝ, stencilSymbol b θ ≠ 0) :
    (∀ v : ℤ → ℂ, Memℓp v 2 → ∃! w : ℤ → ℂ, Memℓp w 2 ∧ stencilApply b w = stencilApply a v) ∧
    ((∃ K : ℝ, ∀ u : ℕ → ℤ → ℂ, (∀ k, Memℓp (u k) 2) →
        (∀ k, stencilApply b (u (k + 1)) = stencilApply a (u k)) →
        ∀ k, ∑' j, ‖u k j‖ ^ 2 ≤ K * ∑' j, ‖u 0 j‖ ^ 2) ↔
      ∀ θ : ℝ, ‖stencilSymbol a θ‖ ≤ ‖stencilSymbol b θ‖) := by
  sorry

end Infinite

/-! ## Layer 6: the Courant–Friedrichs–Lewy condition -/

/-- 6.1 A one-step scheme on grid functions `ℤ → ℝ` is local with radius `r` if the updated value at
`i` depends only on the old values at `j` with `|j - i| ≤ r`. No linearity is assumed. -/
def IsLocalScheme (S : (ℤ → ℝ) → ℤ → ℝ) (r : ℕ) : Prop :=
  ∀ (u v : ℤ → ℝ) (i : ℤ), (∀ j, |j - i| ≤ r → u j = v j) → S u i = S v i

/-- Check: the identity scheme is local with radius `0`. -/
theorem isLocalScheme_id : IsLocalScheme id 0 :=
  fun _ _ i h => h i (by simp)

/-- 6.1 The numerical domain of dependence: `k` steps of a scheme of radius `r` have radius
`k r`. -/
theorem IsLocalScheme.iterate {S : (ℤ → ℝ) → ℤ → ℝ} {r : ℕ} (hS : IsLocalScheme S r) (k : ℕ) :
    IsLocalScheme S^[k] (k * r) := by
  sorry

/-- 6.2 The CFL condition is necessary for convergence: if schemes of radius `r`, run for `k + 1`
steps of size `Δt = T/(k + 1)` on the grid `Δx = Δt/μ`, converge at `x = 0` to the exact value
`f (-aT)` of the solution of `u_t + a u_x = 0` for every smooth initial function `f`, then
`|a| μ ≤ r`. -/
theorem abs_mul_le_of_tendsto (S : ℕ → (ℤ → ℝ) → ℤ → ℝ) {r : ℕ} (hS : ∀ k, IsLocalScheme (S k) r)
    {a T μ : ℝ} (hT : 0 < T) (hμ : 0 < μ)
    (hconv : ∀ f : ℝ → ℝ, ContDiff ℝ ∞ f →
      Tendsto (fun k : ℕ => (S k)^[k + 1] (fun j : ℤ => f (j * (T / ((k + 1) * μ)))) 0) atTop
        (𝓝 (f (-a * T)))) :
    |a| * μ ≤ r := by
  sorry

/-! ## Layer 7: positivity and strong stability preserving time stepping -/

section Positivity

variable {ι : Type*}

/-- 7.1 Backward Euler is positive: if forward Euler steps `v + τ F(t, v)` preserve
nonnegativity for `ατ ≤ 1`, and `G t τ v` is a solution of `u = v + τ F(t, u)` for `v ≥ 0`
depending continuously on `(τ, v)`, then `G t τ v ≥ 0` for all `τ ≥ 0`. -/
theorem backwardEuler_nonneg [Fintype ι] (F : ℝ → (ι → ℝ) → ι → ℝ) {α : ℝ}
    (hF : ∀ t v τ, 0 ≤ t → 0 ≤ v → 0 ≤ τ → α * τ ≤ 1 → 0 ≤ v + τ • F t v)
    (G : ℝ → ℝ → (ι → ℝ) → ι → ℝ)
    (hG : ∀ t τ v, 0 ≤ t → 0 ≤ τ → 0 ≤ v → G t τ v = v + τ • F t (G t τ v))
    (hGc : ∀ t, 0 ≤ t → ContinuousOn (fun p : ℝ × (ι → ℝ) => G t p.1 p.2)
      (Ici 0 ×ˢ {v | 0 ≤ v}))
    {t τ : ℝ} (ht : 0 ≤ t) (hτ : 0 ≤ τ) {v : ι → ℝ} (hv : 0 ≤ v) :
    0 ≤ G t τ v := by
  sorry

/-- 7.2 Explicit Shu–Osher forms are positive under `ατ q_ij ≤ p_ij`: every stage is
nonnegative. The consistency condition `∑ⱼ p_ij = 1` is not needed. -/
theorem shuOsher_explicit_nonneg {s : ℕ} (F : ℝ → (ι → ℝ) → ι → ℝ) {α : ℝ}
    (hF : ∀ t v τ, 0 ≤ t → 0 ≤ v → 0 ≤ τ → α * τ ≤ 1 → 0 ≤ v + τ • F t v)
    (p q : Fin (s + 1) → Fin (s + 1) → ℝ) (c : Fin (s + 1) → ℝ) {t τ : ℝ} (ht : 0 ≤ t)
    (hτ : 0 ≤ τ) (hc : ∀ j, 0 ≤ c j)
    (hpq : ∀ i j, j < i → 0 ≤ p i j ∧ 0 ≤ q i j ∧ α * τ * q i j ≤ p i j)
    (v : Fin (s + 1) → ι → ℝ) (hv0 : 0 ≤ v 0)
    (hstage : ∀ i : Fin (s + 1), i ≠ 0 →
      v i = ∑ j ∈ Finset.univ.filter (· < i), (p i j • v j + (τ * q i j) • F (t + c j * τ) (v j))) :
    ∀ i, 0 ≤ v i := by
  sorry

/-- 7.2 Diagonally implicit Shu–Osher forms are positive under `ατ q_ij ≤ p_ij` when the backward
Euler relation is uniquely and continuously solvable, as in `backwardEuler_nonneg`. -/
theorem shuOsher_nonneg [Fintype ι] {s : ℕ} (F : ℝ → (ι → ℝ) → ι → ℝ) {α : ℝ}
    (hF : ∀ t v τ, 0 ≤ t → 0 ≤ v → 0 ≤ τ → α * τ ≤ 1 → 0 ≤ v + τ • F t v)
    (G : ℝ → ℝ → (ι → ℝ) → ι → ℝ)
    (hG : ∀ t τ v, 0 ≤ t → 0 ≤ τ → 0 ≤ v → G t τ v = v + τ • F t (G t τ v))
    (hGu : ∀ t τ v u, 0 ≤ t → 0 ≤ τ → 0 ≤ v → u = v + τ • F t u → u = G t τ v)
    (hGc : ∀ t, 0 ≤ t → ContinuousOn (fun p : ℝ × (ι → ℝ) => G t p.1 p.2)
      (Ici 0 ×ˢ {v | 0 ≤ v}))
    (p q : Fin (s + 1) → Fin (s + 1) → ℝ) (qd : Fin (s + 1) → ℝ) (c : Fin (s + 1) → ℝ)
    {t τ : ℝ} (ht : 0 ≤ t) (hτ : 0 ≤ τ) (hc : ∀ j, 0 ≤ c j) (hqd : ∀ i, 0 ≤ qd i)
    (hpq : ∀ i j, j < i → 0 ≤ p i j ∧ 0 ≤ q i j ∧ α * τ * q i j ≤ p i j)
    (v : Fin (s + 1) → ι → ℝ) (hv0 : 0 ≤ v 0)
    (hstage : ∀ i : Fin (s + 1), i ≠ 0 →
      v i = ∑ j ∈ Finset.univ.filter (· < i), (p i j • v j + (τ * q i j) • F (t + c j * τ) (v j)) +
        (τ * qd i) • F (t + c i * τ) (v i)) :
    ∀ i, 0 ≤ v i := by
  sorry

/-- 7.3 Strong stability preservation for a convex functional and a time-dependent field: if
forward Euler steps do not increase a convex `Φ` for `τ ≥ 0` and `ατ ≤ 1`, the stages of an
explicit Shu–Osher form with `ατ q_ij ≤ p_ij` do not exceed `Φ (v 0)`. The autonomous case with
`α > 0` is the Shu–Osher theorem of NonlinearStabilityOfTimeSteppingSchemes §3.1, which owns it;
the targets here are the stage times `t + c j * τ` and the case `α ≤ 0`. -/
theorem shuOsher_explicit_le {V : Type*} [AddCommGroup V] [Module ℝ V] {s : ℕ}
    (F : ℝ → V → V) (Φ : V → ℝ) (hΦ : ConvexOn ℝ univ Φ) {α : ℝ}
    (hF : ∀ t v τ, 0 ≤ t → 0 ≤ τ → α * τ ≤ 1 → Φ (v + τ • F t v) ≤ Φ v)
    (p q : Fin (s + 1) → Fin (s + 1) → ℝ) (c : Fin (s + 1) → ℝ) {t τ : ℝ} (ht : 0 ≤ t)
    (hτ : 0 ≤ τ) (hc : ∀ j, 0 ≤ c j)
    (hpq : ∀ i j, j < i → 0 ≤ p i j ∧ 0 ≤ q i j ∧ α * τ * q i j ≤ p i j)
    (hsum : ∀ i : Fin (s + 1), i ≠ 0 → ∑ j ∈ Finset.univ.filter (· < i), p i j = 1)
    (v : Fin (s + 1) → V)
    (hstage : ∀ i : Fin (s + 1), i ≠ 0 →
      v i = ∑ j ∈ Finset.univ.filter (· < i), (p i j • v j + (τ * q i j) • F (t + c j * τ) (v j))) :
    ∀ i, Φ (v i) ≤ Φ (v 0) := by
  sorry

end Positivity

/-! ## Layer 8: monotone schemes and viscosity solutions -/

section Viscosity

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- 8.1 `u` is a viscosity subsolution of the second-order equation `F(x, u, Du, D²u) = 0` on the
set `K` (boundary conditions included in `F`): at every point of `K` where `u - φ` has a local
maximum relative to `K`, for a smooth `φ`, the equation evaluated on the jet of `φ` and the value
of `u` is `≤ 0`. -/
structure IsViscositySubsolutionOn
    (F : E → ℝ → (E →L[ℝ] ℝ) → (E →L[ℝ] E →L[ℝ] ℝ) → ℝ) (K : Set E) (u : E → ℝ) : Prop where
  le_zero ⦃x₀ : E⦄ (hx₀ : x₀ ∈ K) ⦃φ : E → ℝ⦄ (hφ : ContDiff ℝ ∞ φ)
    (hmax : IsLocalMaxOn (fun x => u x - φ x) K x₀) :
    F x₀ (u x₀) (fderiv ℝ φ x₀) (fderiv ℝ (fderiv ℝ φ) x₀) ≤ 0

/-- 8.1 `u` is a viscosity supersolution of `F(x, u, Du, D²u) = 0` on `K`. -/
structure IsViscositySupersolutionOn
    (F : E → ℝ → (E →L[ℝ] ℝ) → (E →L[ℝ] E →L[ℝ] ℝ) → ℝ) (K : Set E) (u : E → ℝ) : Prop where
  zero_le ⦃x₀ : E⦄ (hx₀ : x₀ ∈ K) ⦃φ : E → ℝ⦄ (hφ : ContDiff ℝ ∞ φ)
    (hmin : IsLocalMinOn (fun x => u x - φ x) K x₀) :
    0 ≤ F x₀ (u x₀) (fderiv ℝ φ x₀) (fderiv ℝ (fderiv ℝ φ) x₀)

/-- 8.1 The upper half-relaxed limit `limsup_{h ↓ 0, y → x, y ∈ K} u_h(y)`. -/
def upperRelaxedLimit (u : ℝ → E → ℝ) (K : Set E) (x : E) : ℝ :=
  Filter.limsup (fun p : ℝ × E => u p.1 p.2) (𝓝[>] (0 : ℝ) ×ˢ 𝓝[K] x)

/-- 8.1 The lower half-relaxed limit `liminf_{h ↓ 0, y → x, y ∈ K} u_h(y)`. -/
def lowerRelaxedLimit (u : ℝ → E → ℝ) (K : Set E) (x : E) : ℝ :=
  Filter.liminf (fun p : ℝ × E => u p.1 p.2) (𝓝[>] (0 : ℝ) ×ˢ 𝓝[K] x)

/-- 8.2 The half-relaxed limits of a monotone, stable scheme, Lipschitz in its value argument for
each `h`, whose lower and upper consistency limits are `Flow` and `Fup`, are a bounded upper
semicontinuous subsolution of `Flow` and a bounded lower semicontinuous supersolution of `Fup`. -/
theorem isViscositySubsolutionOn_upperRelaxedLimit (K : Set E) (hK : IsCompact K)
    (Flow Fup : E → ℝ → (E →L[ℝ] ℝ) → (E →L[ℝ] E →L[ℝ] ℝ) → ℝ)
    (S : ℝ → E → ℝ → (E → ℝ) → ℝ) (u : ℝ → E → ℝ)
    (hmono : ∀ h > (0 : ℝ), ∀ x ∈ K, ∀ r v w, (∀ y ∈ K, v y ≤ w y) → S h x r w ≤ S h x r v)
    (hlip : ∀ h > (0 : ℝ), ∀ w : E → ℝ, ∃ L : ℝ, ∀ x ∈ K, ∀ r r',
      |S h x r w - S h x r' w| ≤ L * |r - r'|)
    (hstab : ∃ C, ∀ᶠ h in 𝓝[>] (0 : ℝ), ∀ x ∈ K, |u h x| ≤ C ∧ S h x (u h x) (u h) = 0)
    (hlow : ∀ x ∈ K, ∀ φ : E → ℝ, ContDiff ℝ ∞ φ → ∀ c < Flow x (φ x) (fderiv ℝ φ x)
        (fderiv ℝ (fderiv ℝ φ) x),
      ∀ᶠ p in 𝓝[>] (0 : ℝ) ×ˢ (𝓝[K] x ×ˢ 𝓝 (0 : ℝ)),
        c < S p.1 p.2.1 (φ p.2.1 + p.2.2) (fun y => φ y + p.2.2))
    (hup : ∀ x ∈ K, ∀ φ : E → ℝ, ContDiff ℝ ∞ φ → ∀ c > Fup x (φ x) (fderiv ℝ φ x)
        (fderiv ℝ (fderiv ℝ φ) x),
      ∀ᶠ p in 𝓝[>] (0 : ℝ) ×ˢ (𝓝[K] x ×ˢ 𝓝 (0 : ℝ)),
        S p.1 p.2.1 (φ p.2.1 + p.2.2) (fun y => φ y + p.2.2) < c) :
    (∃ C, ∀ x ∈ K, |upperRelaxedLimit u K x| ≤ C ∧ |lowerRelaxedLimit u K x| ≤ C) ∧
      UpperSemicontinuousOn (upperRelaxedLimit u K) K ∧
      LowerSemicontinuousOn (lowerRelaxedLimit u K) K ∧
      IsViscositySubsolutionOn Flow K (upperRelaxedLimit u K) ∧
      IsViscositySupersolutionOn Fup K (lowerRelaxedLimit u K) := by
  sorry

/-- 8.3 The Barles–Souganidis theorem: if moreover bounded upper semicontinuous subsolutions of
`Flow` lie below bounded lower semicontinuous supersolutions of `Fup` on `K`, the solutions `u_h`
converge uniformly on `K` to a continuous function that is a subsolution of `Flow` and a
supersolution of `Fup`. -/
theorem tendstoUniformlyOn_of_monotone_stable_consistent (K : Set E) (hK : IsCompact K)
    (Flow Fup : E → ℝ → (E →L[ℝ] ℝ) → (E →L[ℝ] E →L[ℝ] ℝ) → ℝ)
    (S : ℝ → E → ℝ → (E → ℝ) → ℝ) (u : ℝ → E → ℝ)
    (hmono : ∀ h > (0 : ℝ), ∀ x ∈ K, ∀ r v w, (∀ y ∈ K, v y ≤ w y) → S h x r w ≤ S h x r v)
    (hlip : ∀ h > (0 : ℝ), ∀ w : E → ℝ, ∃ L : ℝ, ∀ x ∈ K, ∀ r r',
      |S h x r w - S h x r' w| ≤ L * |r - r'|)
    (hstab : ∃ C, ∀ᶠ h in 𝓝[>] (0 : ℝ), ∀ x ∈ K, |u h x| ≤ C ∧ S h x (u h x) (u h) = 0)
    (hlow : ∀ x ∈ K, ∀ φ : E → ℝ, ContDiff ℝ ∞ φ → ∀ c < Flow x (φ x) (fderiv ℝ φ x)
        (fderiv ℝ (fderiv ℝ φ) x),
      ∀ᶠ p in 𝓝[>] (0 : ℝ) ×ˢ (𝓝[K] x ×ˢ 𝓝 (0 : ℝ)),
        c < S p.1 p.2.1 (φ p.2.1 + p.2.2) (fun y => φ y + p.2.2))
    (hup : ∀ x ∈ K, ∀ φ : E → ℝ, ContDiff ℝ ∞ φ → ∀ c > Fup x (φ x) (fderiv ℝ φ x)
        (fderiv ℝ (fderiv ℝ φ) x),
      ∀ᶠ p in 𝓝[>] (0 : ℝ) ×ˢ (𝓝[K] x ×ˢ 𝓝 (0 : ℝ)),
        S p.1 p.2.1 (φ p.2.1 + p.2.2) (fun y => φ y + p.2.2) < c)
    (hcomp : ∀ v w : E → ℝ, (∃ C, ∀ x ∈ K, |v x| ≤ C ∧ |w x| ≤ C) →
      UpperSemicontinuousOn v K → LowerSemicontinuousOn w K →
      IsViscositySubsolutionOn Flow K v → IsViscositySupersolutionOn Fup K w →
      ∀ x ∈ K, v x ≤ w x) :
    ∃ v : E → ℝ, ContinuousOn v K ∧ IsViscositySubsolutionOn Flow K v ∧
      IsViscositySupersolutionOn Fup K v ∧ TendstoUniformlyOn u v (𝓝[>] (0 : ℝ)) K := by
  sorry

end Viscosity

-- The semigroup of a bounded generator fixes the family's convention (README, Conventions);
-- no target of this file consumes it.
#check @TauCeti.Semigroups.StronglyContinuousSemigroup.ofBounded
#check @TauCeti.Semigroups.StronglyContinuousSemigroup.ofBounded_apply
#check @TauCeti.conditionNumber
#check @Matrix.toEuclideanCLM
#check @Matrix.l2_opNorm_toEuclideanCLM
#check @Matrix.toLpLin
#check @Matrix.kronecker
#check @Matrix.IsIrreducible
#check @Matrix.PosDef
#check @Matrix.IsHermitian.eigenvalues₀
#check @Matrix.isHermitian_add_transpose_self
#check @IsStarNormal.spectralRadius_eq_nnNorm
#check @LinearMap.singularValues
#check @LinearMap.singularValues_antitone
#check @spectrum.isCompact
#check @Module.End.maxGenEigenspace
#check @Module.End.eigenspace
#check @NormedSpace.exp
#check @AddCircle.fourierBasis
#check @taylor_mean_remainder_lagrange
#check @Complex.norm_le_of_forall_mem_frontier_norm_le
#check @connectedComponentIn
#check @Filter.limsup
#check @Filter.liminf
#check @IsLocalMaxOn
#check @IsLocalMinOn
#check @TendstoUniformlyOn
#check @Memℓp
#check @Ring.inverse
#check @Matrix.mulVec
#check @Real.sin_add
#check @Real.sin_sub
#check @geom_sum_eq
#check @Matrix.mul_kronecker_mul
#check @LinearMap.injective_iff_surjective
#check @exists_dual_vector
#check @Module.End.hasEigenvalue_iff_mem_spectrum
#check @norm_cfc_le
#check @IsStarNormal
#check @NormedRing.inverse_one_sub
#check @intervalIntegral
#check @deriv
#check @Polynomial.eval
#check @circleIntegral
#check @integral_exp_mul_complex
#check @ciInf_le
#check @le_ciInf
#check @MonotoneOn
#check @Filter.Tendsto
#check @Units.oneSub
#check @CFC.complex_exp_eq_normedSpace_exp
#check @spectrum.map_polynomial_aeval
#check @Finsupp.sum
#check @ContDiffBump
#check @tendsto_nhds_unique
#check @ContinuousOn
#check @Finset.sum_nonneg
#check @ConvexOn.map_sum_le
#check @IsCompact.tendsto_subseq
#check @UpperSemicontinuousOn
#check @LowerSemicontinuousOn
#check @IsCompact.elim_finite_subcover
#check @fderiv
#check @ContDiff
#check @iteratedDerivWithin

end TauCetiRoadmap.FiniteDifferenceStabilityAndMethodOfLines
