import Mathlib

/-!
# Nonnegative polynomials and sums of squares: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states every target
of the roadmap against the pinned Mathlib, each with `sorry`, together with the few definitions
they need; every definition has a real body.

Polynomials are Mathlib's `MvPolynomial σ ℝ` (one variable: `Polynomial ℝ`). A sum of squares is
Mathlib's inductive predicate `IsSumSq`; where the number of squares or their supports matter, the
statement writes `f = ∑ i, q i ^ 2` over a finite family. Exponents `α : σ →₀ ℕ` are placed in
`σ → ℝ` by `exponentVector`, and the Newton polytope of `f` is the convex hull of the exponents of
its nonzero coefficients.
-/

noncomputable section

open MvPolynomial Finset

namespace TauCetiRoadmap.NonnegativePolynomialsAndSumsOfSquares

/-! ## Layer 1: Gram matrices and Newton polytopes -/

/-- 1.1 The Gram matrix criterion: `f` is a sum of squares of polynomials whose exponents lie in a
finite set `M` exactly when `f = ∑_{α, β ∈ M} Q_{αβ} x^{α + β}` for a positive semidefinite real
matrix `Q` indexed by `M`. -/
theorem exists_sum_sq_iff_exists_posSemidef {σ : Type*} (f : MvPolynomial σ ℝ)
    (M : Finset (σ →₀ ℕ)) :
    (∃ (m : ℕ) (q : Fin m → MvPolynomial σ ℝ), (∀ i, (q i).support ⊆ M) ∧ f = ∑ i, q i ^ 2) ↔
      ∃ Q : Matrix M M ℝ, Q.PosSemidef ∧
        f = ∑ α : M, ∑ β : M, monomial ((α : σ →₀ ℕ) + (β : σ →₀ ℕ)) (Q α β) :=
  sorry

/-- 1.2 The point `(α_j)_j` of `σ → ℝ` given by an exponent `α`. -/
def exponentVector {σ : Type*} (α : σ →₀ ℕ) : σ → ℝ := fun j => (α j : ℝ)

/-- 1.2 The Newton polytope of `f`: the convex hull of the exponents of its nonzero
coefficients. -/
def newtonPolytope {σ : Type*} (f : MvPolynomial σ ℝ) : Set (σ → ℝ) :=
  convexHull ℝ (exponentVector '' (f.support : Set (σ →₀ ℕ)))

/-- 1.2 Reznick's theorem on Newton polytopes: if `f = ∑_{k ∈ s} q_k²`, then twice every exponent
of every `q_k` lies in the Newton polytope of `f`, that is `New(q_k) ⊆ ½ New(f)`. -/
theorem two_smul_exponentVector_mem_newtonPolytope {σ ι : Type*} [Fintype σ] (s : Finset ι)
    (q : ι → MvPolynomial σ ℝ) {k : ι} (hk : k ∈ s) {α : σ →₀ ℕ} (hα : α ∈ (q k).support) :
    (2 : ℝ) • exponentVector α ∈ newtonPolytope (∑ i ∈ s, q i ^ 2) :=
  sorry

/-- 1.3 The number of squares: a sum of squares in `n` variables of degree at most `2d` is a sum
of `C(n + d, d)` squares of polynomials of degree at most `d`. -/
theorem exists_eq_sum_sq_choose {n d : ℕ} {f : MvPolynomial (Fin n) ℝ} (hf : IsSumSq f)
    (hd : f.totalDegree ≤ 2 * d) :
    ∃ q : Fin ((n + d).choose d) → MvPolynomial (Fin n) ℝ,
      (∀ i, (q i).totalDegree ≤ d) ∧ f = ∑ i, q i ^ 2 :=
  sorry

/-! ## Layer 2: Hilbert's cases in which nonnegative means sum of squares -/

/-- 2.1 A real polynomial in one variable that is nonnegative on `ℝ` is a sum of two squares of
polynomials of at most half its degree. -/
theorem exists_eq_sq_add_sq_of_nonneg {p : Polynomial ℝ} (hp : ∀ x : ℝ, 0 ≤ p.eval x) :
    ∃ a b : Polynomial ℝ, p = a ^ 2 + b ^ 2 ∧
      2 * a.natDegree ≤ p.natDegree ∧ 2 * b.natDegree ≤ p.natDegree :=
  sorry

/-- 2.2 Quadratic polynomials: a polynomial of total degree at most `2` that is nonnegative on
`σ → ℝ` is a sum of squares. -/
theorem isSumSq_of_totalDegree_le_two {σ : Type*} [Fintype σ] {f : MvPolynomial σ ℝ}
    (hf : f.totalDegree ≤ 2) (hnn : ∀ x : σ → ℝ, 0 ≤ eval x f) : IsSumSq f :=
  sorry

/-! ## Layer 3: nonnegative polynomials that are not sums of squares -/

/-- 3.1 The Motzkin polynomial `x²y²(x² + y² − 3) + 1 = x⁴y² + x²y⁴ − 3x²y² + 1`. -/
def motzkin : MvPolynomial (Fin 2) ℝ :=
  X 0 ^ 2 * X 1 ^ 2 * (X 0 ^ 2 + X 1 ^ 2 - 3) + 1

/-- 3.1 The Motzkin polynomial is not a sum of squares of polynomials. -/
theorem not_isSumSq_motzkin : ¬ IsSumSq motzkin :=
  sorry

/-- 3.2 The Choi–Lam form `S(x, y, z) = x⁴y² + y⁴z² + z⁴x² − 3x²y²z²`. -/
def choiLamS : MvPolynomial (Fin 3) ℝ :=
  X 0 ^ 4 * X 1 ^ 2 + X 1 ^ 4 * X 2 ^ 2 + X 2 ^ 4 * X 0 ^ 2 - 3 * X 0 ^ 2 * X 1 ^ 2 * X 2 ^ 2

/-- 3.2 The Choi–Lam form `S` is nonnegative and is not a sum of squares. -/
theorem choiLamS_nonneg_and_not_isSumSq :
    (∀ x : Fin 3 → ℝ, 0 ≤ eval x choiLamS) ∧ ¬ IsSumSq choiLamS :=
  sorry

/-- 3.3 Robinson's form `R(x, y, z) = x⁶ + y⁶ + z⁶ − (x⁴y² + x²y⁴ + x⁴z² + x²z⁴ + y⁴z² + y²z⁴)
+ 3x²y²z²`. -/
def robinson : MvPolynomial (Fin 3) ℝ :=
  X 0 ^ 6 + X 1 ^ 6 + X 2 ^ 6 -
    (X 0 ^ 4 * X 1 ^ 2 + X 0 ^ 2 * X 1 ^ 4 + X 0 ^ 4 * X 2 ^ 2 + X 0 ^ 2 * X 2 ^ 4 +
      X 1 ^ 4 * X 2 ^ 2 + X 1 ^ 2 * X 2 ^ 4) +
    3 * X 0 ^ 2 * X 1 ^ 2 * X 2 ^ 2

/-- 3.3 Robinson's form is nonnegative and is not a sum of squares. -/
theorem robinson_nonneg_and_not_isSumSq :
    (∀ x : Fin 3 → ℝ, 0 ≤ eval x robinson) ∧ ¬ IsSumSq robinson :=
  sorry

/-- 3.4 Hilbert's 1888 theorem, the negative half: for `n ≥ 3` and `2d ≥ 6`, and for `n ≥ 4` and
`2d ≥ 4`, some nonnegative form of degree `2d` in `n` variables is not a sum of squares. -/
theorem exists_nonneg_isHomogeneous_not_isSumSq {n d : ℕ}
    (h : (3 ≤ n ∧ 3 ≤ d) ∨ (4 ≤ n ∧ 2 ≤ d)) :
    ∃ f : MvPolynomial (Fin n) ℝ,
      f.IsHomogeneous (2 * d) ∧ (∀ x : Fin n → ℝ, 0 ≤ eval x f) ∧ ¬ IsSumSq f :=
  sorry

/-! ## Layer 4: Pólya's theorem -/

/-- 4.1 Pólya's theorem with the Powers–Reznick bound. Let `f` be a form of degree `d` in `n`
variables, `f = ∑_{|α| = d} a_α (d!/α!) x^α`, with `|a_α| ≤ L` and `f ≥ λ > 0` on the standard
simplex. If `d(d − 1)/2 · L < λ (N + d)`, every monomial of degree `N + d` has a positive
coefficient in `(x₁ + ⋯ + xₙ)^N f`. -/
theorem coeff_pos_of_lt {n d N : ℕ} {f : MvPolynomial (Fin n) ℝ} {L lam : ℝ}
    (hf : f.IsHomogeneous d) (hlam : 0 < lam)
    (hmin : ∀ x : Fin n → ℝ, (∀ i, 0 ≤ x i) → ∑ i, x i = 1 → lam ≤ eval x f)
    (hL : ∀ α : Fin n →₀ ℕ, |f.coeff α| ≤ L * Nat.multinomial Finset.univ α)
    (hN : (d * (d - 1) / 2 : ℝ) * L < lam * (N + d)) :
    ∀ β : Fin n →₀ ℕ, Finsupp.degree β = N + d → 0 < ((∑ i, X i) ^ N * f).coeff β :=
  sorry

/-- 4.2 Pólya's solution of Hilbert's 17th problem for even positive definite forms: if
`p(x) = f(x₁², …, xₙ²)` for a form `f` and `p > 0` away from the origin, then
`(x₁² + ⋯ + xₙ²)^N p` is a sum of squares for some `N`. -/
theorem exists_isSumSq_sum_sq_pow_mul {n d : ℕ} {f : MvPolynomial (Fin n) ℝ}
    (hf : f.IsHomogeneous d)
    (hpos : ∀ x : Fin n → ℝ, x ≠ 0 → 0 < eval x (aeval (fun i => X i ^ 2) f)) :
    ∃ N : ℕ,
      IsSumSq ((∑ i, (X i : MvPolynomial (Fin n) ℝ) ^ 2) ^ N * aeval (fun i => X i ^ 2) f) :=
  sorry

end TauCetiRoadmap.NonnegativePolynomialsAndSumsOfSquares
