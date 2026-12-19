import Mathlib

/-!
# Finite Jacobi matrices and inverse spectral problems: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states its theorems
against the pinned Mathlib, each with `sorry`, together with the definitions they need; every
definition has a real body.

A Jacobi matrix of size `n + 1` is a real symmetric tridiagonal matrix whose entries next to the
diagonal are positive. Its spectral measure is the spectral measure of the matrix and the first
coordinate vector `e₀`: the mass `u₀²` at the eigenvalue of each normalized eigenvector `u`.
`J₁` is the matrix with the first row and column deleted. The Toda flow is the matrix equation
`J' = B J − J B`, where `B` is the part of `J` above the diagonal minus the part below it.

Two definitions of other roadmaps are copied verbatim: `jacobiMatrix` from
SpecialFunctionsOrthogonalPolynomialsGeneral 1.3 and `spectralMeasure` from
KrylovMethodsAndOrthogonalPolynomials 1.1.
-/

noncomputable section

open Polynomial Matrix MeasureTheory Filter Topology Finset

namespace TauCetiRoadmap.FiniteJacobiMatricesAndInverseSpectralProblems

/-! ## Definitions copied verbatim -/

/-- 1.1 (copied verbatim from SpecialFunctionsOrthogonalPolynomialsGeneral 1.3): the truncated
Jacobi matrix `J_n`, with `b i` on the diagonal, `a i` at `(i, i + 1)` and `c i` at
`(i, i − 1)`. -/
def jacobiMatrix {R : Type*} [CommRing R] (a b c : ℕ → R) (n : ℕ) : Matrix (Fin n) (Fin n) R :=
  Matrix.of fun i j =>
    if (j : ℕ) = i then b i else if (j : ℕ) = i + 1 then a i else if (i : ℕ) = j + 1 then c i
    else 0

section CopiedSpectralMeasure

variable {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]

/-- 1.1 (copied verbatim from KrylovMethodsAndOrthogonalPolynomials 1.1): the spectral measure
of a Hermitian matrix `A` and a vector `b`, `Σ_i |⟨u_i, b⟩|² δ_(λ_i)` for the orthonormal
eigenbasis `u_i` of `A` with eigenvalues `λ_i`. -/
def spectralMeasure {A : Matrix ι ι 𝕜} (hA : A.IsHermitian) (b : ι → 𝕜) : Measure ℝ :=
  ∑ i, ENNReal.ofReal (‖hA.eigenvectorBasis.repr (WithLp.toLp 2 b) i‖ ^ 2) •
    Measure.dirac (hA.eigenvalues i)

end CopiedSpectralMeasure

/-! ## Definitions of this roadmap -/

/-- 1.1 The symmetric tridiagonal matrix of size `n` with diagonal `b 0, …, b (n − 1)` and the
entry `a k` at `(k − 1, k)` and at `(k, k − 1)` for `1 ≤ k < n`. -/
def jac (b a : ℕ → ℝ) (n : ℕ) : Matrix (Fin n) (Fin n) ℝ :=
  jacobiMatrix (fun i => a (i + 1)) b a n

/-- 1.1 A Jacobi matrix: a symmetric tridiagonal real matrix with positive entries next to the
diagonal. -/
def IsJacobi {n : ℕ} (J : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∃ b a : ℕ → ℝ, (∀ k, 1 ≤ k → k < n → 0 < a k) ∧ J = jac b a n

/-- 3.1 A persymmetric matrix: symmetric about the second diagonal,
`J i j = J (n − 1 − j) (n − 1 − i)`. -/
def IsPersymmetric {n : ℕ} (J : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  Jᵀ.submatrix Fin.rev Fin.rev = J

/-- 4.1 The skew-symmetric matrix of the Toda flow: the entries of `J` above the diagonal, minus
the entries of `J` below it. -/
def todaB {n : ℕ} (J : Matrix (Fin n) (Fin n) ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j => if i < j then J i j else if j < i then -J i j else 0

/-! ## Layer 1: the spectral measure of a Jacobi matrix -/

/-- 1.1 The spectral measure of a Jacobi matrix at `e₀` puts the mass `χ_(J₁)(λ)/χ_J'(λ)` at each
root `λ` of the characteristic polynomial `χ_J`, where `J₁` is `J` without its first row and
column. -/
theorem spectralMeasure_eq_sum_roots {n : ℕ} {J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ}
    (hJ : IsJacobi J) (hH : J.IsHermitian) :
    spectralMeasure hH (Pi.single 0 1 : Fin (n + 1) → ℝ) =
      ∑ x ∈ J.charpoly.roots.toFinset,
        ENNReal.ofReal ((J.submatrix Fin.succ Fin.succ).charpoly.eval x /
          (derivative J.charpoly).eval x) • Measure.dirac x := by
  sorry

/-- 1.2 A Jacobi matrix is determined by its spectral measure at `e₀`. -/
theorem eq_of_spectralMeasure_eq {n : ℕ} {J J' : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ}
    (hJ : IsJacobi J) (hJ' : IsJacobi J') (hH : J.IsHermitian) (hH' : J'.IsHermitian)
    (h : spectralMeasure hH (Pi.single 0 1 : Fin (n + 1) → ℝ) =
      spectralMeasure hH' (Pi.single 0 1 : Fin (n + 1) → ℝ)) :
    J = J' := by
  sorry

/-- 1.3 Every probability measure with `n + 1` atoms is the spectral measure at `e₀` of a Jacobi
matrix of size `n + 1`. -/
theorem exists_isJacobi_spectralMeasure_eq {n : ℕ} (t : Fin (n + 1) → ℝ)
    (ht : Function.Injective t) (w : Fin (n + 1) → ℝ) (hw : ∀ i, 0 < w i)
    (hsum : ∑ i, w i = 1) :
    ∃ J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ, IsJacobi J ∧ ∃ hH : J.IsHermitian,
      spectralMeasure hH (Pi.single 0 1 : Fin (n + 1) → ℝ) =
        ∑ i, ENNReal.ofReal (w i) • Measure.dirac (t i) := by
  sorry

/-! ## Layer 2: two spectra and mixed data -/

/-- 2.1 Hochstadt, Hald, Gray–Wilson: for strictly interlacing `λ₀ < μ₀ < λ₁ < ⋯ < μ_(n−1) < λ_n`
there is exactly one Jacobi matrix with eigenvalues `λ` whose submatrix `J₁` has eigenvalues
`μ`. -/
theorem existsUnique_isJacobi_two_spectra {n : ℕ} (l : Fin (n + 1) → ℝ) (m : Fin n → ℝ)
    (hlm : ∀ i : Fin n, l i.castSucc < m i ∧ m i < l i.succ) :
    ∃! J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ, IsJacobi J ∧
      J.charpoly = ∏ i, (X - C (l i)) ∧
      (J.submatrix Fin.succ Fin.succ).charpoly = ∏ i, (X - C (m i)) := by
  sorry

/-- 2.2 Hochstadt, Gesztesy–Simon: list the entries `b₀, a₁, b₁, a₂, …` of a Jacobi matrix, the
entry at `(i, k)` with `|i − k| ≤ 1` being number `i + k + 1`. Two Jacobi matrices that agree in
every entry with number larger than `j` and share `j` distinct eigenvalues are equal. -/
theorem eq_of_isRoot_of_entries_eq {n : ℕ} {J J' : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ}
    (hJ : IsJacobi J) (hJ' : IsJacobi J') (S : Finset ℝ)
    (hS : ∀ x ∈ S, J.charpoly.IsRoot x ∧ J'.charpoly.IsRoot x)
    (hent : ∀ i k : Fin (n + 1), S.card < (i : ℕ) + k + 1 → J i k = J' i k) :
    J = J' := by
  sorry

/-! ## Layer 3: persymmetric Jacobi matrices -/

/-- 3.1 A Jacobi matrix is persymmetric if and only if its spectral measure at `e₀` has masses
proportional to `1/|χ_J'(λ)|` at the eigenvalues. -/
theorem isPersymmetric_iff {n : ℕ} {J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ}
    (hJ : IsJacobi J) (hH : J.IsHermitian) :
    IsPersymmetric J ↔
      spectralMeasure hH (Pi.single 0 1 : Fin (n + 1) → ℝ) =
        ∑ x ∈ J.charpoly.roots.toFinset,
          ENNReal.ofReal (|(derivative J.charpoly).eval x|⁻¹ /
            ∑ y ∈ J.charpoly.roots.toFinset, |(derivative J.charpoly).eval y|⁻¹) •
            Measure.dirac x := by
  sorry

/-- 3.2 Hochstadt, Hald: for `λ₀ < λ₁ < ⋯ < λ_n` there is exactly one persymmetric Jacobi matrix
with these eigenvalues. -/
theorem existsUnique_isPersymmetric {n : ℕ} (l : Fin (n + 1) → ℝ) (hl : StrictMono l) :
    ∃! J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ, IsJacobi J ∧ IsPersymmetric J ∧
      J.charpoly = ∏ i, (X - C (l i)) := by
  sorry

/-! ## Layer 4: the Toda flow -/

/-- 4.1 The Toda flow is isospectral: along any curve of square matrices, entrywise
differentiable with `J' = B J − J B` for `B = todaB J`, the characteristic polynomial is
constant. -/
theorem charpoly_eq_of_toda {m : ℕ} (J : ℝ → Matrix (Fin m) (Fin m) ℝ)
    (hJ : ∀ t i j, HasDerivAt (fun s => J s i j)
      ((todaB (J t) * J t - J t * todaB (J t)) i j) t) (t : ℝ) :
    (J t).charpoly = (J 0).charpoly := by
  sorry

/-- 4.2 Moser: along a solution of the Toda flow starting at a Jacobi matrix, every `J t` is a
Jacobi matrix and its spectral measure at `e₀` is the initial one tilted by `e^(2tx)`. -/
theorem toda_spectralMeasure {n : ℕ} (J : ℝ → Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ)
    (hJ : ∀ t i j, HasDerivAt (fun s => J s i j)
      ((todaB (J t) * J t - J t * todaB (J t)) i j) t) (h0 : IsJacobi (J 0)) (t : ℝ) :
    IsJacobi (J t) ∧ ∀ (hH : (J t).IsHermitian) (hH0 : (J 0).IsHermitian),
      spectralMeasure hH (Pi.single 0 1 : Fin (n + 1) → ℝ) =
        (spectralMeasure hH0 (Pi.single 0 1 : Fin (n + 1) → ℝ)).tilted (fun x => 2 * t * x) := by
  sorry

/-- 4.3 The Toda flow from a Jacobi matrix has a solution defined for all times. -/
theorem exists_toda {n : ℕ} (J₀ : Matrix (Fin n) (Fin n) ℝ) (h0 : IsJacobi J₀) :
    ∃ J : ℝ → Matrix (Fin n) (Fin n) ℝ, J 0 = J₀ ∧
      ∀ t i j, HasDerivAt (fun s => J s i j) ((todaB (J t) * J t - J t * todaB (J t)) i j) t := by
  sorry

/-- 4.4 Moser: a solution of the Toda flow starting at a Jacobi matrix converges as `t → ∞` to the
diagonal matrix of its eigenvalues in decreasing order, and as `t → −∞` in increasing order. -/
theorem tendsto_toda {n : ℕ} (J : ℝ → Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ)
    (hJ : ∀ t i j, HasDerivAt (fun s => J s i j)
      ((todaB (J t) * J t - J t * todaB (J t)) i j) t) (h0 : IsJacobi (J 0)) :
    (∀ i j : Fin (n + 1), Tendsto (fun t => J t i j) atTop
      (𝓝 (if i = j then ((J 0).charpoly.roots.sort (· ≤ ·)).getD (n - i) 0 else 0))) ∧
    ∀ i j : Fin (n + 1), Tendsto (fun t => J t i j) atBot
      (𝓝 (if i = j then ((J 0).charpoly.roots.sort (· ≤ ·)).getD i 0 else 0)) := by
  sorry

end TauCetiRoadmap.FiniteJacobiMatricesAndInverseSpectralProblems
