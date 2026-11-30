import Mathlib

/-!
# Total nonnegativity and bidiagonal factorization: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib, each with `sorry`, together with the few definitions they
need; every definition has a real body.

Total nonnegativity is Mathlib's `Matrix.IsTotallyNonneg` (every minor with strictly increasing
rows and columns is `≥ 0`); total positivity is `IsTotallyPos` below, its strict analogue. All
matrices are square and real. The elementary bidiagonal matrices are Mathlib's transvections
`Matrix.transvection i.succ i.castSucc t = 1 + t E_{i+1,i}` and
`Matrix.transvection i.castSucc i.succ t = 1 + t E_{i,i+1}`. The number of sign changes of a
vector with zero entries deleted is `List.signVariations` of its list of entries; the maximal
number, over all ways of giving the zero entries a sign, is `maxSignVariations`.
-/

noncomputable section

open Matrix Filter Topology

namespace TauCetiRoadmap.TotalNonnegativityAndBidiagonalFactorization

/-! ## Layer 1: Fekete's criterion and Cryer's lemma -/

/-- 1.1 A matrix is totally positive if every minor with strictly increasing rows and columns
is positive (the strict analogue of `Matrix.IsTotallyNonneg`). -/
def IsTotallyPos {ι R : Type*} [PartialOrder ι] [CommRing R] [PartialOrder R]
    (M : Matrix ι ι R) : Prop :=
  ∀ ⦃k : ℕ⦄ ⦃rows cols : Fin k → ι⦄, StrictMono rows → StrictMono cols →
    0 < (M.submatrix rows cols).det

/-- 1.1 The `m` consecutive indices `i₀, i₀ + 1, …, i₀ + m - 1` of `Fin n`. -/
def intervalIndex {m n : ℕ} (i₀ : ℕ) (h : i₀ + m ≤ n) : Fin m → Fin n :=
  fun r => Fin.castLE h (Fin.natAdd i₀ r)

/-- 1.1 Fekete–Schoenberg: every minor of order at most `k` is positive if and only if every
solid minor (consecutive rows and consecutive columns) of order at most `k` is positive. -/
theorem fekete_schoenberg {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (k : ℕ) :
    (∀ ⦃m : ℕ⦄, m ≤ k → ∀ ⦃rows cols : Fin m → Fin n⦄, StrictMono rows → StrictMono cols →
      0 < (A.submatrix rows cols).det) ↔
    (∀ ⦃m : ℕ⦄, m ≤ k → ∀ (i₀ j₀ : ℕ) (hi : i₀ + m ≤ n) (hj : j₀ + m ≤ n),
      0 < (A.submatrix (intervalIndex i₀ hi) (intervalIndex j₀ hj)).det) := by
  sorry

/-- 1.2 Cryer: the leading principal minors of an invertible totally nonnegative matrix are
positive. -/
theorem leadingMinor_pos_of_isTotallyNonneg {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ}
    (hA : A.IsTotallyNonneg) (hdet : A.det ≠ 0) {m : ℕ} (hm : m ≤ n) :
    0 < (A.submatrix (Fin.castLE hm) (Fin.castLE hm)).det := by
  sorry

/-- 1.3 The Desnanot–Jacobi identity: for rows `i < i'` and columns `j < j'`,
`det A · Δ^{ii',jj'} = Δ^{i,j} Δ^{i',j'} - Δ^{i,j'} Δ^{i',j}`, where `Δ^{i,j}` is the minor without
row `i` and column `j` and `Δ^{ii',jj'}` the minor without rows `i, i'` and columns `j, j'`.
Deleting `i'` first leaves `i` at the position `i.castPred _`. -/
theorem desnanot_jacobi {R : Type*} [CommRing R] {n : ℕ}
    (A : Matrix (Fin (n + 2)) (Fin (n + 2)) R) {i i' j j' : Fin (n + 2)}
    (hi : i < i') (hj : j < j') :
    A.det * (A.submatrix (i'.succAbove ∘ (i.castPred (Fin.ne_last_of_lt hi)).succAbove)
        (j'.succAbove ∘ (j.castPred (Fin.ne_last_of_lt hj)).succAbove)).det =
      (A.submatrix i.succAbove j.succAbove).det * (A.submatrix i'.succAbove j'.succAbove).det -
        (A.submatrix i.succAbove j'.succAbove).det *
          (A.submatrix i'.succAbove j.succAbove).det := by
  sorry

/-! ## Layer 2: bidiagonal factorization, initial-minor tests and density -/

/-- 2.1 The word `i_max` of Fomin–Zelevinsky for `(n + 1) × (n + 1)` matrices: the blocks
`[n - 1]`, `[n - 2, n - 1]`, …, `[0, 1, …, n - 1]` in this order, of total length
`n (n + 1) / 2`; for `n = 3` it is `[2, 1, 2, 0, 1, 2]`. -/
def imaxWord (n : ℕ) : List (Fin n) :=
  (List.range n).reverse.flatMap fun j => (List.finRange n).filter fun i => j ≤ (i : ℕ)

/-- 2.1 The product, in the order of the list, of the lower elementary bidiagonal matrices
`1 + t E_{i+1,i}` for the pairs `(i, t)` of `w`. -/
def lowerBidiagProd {n : ℕ} (w : List (Fin n × ℝ)) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ :=
  (w.map fun p => transvection p.1.succ p.1.castSucc p.2).prod

/-- 2.1 The product, in the order of the list, of the upper elementary bidiagonal matrices
`1 + t E_{i,i+1}` for the pairs `(i, t)` of `w`. -/
def upperBidiagProd {n : ℕ} (w : List (Fin n × ℝ)) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ :=
  (w.map fun p => transvection p.1.castSucc p.1.succ p.2).prod

/-- 2.1 The product map of the word `i_max`: lower factors along `imaxWord n` with parameters
`s`, then the diagonal `d`, then upper factors along `imaxWord n` with parameters `u`. -/
def imaxProduct {n : ℕ} (s : Fin (imaxWord n).length → ℝ) (d : Fin (n + 1) → ℝ)
    (u : Fin (imaxWord n).length → ℝ) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ :=
  lowerBidiagProd ((imaxWord n).zip (List.ofFn s)) * diagonal d *
    upperBidiagProd ((imaxWord n).zip (List.ofFn u))

/-- 2.1 A matrix is totally positive if and only if it is a product along `i_max` with all
parameters positive. -/
theorem isTotallyPos_iff_exists_imaxProduct {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) :
    IsTotallyPos A ↔
      ∃ (s : Fin (imaxWord n).length → ℝ) (d : Fin (n + 1) → ℝ)
        (u : Fin (imaxWord n).length → ℝ),
        (∀ i, 0 < s i) ∧ (∀ i, 0 < d i) ∧ (∀ i, 0 < u i) ∧ A = imaxProduct s d u := by
  sorry

/-- 2.2 The positive parameters of 2.1 are unique. -/
theorem imaxProduct_injective {n : ℕ} {s s' : Fin (imaxWord n).length → ℝ}
    {d d' : Fin (n + 1) → ℝ} {u u' : Fin (imaxWord n).length → ℝ}
    (hs : ∀ i, 0 < s i) (hd : ∀ i, 0 < d i) (hu : ∀ i, 0 < u i)
    (hs' : ∀ i, 0 < s' i) (hd' : ∀ i, 0 < d' i) (hu' : ∀ i, 0 < u' i)
    (h : imaxProduct s d u = imaxProduct s' d' u') :
    s = s' ∧ d = d' ∧ u = u' := by
  sorry

/-- 2.3 Whitney: every totally nonnegative matrix is a limit of totally positive matrices. -/
theorem mem_closure_isTotallyPos {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ}
    (hA : A.IsTotallyNonneg) : A ∈ closure {B : Matrix (Fin n) (Fin n) ℝ | IsTotallyPos B} := by
  sorry

/-- 2.4 Loewner–Whitney: every invertible totally nonnegative matrix is a product along `i_max`
with nonnegative bidiagonal parameters and a positive diagonal. -/
theorem exists_imaxProduct_of_isTotallyNonneg {n : ℕ} {A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ}
    (hA : A.IsTotallyNonneg) (hdet : A.det ≠ 0) :
    ∃ (s : Fin (imaxWord n).length → ℝ) (d : Fin (n + 1) → ℝ) (u : Fin (imaxWord n).length → ℝ),
      (∀ i, 0 ≤ s i) ∧ (∀ i, 0 < d i) ∧ (∀ i, 0 ≤ u i) ∧ A = imaxProduct s d u := by
  sorry

/-- 2.5 Gasca–Peña: a square matrix is totally positive if and only if all its initial minors
(solid minors whose first row or first column is the first one) are positive. -/
theorem isTotallyPos_iff_initialMinors_pos {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    IsTotallyPos A ↔
      ∀ ⦃m : ℕ⦄ (i₀ j₀ : ℕ) (hi : i₀ + m ≤ n) (hj : j₀ + m ≤ n), (i₀ = 0 ∨ j₀ = 0) →
        0 < (A.submatrix (intervalIndex i₀ hi) (intervalIndex j₀ hj)).det := by
  sorry

/-- 2.6 Gasca–Peña test for total nonnegativity: if every minor on the first `m` rows, every
minor on the first `m` columns is nonnegative and every leading principal minor is positive,
then the matrix is totally nonnegative. -/
theorem isTotallyNonneg_of_initialRowsCols {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ)
    (hrows : ∀ ⦃m : ℕ⦄ (hm : m ≤ n) ⦃cols : Fin m → Fin n⦄, StrictMono cols →
      0 ≤ (A.submatrix (Fin.castLE hm) cols).det)
    (hcols : ∀ ⦃m : ℕ⦄ (hm : m ≤ n) ⦃rows : Fin m → Fin n⦄, StrictMono rows →
      0 ≤ (A.submatrix rows (Fin.castLE hm)).det)
    (hlead : ∀ ⦃m : ℕ⦄ (hm : m ≤ n), 0 < (A.submatrix (Fin.castLE hm) (Fin.castLE hm)).det) :
    A.IsTotallyNonneg := by
  sorry

/-- 2.7 A triangular test: a lower triangular matrix whose minors on consecutive rows
`i₀, …, i₀ + m - 1` and the first `m` columns are all positive is totally nonnegative. -/
theorem isTotallyNonneg_of_lowerTriangular_of_initialColumnMinors_pos {n : ℕ}
    (L : Matrix (Fin n) (Fin n) ℝ) (hL : ∀ i j : Fin n, i < j → L i j = 0)
    (hpos : ∀ ⦃m : ℕ⦄ (i₀ : ℕ) (hi : i₀ + m ≤ n) (hm : m ≤ n),
      0 < (L.submatrix (intervalIndex i₀ hi) (Fin.castLE hm)).det) :
    L.IsTotallyNonneg := by
  sorry

/-! ## Layer 3: sign changes -/

/-- 3.1 The vector obtained from `x` by giving each zero entry the sign `+1` (where `e` is
`true`) or `-1` (where `e` is `false`). -/
def fillSigns {n : ℕ} (x : Fin n → ℝ) (e : Fin n → Bool) : Fin n → ℝ :=
  fun i => if x i = 0 then (if e i then 1 else -1) else x i

/-- 3.1 `S⁺(x)`: the maximal number of sign changes of `x` over all ways of giving its zero
entries a sign `±1`. -/
def maxSignVariations {n : ℕ} (x : Fin n → ℝ) : ℕ :=
  Finset.univ.sup fun e : Fin n → Bool => (List.ofFn (fillSigns x e)).signVariations

/-- 3.1 `S⁺(x) + S⁻(x̄) = n` for `x ∈ ℝⁿ⁺¹`, where `x̄ᵢ = (-1)ⁱ xᵢ`. -/
theorem maxSignVariations_add_signVariations_alternate {n : ℕ} (x : Fin (n + 1) → ℝ) :
    maxSignVariations x + (List.ofFn fun i : Fin (n + 1) => (-1) ^ (i : ℕ) * x i).signVariations
      = n := by
  sorry

/-- 3.2 Gantmacher–Krein: for a totally positive matrix and `x ≠ 0`, `S⁺(A x) ≤ S⁻(x)`. -/
theorem maxSignVariations_mulVec_le {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ}
    (hA : IsTotallyPos A) {x : Fin n → ℝ} (hx : x ≠ 0) :
    maxSignVariations (A *ᵥ x) ≤ (List.ofFn x).signVariations := by
  sorry

/-- 3.3 Schoenberg: a totally nonnegative matrix does not increase the number of sign changes,
`S⁻(A x) ≤ S⁻(x)`. -/
theorem signVariations_mulVec_le {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ}
    (hA : A.IsTotallyNonneg) (x : Fin n → ℝ) :
    (List.ofFn (A *ᵥ x)).signVariations ≤ (List.ofFn x).signVariations := by
  sorry

/-! ## Layer 4: partial Laplace expansions -/

/-- 4.1 Gantmacher–Krein and Fallat–Vishwakarma: for a totally nonnegative matrix, the partial
sums of the Laplace expansion of `det A` along row `i` alternate about their final value:
`(-1)^(i + 1 + l) (Σ_{k < l} a_{ik} (adj A)_{ki} - [i < l] det A) ≥ 0` for every `l`. -/
theorem partialLaplace_alternating {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ}
    (hA : A.IsTotallyNonneg) (i : Fin n) (l : ℕ) :
    0 ≤ (-1 : ℝ) ^ ((i : ℕ) + 1 + l) *
      ((∑ k ∈ Finset.univ.filter fun k : Fin n => (k : ℕ) < l, A i k * adjugate A k i) -
        if (i : ℕ) < l then A.det else 0) := by
  sorry

end TauCetiRoadmap.TotalNonnegativityAndBidiagonalFactorization
