import Mathlib

/-!
# Oscillation matrices and small vibrations: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib, each with `sorry`, together with the few definitions
they need; every definition has a real body. Every headline theorem of the README is statable at
the pins and is stated here.

Matrices are real and indexed by `Fin n` with its order. Total nonnegativity is Mathlib's
`Matrix.IsTotallyNonneg`; total positivity is `IsTotallyPos`, copied verbatim with `fillSigns`
and `maxSignVariations` from the roadmap TotalNonnegativityAndBidiagonalFactorization (a roadmap's
Lean file does not import another's). A matrix is oscillatory when it is totally nonnegative and
some positive power is totally positive. Eigenvalues are listed in decreasing order and indexed
from `0`, so the eigenvector of index `k` is the one with `k` sign changes. The number `S⁻(x)` of
sign changes of `x` with the zero entries deleted is `(List.ofFn x).signVariations` (Mathlib's
`List.signVariations`), and `S⁺(x)`, the largest number of sign changes obtained by giving each
zero entry the value `1` or `-1`, is `maxSignVariations x`.
-/

noncomputable section

open Matrix Polynomial Finset

namespace TauCetiRoadmap.OscillationMatricesAndSmallVibrations

/-- 1.1 (copied verbatim from TotalNonnegativityAndBidiagonalFactorization, Section 1.1): a
matrix is totally positive if every minor with strictly increasing rows and columns is positive
(the strict analogue of `Matrix.IsTotallyNonneg`). -/
def IsTotallyPos {ι R : Type*} [PartialOrder ι] [CommRing R] [PartialOrder R]
    (M : Matrix ι ι R) : Prop :=
  ∀ ⦃k : ℕ⦄ ⦃rows cols : Fin k → ι⦄, StrictMono rows → StrictMono cols →
    0 < (M.submatrix rows cols).det

/-- 2.2 (copied verbatim from TotalNonnegativityAndBidiagonalFactorization, Section 3.1): the
vector obtained from `x` by giving each zero entry the sign `+1` (where `e` is `true`) or `-1`
(where `e` is `false`). -/
def fillSigns {n : ℕ} (x : Fin n → ℝ) (e : Fin n → Bool) : Fin n → ℝ :=
  fun i => if x i = 0 then (if e i then 1 else -1) else x i

/-- 2.2 (copied verbatim from TotalNonnegativityAndBidiagonalFactorization, Section 3.1): `S⁺(x)`,
the maximal number of sign changes of `x` over all ways of giving its zero entries a sign `±1`. -/
def maxSignVariations {n : ℕ} (x : Fin n → ℝ) : ℕ :=
  Finset.univ.sup fun e : Fin n → Bool => (List.ofFn (fillSigns x e)).signVariations

variable {n : ℕ}

/-! ## Layer 1: the oscillation criterion -/

/-- 1.1: a real square matrix is **oscillatory** (Gantmacher–Krein) when it is totally
nonnegative and some positive power of it is totally positive. -/
def IsOscillatory (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  A.IsTotallyNonneg ∧ ∃ m : ℕ, 0 < m ∧ IsTotallyPos (A ^ m)

/-- 1.1 **The Gantmacher–Krein criterion.** A totally nonnegative matrix is oscillatory exactly
when it is nonsingular and its entries next to the diagonal, above and below, are positive. -/
theorem isOscillatory_iff {A : Matrix (Fin n) (Fin n) ℝ} (hA : A.IsTotallyNonneg) :
    IsOscillatory A ↔
      A.det ≠ 0 ∧ ∀ i j : Fin n, (i : ℕ) + 1 = j → 0 < A i j ∧ 0 < A j i := by
  sorry

/-- 1.2 **The exponent bound.** If `A` is an oscillatory `n × n` matrix, then `A ^ (n - 1)` is
totally positive. -/
theorem isTotallyPos_pow_of_isOscillatory {A : Matrix (Fin n) (Fin n) ℝ}
    (hA : IsOscillatory A) : IsTotallyPos (A ^ (n - 1)) := by
  sorry

/-- 1.3 **The sign-reversed inverse.** If `A` is oscillatory, so is `D A⁻¹ D`, where
`D = diag(1, -1, 1, …)`. -/
theorem isOscillatory_diagonal_mul_inv_mul_diagonal {A : Matrix (Fin n) (Fin n) ℝ}
    (hA : IsOscillatory A) :
    IsOscillatory (diagonal (fun i : Fin n => (-1 : ℝ) ^ (i : ℕ)) * A⁻¹ *
      diagonal (fun i : Fin n => (-1 : ℝ) ^ (i : ℕ))) := by
  sorry

/-! ## Layer 2: spectra and sign changes of eigenvectors -/

/-- 2.1 **Gantmacher–Krein: the spectrum.** An oscillatory matrix has `n` distinct positive
eigenvalues: its characteristic polynomial is `∏ (X - λ_k)` with `λ_0 > λ_1 > ⋯ > 0`. -/
theorem exists_charpoly_eq_prod_of_isOscillatory {A : Matrix (Fin n) (Fin n) ℝ}
    (hA : IsOscillatory A) :
    ∃ e : Fin n → ℝ, StrictAnti e ∧ (∀ k, 0 < e k) ∧
      A.charpoly = ∏ k, (X - C (e k)) := by
  sorry

/-- 2.2 **Gantmacher–Krein: sign changes of eigenvectors.** Let `A` be oscillatory with
eigenvalues `e 0 > e 1 > ⋯` and eigenvectors `u k`. Every nonzero combination of
`u p, …, u q` has at least `p` and at most `q` sign changes:
`p ≤ S⁻(x) ≤ S⁺(x) ≤ q`. In particular `S⁻(u k) = S⁺(u k) = k`. -/
theorem signChanges_sum_eigenvectors {A : Matrix (Fin n) (Fin n) ℝ} (hA : IsOscillatory A)
    {e : Fin n → ℝ} (he : StrictAnti e) {u : Fin n → Fin n → ℝ} (hu0 : ∀ k, u k ≠ 0)
    (hu : ∀ k, A *ᵥ u k = e k • u k) {p q : Fin n} {c : Fin n → ℝ}
    (hc : ∀ k, c k ≠ 0 → p ≤ k ∧ k ≤ q) (hc0 : c ≠ 0) :
    (p : ℕ) ≤ (List.ofFn (∑ k, c k • u k)).signVariations ∧
      maxSignVariations (∑ k, c k • u k) ≤ q := by
  sorry

/-- 2.3 **Pinkus' interlacing theorem.** Let `A` be a totally positive `(m + 1) × (m + 1)` matrix
with eigenvalues `λ_0 > ⋯ > λ_m` and let `μ_0 > ⋯ > μ_{m-1}` be the eigenvalues of the principal
submatrix obtained by deleting row and column `k`. Then `λ_{j+1} < μ_j` for every `j`,
`μ_0 < λ_0`, and `μ_j < λ_{j-1}` for `j ≥ 1`. -/
theorem eigenvalues_submatrix_succAbove_mem {m : ℕ}
    {A : Matrix (Fin (m + 1)) (Fin (m + 1)) ℝ} (hA : IsTotallyPos A) (k : Fin (m + 1))
    {lam : Fin (m + 1) → ℝ} (hlam : StrictAnti lam)
    (hA' : A.charpoly = ∏ i, (X - C (lam i))) {mu : Fin m → ℝ} (hmu : StrictAnti mu)
    (hAk : (A.submatrix k.succAbove k.succAbove).charpoly = ∏ j, (X - C (mu j))) :
    (∀ j : Fin m, lam j.succ < mu j) ∧ (∀ j : Fin m, (j : ℕ) = 0 → mu j < lam 0) ∧
      ∀ (j : Fin m) (i : Fin (m + 1)), (i : ℕ) + 1 = j → mu j < lam i := by
  sorry

/-! ## Layer 3: Jacobi matrices -/

/-- 3.1 **Oscillatory Jacobi matrices** (Gantmacher). A tridiagonal real matrix is oscillatory
exactly when its entries next to the diagonal are positive and all its leading principal minors
are positive. -/
theorem isOscillatory_iff_of_tridiagonal {J : Matrix (Fin n) (Fin n) ℝ}
    (hJ : ∀ i j : Fin n, (i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i → J i j = 0) :
    IsOscillatory J ↔
      (∀ i j : Fin n, (i : ℕ) + 1 = j → 0 < J i j ∧ 0 < J j i) ∧
        ∀ (k : ℕ) (hk : k ≤ n), 0 < (J.submatrix (Fin.castLE hk) (Fin.castLE hk)).det := by
  sorry

/-- 3.2 **The discrete Sturm oscillation theorem.** Let `J` be a real tridiagonal matrix whose
entries next to the diagonal are positive, with eigenvalues `e 0 > e 1 > ⋯` and eigenvectors
`u k`. Every nonzero combination of `u p, …, u q` has at least `p` and at most `q` sign
changes; in particular the eigenvector of index `k` has exactly `k`. -/
theorem signChanges_sum_eigenvectors_of_tridiagonal {J : Matrix (Fin n) (Fin n) ℝ}
    (hJ : ∀ i j : Fin n, (i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i → J i j = 0)
    (hJpos : ∀ i j : Fin n, (i : ℕ) + 1 = j → 0 < J i j ∧ 0 < J j i)
    {e : Fin n → ℝ} (he : StrictAnti e) {u : Fin n → Fin n → ℝ} (hu0 : ∀ k, u k ≠ 0)
    (hu : ∀ k, J *ᵥ u k = e k • u k) {p q : Fin n} {c : Fin n → ℝ}
    (hc : ∀ k, c k ≠ 0 → p ≤ k ∧ k ≤ q) (hc0 : c ≠ 0) :
    (p : ℕ) ≤ (List.ofFn (∑ k, c k • u k)).signVariations ∧
      maxSignVariations (∑ k, c k • u k) ≤ q := by
  sorry

/-! ## Layer 4: single-pair matrices and the beaded string -/

/-- 4.1: the **single-pair matrix** with entries `ψ (min i j) * χ (max i j)`. -/
def singlePair (ψ χ : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j => ψ (min i j) * χ (max i j)

/-- 4.1 **Oscillatory single-pair matrices.** For positive `ψ` and `χ`, the single-pair matrix is
oscillatory exactly when `ψ / χ` is strictly increasing. -/
theorem isOscillatory_singlePair_iff {ψ χ : Fin n → ℝ} (hψ : ∀ i, 0 < ψ i)
    (hχ : ∀ i, 0 < χ i) :
    IsOscillatory (singlePair ψ χ) ↔ StrictMono fun i => ψ i / χ i := by
  sorry

/-- 4.2: the **stiffness matrix of a beaded string** under tension `T`, with ends at `x 0` and
`x (n + 1)` and beads at `x 1, …, x n`: bead `i` (at `x (i + 1)`) has diagonal entry
`T (1/ℓ_left + 1/ℓ_right)`, adjacent beads at distance `ℓ` are coupled by `-T/ℓ`, and the other
entries vanish. -/
def stringStiffness (T : ℝ) (x : Fin (n + 2) → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j =>
    if i = j then
      T * ((x i.castSucc.succ - x i.castSucc.castSucc)⁻¹ + (x i.succ.succ - x i.castSucc.succ)⁻¹)
    else if (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i then
      -(T * |x j.castSucc.succ - x i.castSucc.succ|⁻¹)
    else 0

/-- 4.2 **Small vibrations of a beaded string** (Gantmacher–Krein). For tension `T > 0`, strictly
increasing positions and positive masses `m`, the squared frequencies, the roots of
`det (K - ν M)` for the stiffness matrix `K` and `M = diag m`, are `n` distinct positive numbers
`ν 0 < ν 1 < ⋯`; and for squared frequencies so listed, the amplitude vector of the mode of index
`k` has exactly `k` sign changes, `S⁻ = S⁺ = k`. -/
theorem beadedString {T : ℝ} (hT : 0 < T) {x : Fin (n + 2) → ℝ} (hx : StrictMono x)
    {m : Fin n → ℝ} (hm : ∀ i, 0 < m i) :
    (∃ ν : Fin n → ℝ, StrictMono ν ∧ (∀ k, 0 < ν k) ∧
      ((diagonal m)⁻¹ * stringStiffness T x).charpoly = ∏ k, (X - C (ν k))) ∧
    ∀ ν : Fin n → ℝ, StrictMono ν → ∀ u : Fin n → Fin n → ℝ, (∀ k, u k ≠ 0) →
      (∀ k, stringStiffness T x *ᵥ u k = ν k • (diagonal m *ᵥ u k)) →
        ∀ k, (List.ofFn (u k)).signVariations = k ∧ maxSignVariations (u k) = k := by
  sorry

end TauCetiRoadmap.OscillationMatricesAndSmallVibrations
