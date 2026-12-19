import Mathlib

/-!
# Routh–Hurwitz and stable polynomials: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
results against the pinned Mathlib, each with `sorry`, together with the definitions they need;
every definition has a real body. Every headline of the README is statable at the pins and is
stated here.

A real polynomial `p` of degree `n` is written `a₀ Xⁿ + a₁ Xⁿ⁻¹ + ⋯ + aₙ`, so that `a_k` is
`p.coeff (p.natDegree - k)` and `a₀` is the leading coefficient. Roots are complex roots of
`p.map (algebraMap ℝ ℂ)`, counted with multiplicity. The headlines are the Routh step with its
count of roots (`routhReduce_rootCounts`), the Routh–Hurwitz criterion
(`isHurwitzStable_iff_hurwitzDeterminant_pos`) with Routh's count of right half-plane roots
(`rightRootCount_eq_signVariations`) and Orlando's formula (`hurwitzDeterminant_orlando`), the
Hermite–Biehler theorem (`isHurwitzStable_iff_isPositivePair`), the Schur–Cohn reduction for the
unit disc (`isSchurStablePoly_iff_schurCohnReduce`), and the matrix forms
(`isHurwitz_iff_hurwitzDeterminant_charpoly_pos`, `isSchurStable_iff_isHurwitz_cayley`).
-/

noncomputable section

open Polynomial Matrix ComplexConjugate

namespace TauCetiRoadmap.RouthHurwitzAndStablePolynomials

/-! ## Layer 1: stability and the Routh step -/

/-- 1.1 A real polynomial is Hurwitz stable when every complex root has negative real part. The
zero polynomial is not Hurwitz stable, since every complex number is a root of it. -/
def IsHurwitzStable (p : ℝ[X]) : Prop :=
  ∀ z : ℂ, (p.map (algebraMap ℝ ℂ)).IsRoot z → z.re < 0

/-- 1.1 (Stodola) If `p` is Hurwitz stable with positive leading coefficient, then every
coefficient of `p` up to its degree is positive. -/
theorem coeff_pos_of_isHurwitzStable {p : ℝ[X]} (hp : IsHurwitzStable p)
    (hlc : 0 < p.leadingCoeff) {k : ℕ} (hk : k ≤ p.natDegree) : 0 < p.coeff k := by
  sorry

/-- 1.2 The number of complex roots of `p` in the open right half-plane, with multiplicity. -/
def rightRootCount (p : ℝ[X]) : ℕ :=
  ((p.map (algebraMap ℝ ℂ)).roots.filter fun z => 0 < z.re).card

/-- 1.2 The number of complex roots of `p` in the open left half-plane, with multiplicity. -/
def leftRootCount (p : ℝ[X]) : ℕ :=
  ((p.map (algebraMap ℝ ℂ)).roots.filter fun z => z.re < 0).card

/-- 1.2 The multiset of complex roots of `p` on the imaginary axis. -/
def imagAxisRoots (p : ℝ[X]) : Multiset ℂ :=
  (p.map (algebraMap ℝ ℂ)).roots.filter fun z => z.re = 0

/-- 1.2 The part of `p` made of the monomials whose degree differs from `natDegree p` by an odd
number: `a₁ Xⁿ⁻¹ + a₃ Xⁿ⁻³ + ⋯`. -/
def routhTail (p : ℝ[X]) : ℝ[X] :=
  ∑ i ∈ (Finset.range p.natDegree).filter (fun i => Odd (p.natDegree - i)), C (p.coeff i) * X ^ i

/-- 1.2 The Routh step `p - (a₀ / a₁) X (a₁ Xⁿ⁻¹ + a₃ Xⁿ⁻³ + ⋯)`, which removes the leading
term of `p` and keeps `a₁` as the new leading coefficient. -/
def routhReduce (p : ℝ[X]) : ℝ[X] :=
  p - C (p.leadingCoeff / p.coeff (p.natDegree - 1)) * X * routhTail p

/-- 1.2 (Meinsma, Theorem 2.1) If `n ≥ 1` and `a₁ ≠ 0`, the Routh step lowers the degree by one,
keeps the roots on the imaginary axis with their multiplicities, and loses one root: in the left
half-plane when `a₀ a₁ > 0`, in the right half-plane when `a₀ a₁ < 0`. -/
theorem routhReduce_rootCounts {p : ℝ[X]} (hn : 1 ≤ p.natDegree)
    (ha : p.coeff (p.natDegree - 1) ≠ 0) :
    (routhReduce p).natDegree = p.natDegree - 1 ∧
      imagAxisRoots (routhReduce p) = imagAxisRoots p ∧
      rightRootCount p = rightRootCount (routhReduce p) +
        (if p.leadingCoeff * p.coeff (p.natDegree - 1) < 0 then 1 else 0) ∧
      leftRootCount p = leftRootCount (routhReduce p) +
        (if 0 < p.leadingCoeff * p.coeff (p.natDegree - 1) then 1 else 0) := by
  sorry

/-- 1.3 The coefficient `a_m` of `p`, indexed from the top by an integer `m`, and zero when
`m < 0` or `m > natDegree p`. -/
def hurwitzCoeff {R : Type*} [Semiring R] (p : R[X]) (m : ℤ) : R :=
  if 0 ≤ m ∧ m ≤ p.natDegree then p.coeff (p.natDegree - m.toNat) else 0

/-- 1.3 The `k × k` leading block of the Hurwitz matrix of `p`: its entry in row `i` and column
`j` (from `0`) is `a_(2j - i + 1)`, so the first rows are `a₁ a₃ a₅ …`, `a₀ a₂ a₄ …`,
`0 a₁ a₃ …`. -/
def leadingHurwitzMatrix {R : Type*} [CommRing R] (p : R[X]) (k : ℕ) :
    Matrix (Fin k) (Fin k) R :=
  Matrix.of fun i j => hurwitzCoeff p (2 * (j : ℤ) - i + 1)

/-- 1.3 The `k`-th Hurwitz determinant `Δ_k` of `p`; `Δ₀ = 1`. -/
def hurwitzDeterminant {R : Type*} [CommRing R] (p : R[X]) (k : ℕ) : R :=
  (leadingHurwitzMatrix p k).det

/-- 1.3 If `n ≥ 1` and `a₁ ≠ 0`, then `Δ_(k+1)(p) = a₁ Δ_k(q)` for the Routh step `q` of `p`
and every `k < n`. -/
theorem hurwitzDeterminant_routhReduce {p : ℝ[X]} (hn : 1 ≤ p.natDegree)
    (ha : p.coeff (p.natDegree - 1) ≠ 0) {k : ℕ} (hk : k < p.natDegree) :
    hurwitzDeterminant p (k + 1) =
      p.coeff (p.natDegree - 1) * hurwitzDeterminant (routhReduce p) k := by
  sorry

/-! ## Layer 2: Hurwitz determinants -/

/-- 2.1 (Routh–Hurwitz criterion) A real polynomial with positive leading coefficient is Hurwitz
stable exactly when its Hurwitz determinants `Δ₁, …, Δₙ` are all positive. -/
theorem isHurwitzStable_iff_hurwitzDeterminant_pos {p : ℝ[X]} (hlc : 0 < p.leadingCoeff) :
    IsHurwitzStable p ↔ ∀ k ∈ Finset.Icc 1 p.natDegree, 0 < hurwitzDeterminant p k := by
  sorry

/-- 2.2 (Routh's count, regular case) If `Δ₁, …, Δₙ` are all nonzero, then `p` has no root on
the imaginary axis, and its number of roots in the right half-plane is the number of sign
changes in `a₀, Δ₁, Δ₂ / Δ₁, …, Δₙ / Δₙ₋₁`. -/
theorem rightRootCount_eq_signVariations {p : ℝ[X]}
    (hΔ : ∀ k ∈ Finset.Icc 1 p.natDegree, hurwitzDeterminant p k ≠ 0) :
    imagAxisRoots p = 0 ∧
      rightRootCount p = (p.leadingCoeff :: (List.range p.natDegree).map
        fun k => hurwitzDeterminant p (k + 1) / hurwitzDeterminant p k).signVariations := by
  sorry

/-- 2.3 (Orlando's formula) For `p = a₀ (X - z₁) ⋯ (X - zₙ)` over a field with `a₀ ≠ 0`,
`Δₙ₋₁ = (-1)^(n(n-1)/2) a₀^(n-1) ∏_(i<j) (zᵢ + zⱼ)` and
`Δₙ = (-1)^(n(n+1)/2) a₀ⁿ z₁ ⋯ zₙ ∏_(i<j) (zᵢ + zⱼ)`. -/
theorem hurwitzDeterminant_orlando {K : Type*} [Field K] {n : ℕ} {a₀ : K} (ha₀ : a₀ ≠ 0)
    (z : Fin n → K) {p : K[X]} (hp : p = C a₀ * ∏ i, (X - C (z i))) :
    hurwitzDeterminant p (n - 1) =
        (-1) ^ (n * (n - 1) / 2) * a₀ ^ (n - 1) * ∏ i, ∏ j ∈ Finset.Ioi i, (z i + z j) ∧
      hurwitzDeterminant p n =
        (-1) ^ (n * (n + 1) / 2) * a₀ ^ n * (∏ i, z i) *
          ∏ i, ∏ j ∈ Finset.Ioi i, (z i + z j) := by
  sorry

/-- 2.4 A real quadratic with `a₀ > 0` is Hurwitz stable exactly when `a₁ > 0` and `a₂ > 0`. -/
theorem quadratic_isHurwitzStable_iff {a₀ a₁ a₂ : ℝ} (ha₀ : 0 < a₀) :
    IsHurwitzStable (C a₀ * X ^ 2 + C a₁ * X + C a₂) ↔ 0 < a₁ ∧ 0 < a₂ := by
  sorry

/-- 2.4 A real cubic with `a₀ > 0` is Hurwitz stable exactly when `a₁ > 0`, `a₃ > 0` and
`a₀ a₃ < a₁ a₂`. -/
theorem cubic_isHurwitzStable_iff {a₀ a₁ a₂ a₃ : ℝ} (ha₀ : 0 < a₀) :
    IsHurwitzStable (C a₀ * X ^ 3 + C a₁ * X ^ 2 + C a₂ * X + C a₃) ↔
      0 < a₁ ∧ 0 < a₃ ∧ a₀ * a₃ < a₁ * a₂ := by
  sorry

/-- 2.4 A real quartic with `a₀ > 0` is Hurwitz stable exactly when `a₁`, `a₂`, `a₄` are
positive and `a₀ a₃² + a₁² a₄ < a₁ a₂ a₃`, that is `Δ₃ > 0`. -/
theorem quartic_isHurwitzStable_iff {a₀ a₁ a₂ a₃ a₄ : ℝ} (ha₀ : 0 < a₀) :
    IsHurwitzStable (C a₀ * X ^ 4 + C a₁ * X ^ 3 + C a₂ * X ^ 2 + C a₃ * X + C a₄) ↔
      0 < a₁ ∧ 0 < a₂ ∧ 0 < a₄ ∧ a₀ * a₃ ^ 2 + a₁ ^ 2 * a₄ < a₁ * a₂ * a₃ := by
  sorry

/-! ## Layer 3: the Hermite–Biehler theorem -/

/-- 3.1 `(h, g)` is a positive pair: the leading coefficients have the same sign, and the roots
of `h` and `g` are real, simple, negative and alternate, the largest being a root of `h`. With
`N = natDegree h + natDegree g`, there are `N` negative reals `x₀ < ⋯ < x_(N-1)` such that `x_i`
is a root of `h` when `N - 1 - i` is even and a root of `g` otherwise. -/
def IsPositivePair (h g : ℝ[X]) : Prop :=
  0 < h.leadingCoeff * g.leadingCoeff ∧
    ∃ x : Fin (h.natDegree + g.natDegree) → ℝ, StrictMono x ∧ (∀ i, x i < 0) ∧
      ∀ i : Fin (h.natDegree + g.natDegree),
        (if Even (h.natDegree + g.natDegree - 1 - i) then h else g).IsRoot (x i)

/-- 3.1 (Stieltjes reduction, `deg h = deg g + 1`) With `c = lc h / lc g`, `(h, g)` is a positive
pair exactly when `c > 0` and `(h - c X g, g)` is one. -/
theorem isPositivePair_iff_of_natDegree_eq_succ {h g : ℝ[X]}
    (hd : h.natDegree = g.natDegree + 1) :
    IsPositivePair h g ↔ 0 < h.leadingCoeff / g.leadingCoeff ∧
      IsPositivePair (h - C (h.leadingCoeff / g.leadingCoeff) * X * g) g := by
  sorry

/-- 3.1 (Stieltjes reduction, `deg h = deg g ≥ 1`) With `c = lc g / lc h`, `(h, g)` is a positive
pair exactly when `c > 0` and `(h, g - c h)` is one. -/
theorem isPositivePair_iff_of_natDegree_eq {h g : ℝ[X]} (hd : h.natDegree = g.natDegree)
    (h1 : 1 ≤ h.natDegree) :
    IsPositivePair h g ↔ 0 < g.leadingCoeff / h.leadingCoeff ∧
      IsPositivePair h (g - C (g.leadingCoeff / h.leadingCoeff) * h) := by
  sorry

/-- 3.2 (Hermite–Biehler) Write `p(X) = h(X²) + X g(X²)`, so that `h = p.contract 2` and
`g = p.divX.contract 2`. A real polynomial of degree at least one is Hurwitz stable exactly when
`(h, g)` is a positive pair. -/
theorem isHurwitzStable_iff_isPositivePair {p : ℝ[X]} (hn : 1 ≤ p.natDegree) :
    IsHurwitzStable p ↔ IsPositivePair (p.contract 2) (p.divX.contract 2) := by
  sorry

/-! ## Layer 4: the unit disc -/

/-- 4.1 A complex polynomial is Schur stable when all its roots lie in the open unit disc. The
zero polynomial is not Schur stable. -/
def IsSchurStablePoly (p : ℂ[X]) : Prop :=
  ∀ z : ℂ, p.IsRoot z → ‖z‖ < 1

/-- 4.1 The Möbius transform `(X - 1)ⁿ p((X + 1)/(X - 1)) = ∑ c_k (X + 1)^k (X - 1)^(n - k)` of a
real polynomial `p = ∑ c_k X^k` of degree `n`, with `c_k = p.coeff k`. -/
def mobiusTransform (p : ℝ[X]) : ℝ[X] :=
  ∑ k ∈ Finset.range (p.natDegree + 1),
    C (p.coeff k) * (X + 1) ^ k * (X - 1) ^ (p.natDegree - k)

/-- 4.1 A real polynomial has all its roots in the open unit disc exactly when `p(1) ≠ 0` and
its Möbius transform is Hurwitz stable. -/
theorem isSchurStablePoly_map_iff_mobiusTransform (p : ℝ[X]) :
    IsSchurStablePoly (p.map (algebraMap ℝ ℂ)) ↔
      p.eval 1 ≠ 0 ∧ IsHurwitzStable (mobiusTransform p) := by
  sorry

/-- 4.2 The conjugate reciprocal `p* = Xⁿ conj(p(1 / conj X))` of a complex polynomial of degree
`n`: its coefficients are those of `p`, conjugated and in reverse order. -/
def conjReciprocal (p : ℂ[X]) : ℂ[X] :=
  (p.map (starRingEnd ℂ)).reverse

/-- 4.2 The Schur–Cohn transform `(conj(a₀) p - p(0) p*) / X`; the numerator has no constant
term. -/
def schurCohnReduce (p : ℂ[X]) : ℂ[X] :=
  (C (conj p.leadingCoeff) * p - C (p.coeff 0) * conjReciprocal p).divX

/-- 4.2 (Schur–Cohn) A complex polynomial of degree at least one has all its roots in the open
unit disc exactly when `‖p(0)‖ < ‖a₀‖` and its Schur–Cohn transform has all its roots there. -/
theorem isSchurStablePoly_iff_schurCohnReduce {p : ℂ[X]} (hn : 1 ≤ p.natDegree) :
    IsSchurStablePoly p ↔
      ‖p.coeff 0‖ < ‖p.leadingCoeff‖ ∧ IsSchurStablePoly (schurCohnReduce p) := by
  sorry

/-! ## Layer 5: matrices -/

section LinearSystemsAndControl

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- 5.1 (copied verbatim from LinearSystemsAndControl 5.1) `A` is Hurwitz when every complex
eigenvalue of `A` has negative real part. -/
def IsHurwitz (A : Matrix n n ℝ) : Prop :=
  ∀ μ ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)), μ.re < 0

/-- 5.1 (copied verbatim from LinearSystemsAndControl 5.1) `A` is Schur stable when every
complex eigenvalue of `A` has modulus less than one. -/
def IsSchurStable (A : Matrix n n ℝ) : Prop :=
  ∀ μ ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)), ‖μ‖ < 1

/-- 5.1 (matrix Routh–Hurwitz) A real square matrix is Hurwitz exactly when the Hurwitz
determinants `Δ₁, …, Δ_(card n)` of its characteristic polynomial are all positive. -/
theorem isHurwitz_iff_hurwitzDeterminant_charpoly_pos (A : Matrix n n ℝ) :
    IsHurwitz A ↔
      ∀ k ∈ Finset.Icc 1 (Fintype.card n), 0 < hurwitzDeterminant A.charpoly k := by
  sorry

/-- 5.1 (matrix Stodola) Every coefficient of the characteristic polynomial of a real Hurwitz
matrix is positive. -/
theorem charpoly_coeff_pos_of_isHurwitz {A : Matrix n n ℝ} (hA : IsHurwitz A) {k : ℕ}
    (hk : k ≤ Fintype.card n) : 0 < A.charpoly.coeff k := by
  sorry

/-- 5.2 (Cayley transform) A real square matrix `A` is Schur stable exactly when `A - 1` is
invertible and `(A - 1)⁻¹ (A + 1)` is Hurwitz. -/
theorem isSchurStable_iff_isHurwitz_cayley (A : Matrix n n ℝ) :
    IsSchurStable A ↔ IsUnit (A - 1).det ∧ IsHurwitz ((A - 1)⁻¹ * (A + 1)) := by
  sorry

end LinearSystemsAndControl

end TauCetiRoadmap.RouthHurwitzAndStablePolynomials
