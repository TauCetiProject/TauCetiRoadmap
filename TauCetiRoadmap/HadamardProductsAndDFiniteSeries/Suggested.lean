import Mathlib
import TauCeti.Algebra.Module.Torsion.Basic
import TauCeti.RingTheory.PowerSeries.DFinite.Basic
import TauCeti.RingTheory.PowerSeries.Derivative

/-!
# Hadamard products and D-finite series: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti, the statements of the README that
carry a Lean name, each with every conclusion the README attaches to it, together with the
definitions they need. Its theorems are of three kinds.

* The headline theorems, with `sorry`: the shift characterization of rational series (2.1,
  `Sequences.isRational_iff_finiteDimensional_shifts`); Hadamard products of rational series (2.2,
  `Sequences.IsRational.hadamard`); the closure of algebraic series under rescaling, inversion,
  substitution, differentiation and algebraic extension of the coefficient field (3.1);
  rational ⊙ algebraic (4.1, `Sequences.IsRational.isAlgebraic_hadamard`); the diagonal theorem
  (4.2, `MvPowerSeries.IsRational.isAlgebraic_diagonal`); D-finite iff P-recursive and termwise
  products (5.1, `PowerSeries.isDFinite_iff_isPRecursive`, `IsPRecursive.mul`); the orders of
  equations for sums and products (5.2, `PowerSeries.exists_equation_add_le`,
  `PowerSeries.exists_equation_mul_le`); and the closure theorems 6.1–6.3
  (`PowerSeries.IsDFinite.hadamard`, `PowerSeries.isDFinite_of_isAlgebraic`,
  `PowerSeries.exists_equation_le_natDegree`, `PowerSeries.IsDFinite.subst`).
* Supporting targets, with `sorry`, which the routes of the headline theorems use: the diagonals
  of `f(x) g(y)` and of `f(x y)` (1.2); arbitrary denominators and rescaling of rational series
  (2.1); the inverse, the one-variable case and the normal form of rational series in several
  variables (2.3); the binomial identity (4.1); and shifts, tails and partial sums of
  P-recursive sequences (5.1).
* Further targets, with `sorry`: the degree of an algebraic series and the iterated derivatives in
  `K(X)(f)` (3.2), the span and inhomogeneous characterizations of D-finiteness (5.3), and the
  inhomogeneous order bound (6.2).
* Proved API, which asks an implementer for nothing and fixes the intended forms: every other
  theorem of the file. These are the coefficient lemmas and the algebraic identities of the
  Hadamard product (1.1), the coefficient lemma, bundled form, unit and one-variable case of
  the diagonal (1.2), `Sequences.IsRational.map` (2.1), polynomials, sums, negatives and
  products of rational series in several variables (2.3), `Sequences.IsRational.isAlgebraic`
  (3.1), `isPRecursive_of_charP` (5.1), and `PowerSeries.isDFinite_of_charP`,
  `PowerSeries.IsDFinite.of_derivative` and `PowerSeries.mem_dfiniteSubalgebra` (5.2).

The README also names one-line consequences of these statements, in prose, which are not
stated here: sums, negation and scalar multiples of P-recursive sequences (5.1, from
`isDFinite_iff_isPRecursive` and Tau Ceti's closure lemmas); the subring of rational series in
several variables (2.3, from the closure items); the closure of the D-finite subalgebra under
Hadamard products and the rescaling of D-finite series (6.1, from `IsDFinite.hadamard` and
5.1); and the D-finiteness of rational series (6.2, from `Sequences.IsRational.isAlgebraic` and
`isDFinite_of_isAlgebraic`).

Conventions of the README are used throughout. Series are Mathlib's `PowerSeries` and
`MvPowerSeries`; a polynomial `p ∈ k[X]` acts on `K⟦X⟧` through Mathlib's algebra structure
`PowerSeries.algebraPolynomial`, so that algebraic series are `IsAlgebraic K[X] f` and D-finite
series are Tau Ceti's `PowerSeries.IsDFinite k f`; an equation of order `n` for `f` is a family
`p : Fin (n + 1) → k[X]` with `p (Fin.last n) ≠ 0` and `∑ i, p i • (d⁄dX)^[i] f = 0`, the form of
the body of `IsDFinite`. The rationality predicate of one-variable
series is a verbatim copy of the predicate of ClassicalArithmeticCompletion §2.26. Mathlib's
`PowerSeries.inv` is `0` on non-units and `PowerSeries.subst` is junk off `HasSubst`; every
statement that substitutes carries the hypothesis `constantCoeff g = 0`. Definitions carry no
`sorry`. The prototypes live in the namespace `TauCetiRoadmap.HadamardProductsAndDFiniteSeries`,
with Mathlib-style namespaces inside it; in Tau Ceti they live in the namespace `TauCeti`.
-/

noncomputable section

open scoped Polynomial
open scoped PowerSeries

namespace TauCetiRoadmap.HadamardProductsAndDFiniteSeries

/-! ## Copied from ClassicalArithmeticCompletion §2.26 -/

namespace Sequences

/-- Verbatim copy of `Sequences.IsRational` of ClassicalArithmeticCompletion §2.26: rationality
has a denominator invertible as a power series and no numerator-degree bound. -/
def IsRational {K : Type*} [Field K] (f : PowerSeries K) : Prop :=
  ∃ P Q : Polynomial K, Q.coeff 0 ≠ 0 ∧ f * (Q : PowerSeries K) = (P : PowerSeries K)

end Sequences

/-! ## Layer 1: Hadamard products and diagonals -/

namespace PowerSeries

open _root_.PowerSeries

section Hadamard

variable {R : Type*} [CommSemiring R]

/-- 1.1: the Hadamard product `∑ aₙ bₙ Xⁿ` of `f = ∑ aₙ Xⁿ` and `g = ∑ bₙ Xⁿ`. -/
def hadamard (f g : R⟦X⟧) : R⟦X⟧ :=
  mk fun n ↦ coeff n f * coeff n g

/-- 1.1: the coefficients of the Hadamard product. -/
@[simp]
theorem coeff_hadamard (f g : R⟦X⟧) (n : ℕ) :
    coeff n (hadamard f g) = coeff n f * coeff n g :=
  coeff_mk _ _

/-- 1.1: the Hadamard product as an `R`-bilinear map. -/
def hadamardBilin : R⟦X⟧ →ₗ[R] R⟦X⟧ →ₗ[R] R⟦X⟧ :=
  LinearMap.mk₂ R hadamard
    (fun f₁ f₂ g ↦ by ext n; simp [hadamard, add_mul])
    (fun c f g ↦ by ext n; simp [hadamard, mul_assoc])
    (fun f g₁ g₂ ↦ by ext n; simp [hadamard, mul_add])
    (fun c f g ↦ by ext n; simp [hadamard, mul_left_comm])

/-- 1.1: the bundled map computes the Hadamard product. -/
@[simp]
theorem hadamardBilin_apply (f g : R⟦X⟧) : hadamardBilin f g = hadamard f g :=
  rfl

/-- 1.1: commutativity. -/
theorem hadamard_comm (f g : R⟦X⟧) : hadamard f g = hadamard g f := by
  ext n; simp [mul_comm]

/-- 1.1: associativity. -/
theorem hadamard_assoc (f g h : R⟦X⟧) :
    hadamard (hadamard f g) h = hadamard f (hadamard g h) := by
  ext n; simp [mul_assoc]

/-- 1.1: the geometric series `∑ Xⁿ = (1 - X)⁻¹` is the identity of the Hadamard product. -/
theorem mk_one_hadamard (f : R⟦X⟧) : hadamard (mk 1) f = f := by
  ext n; simp

/-- 1.1: the constant series `1` is not the identity: it keeps only the constant term. -/
theorem one_hadamard (f : R⟦X⟧) : hadamard 1 f = C (constantCoeff f) := by
  ext n; simp [coeff_one, coeff_C]; split_ifs <;> simp_all

/-- 1.1: a monomial picks out one coefficient. -/
theorem monomial_hadamard (n : ℕ) (a : R) (f : R⟦X⟧) :
    hadamard (monomial n a) f = monomial n (a * coeff n f) := by
  ext k; by_cases h : k = n <;> simp [coeff_monomial, h]

/-- 1.1: the Hadamard product with the geometric series `∑ cⁿ Xⁿ` is the rescaling `f(c X)`. -/
theorem mk_pow_hadamard (c : R) (f : R⟦X⟧) : hadamard (mk (c ^ ·)) f = rescale c f := by
  ext n; simp

/-- 1.1: the Hadamard product with `∑ n Xⁿ` is the Euler operator `X d/dX`. -/
theorem mk_natCast_hadamard (f : R⟦X⟧) :
    hadamard (mk fun n ↦ (n : R)) f = X * d⁄dX f := by
  ext n; cases n <;> simp [coeff_derivative, mul_comm]

/-- 1.1: ring homomorphisms of the coefficients commute with Hadamard products. -/
theorem map_hadamard {S : Type*} [CommSemiring S] (φ : R →+* S) (f g : R⟦X⟧) :
    map φ (hadamard f g) = hadamard (map φ f) (map φ g) := by
  ext n; simp

end Hadamard

end PowerSeries

namespace MvPowerSeries

open _root_.MvPowerSeries

section Diagonal

variable {σ R : Type*} [Fintype σ] [CommSemiring R]

/-- 1.2: the diagonal `∑ₙ a(n, …, n) Xⁿ` of a power series in the finitely many variables `σ`. -/
def diagonal (F : MvPowerSeries σ R) : R⟦X⟧ :=
  PowerSeries.mk fun n ↦ coeff (∑ i, Finsupp.single i n) F

/-- 1.2: the coefficients of the diagonal. -/
@[simp]
theorem coeff_diagonal (F : MvPowerSeries σ R) (n : ℕ) :
    PowerSeries.coeff n (diagonal F) = coeff (∑ i, Finsupp.single i n) F :=
  PowerSeries.coeff_mk _ _

/-- 1.2: the diagonal as an `R`-linear map. -/
def diagonalLinearMap : MvPowerSeries σ R →ₗ[R] R⟦X⟧ where
  toFun := diagonal
  map_add' F G := by ext n; simp [diagonal]
  map_smul' c F := by ext n; simp [diagonal]

/-- 1.2: the bundled map computes the diagonal. -/
@[simp]
theorem diagonalLinearMap_apply (F : MvPowerSeries σ R) :
    diagonalLinearMap F = diagonal F :=
  rfl

/-- 1.2: the diagonal of `1` is `1` as soon as there is a variable. -/
theorem diagonal_one [Nonempty σ] : diagonal (1 : MvPowerSeries σ R) = 1 := by
  classical
  ext n
  have h : (∑ i : σ, Finsupp.single i n) = 0 ↔ n = 0 := by
    refine ⟨fun h ↦ ?_, by rintro rfl; simp⟩
    obtain ⟨i⟩ := ‹Nonempty σ›
    simpa using DFunLike.congr_fun h i
  rw [diagonal, PowerSeries.coeff_mk, MvPowerSeries.coeff_one, PowerSeries.coeff_one]
  simp only [h]

/-- 1.2: in one variable the diagonal is the identity. -/
@[simp]
theorem diagonal_powerSeries (f : R⟦X⟧) : diagonal (σ := Unit) f = f := by
  ext n; simp [diagonal]

/-- 1.2: the diagonal of `f(x) g(y)` is the Hadamard product `f ⊙ g`. -/
theorem diagonal_toMvPowerSeries_mul (f g : R⟦X⟧) :
    diagonal (f.toMvPowerSeries (0 : Fin 2) * g.toMvPowerSeries 1) =
      PowerSeries.hadamard f g := by
  sorry

end Diagonal

/-- 1.2: the diagonal of `f(x y)` is `f`. -/
theorem diagonal_subst_X_mul_X {R : Type*} [CommRing R] (f : R⟦X⟧) :
    diagonal (f.subst (X 0 * X 1 : MvPowerSeries (Fin 2) R)) = f := by
  sorry

end MvPowerSeries

/-! ## Layer 2: rational series -/

namespace Sequences

open _root_.PowerSeries

variable {K : Type*} [Field K]

/-- 2.1: any nonzero denominator gives rationality. -/
theorem isRational_iff_exists_ne_zero {f : K⟦X⟧} :
    IsRational f ↔ ∃ P Q : K[X], Q ≠ 0 ∧ f * (Q : K⟦X⟧) = (P : K⟦X⟧) := by
  sorry

/-- 2.1: a series is rational exactly when its shifts `∑ₙ aₙ₊ₘ Xⁿ` span a
finite-dimensional space. -/
theorem isRational_iff_finiteDimensional_shifts {f : K⟦X⟧} :
    IsRational f ↔ FiniteDimensional K
      (Submodule.span K (Set.range fun m : ℕ ↦ mk fun n ↦ coeff (n + m) f)) := by
  sorry

/-- 2.1: rationality is preserved by field homomorphisms of the coefficients. -/
theorem IsRational.map {L : Type*} [Field L] (φ : K →+* L) {f : K⟦X⟧} (hf : IsRational f) :
    IsRational (_root_.PowerSeries.map φ f) := by
  obtain ⟨P, Q, hQ, h⟩ := hf
  refine ⟨P.map φ, Q.map φ, by simpa using hQ, ?_⟩
  rw [Polynomial.polynomial_map_coe, Polynomial.polynomial_map_coe, ← map_mul, h]

/-- 2.1: rationality is preserved by rescaling `f(a X)`. -/
theorem IsRational.rescale (a : K) {f : K⟦X⟧} (hf : IsRational f) :
    IsRational (_root_.PowerSeries.rescale a f) := by
  sorry

/-- 2.2: the Hadamard product of two rational series is rational. -/
theorem IsRational.hadamard {f g : K⟦X⟧} (hf : IsRational f) (hg : IsRational g) :
    IsRational (PowerSeries.hadamard f g) := by
  sorry

end Sequences

namespace MvPowerSeries

open _root_.MvPowerSeries

variable {σ K : Type*} [Field K]

/-- 2.3: a power series in the variables `σ` is rational if `Q F = P` for polynomials `P`, `Q`
with `Q ≠ 0`, that is, if it represents a rational function. -/
def IsRational (F : MvPowerSeries σ K) : Prop :=
  ∃ P Q : MvPolynomial σ K, Q ≠ 0 ∧ (Q : MvPowerSeries σ K) * F = P

/-- 2.3: polynomials are rational. -/
theorem isRational_coe (P : MvPolynomial σ K) : IsRational (P : MvPowerSeries σ K) := by
  exact ⟨P, 1, one_ne_zero, by simp⟩

/-- 2.3: sums of rational series are rational. -/
theorem IsRational.add {F G : MvPowerSeries σ K} (hF : IsRational F) (hG : IsRational G) :
    IsRational (F + G) := by
  obtain ⟨P₁, Q₁, hQ₁, h₁⟩ := hF
  obtain ⟨P₂, Q₂, hQ₂, h₂⟩ := hG
  refine ⟨P₁ * Q₂ + Q₁ * P₂, Q₁ * Q₂, mul_ne_zero hQ₁ hQ₂, ?_⟩
  simp only [MvPolynomial.coe_add, MvPolynomial.coe_mul, ← h₁, ← h₂]
  ring

/-- 2.3: negatives of rational series are rational. -/
theorem IsRational.neg {F : MvPowerSeries σ K} (hF : IsRational F) : IsRational (-F) := by
  obtain ⟨P, Q, hQ, h⟩ := hF
  refine ⟨-P, Q, hQ, ?_⟩
  rw [mul_neg, h]
  exact (map_neg (MvPolynomial.coeToMvPowerSeries.ringHom (R := K)) P).symm

/-- 2.3: products of rational series are rational. -/
theorem IsRational.mul {F G : MvPowerSeries σ K} (hF : IsRational F) (hG : IsRational G) :
    IsRational (F * G) := by
  obtain ⟨P₁, Q₁, hQ₁, h₁⟩ := hF
  obtain ⟨P₂, Q₂, hQ₂, h₂⟩ := hG
  refine ⟨P₁ * P₂, Q₁ * Q₂, mul_ne_zero hQ₁ hQ₂, ?_⟩
  simp only [MvPolynomial.coe_mul, ← h₁, ← h₂]
  ring

/-- 2.3: Mathlib's inverse (`0` off the units) of a rational series is rational. -/
theorem IsRational.inv {F : MvPowerSeries σ K} (hF : IsRational F) : IsRational F⁻¹ := by
  sorry

/-- 2.3: a one-variable series placed in the variable `i` is rational exactly when it is
rational in the sense of ClassicalArithmeticCompletion §2.26. -/
theorem isRational_toMvPowerSeries_iff (i : σ) {f : K⟦X⟧} :
    IsRational (f.toMvPowerSeries i) ↔ Sequences.IsRational f := by
  sorry

end MvPowerSeries

/-! ## Layer 3: algebraic series -/

/-- 3.1: rational series are algebraic. -/
theorem Sequences.IsRational.isAlgebraic {K : Type*} [Field K] {f : PowerSeries K}
    (hf : Sequences.IsRational f) : IsAlgebraic K[X] f := by
  obtain ⟨P, Q, hQ, h⟩ := hf
  refine ⟨Polynomial.C Q * Polynomial.X - Polynomial.C P, fun h0 ↦ hQ ?_, ?_⟩
  · have h1 := congrArg (fun p ↦ p.coeff 1) h0
    simp only [Polynomial.coeff_sub, Polynomial.coeff_C_mul, Polynomial.coeff_X_one, mul_one,
      Polynomial.coeff_C_succ, sub_zero, Polynomial.coeff_zero] at h1
    simp [h1]
  · rw [map_sub, map_mul, Polynomial.aeval_C, Polynomial.aeval_C, Polynomial.aeval_X,
      PowerSeries.algebraMap_apply', PowerSeries.algebraMap_apply', Algebra.algebraMap_self,
      PowerSeries.map_id, id, id, mul_comm, h, sub_self]

namespace PowerSeries

open _root_.PowerSeries

variable {K : Type*} [Field K]

/-- 3.1: rescaling `g(a X)` preserves algebraicity, for every `a`, including `a = 0`. -/
theorem isAlgebraic_rescale (a : K) {g : K⟦X⟧} (hg : IsAlgebraic K[X] g) :
    IsAlgebraic K[X] (rescale a g) := by
  sorry

/-- 3.1: Mathlib's inverse (`0` off the units) of an algebraic series is algebraic. -/
theorem isAlgebraic_inv {g : K⟦X⟧} (hg : IsAlgebraic K[X] g) : IsAlgebraic K[X] g⁻¹ := by
  sorry

/-- 3.1: substituting an algebraic series with zero constant term into an algebraic series gives
an algebraic series. -/
theorem isAlgebraic_subst {g h : K⟦X⟧} (hg : IsAlgebraic K[X] g) (hh : IsAlgebraic K[X] h)
    (hh₀ : constantCoeff h = 0) : IsAlgebraic K[X] (g.subst h) := by
  sorry

/-- 3.1: in characteristic zero the derivative of an algebraic series is algebraic. -/
theorem isAlgebraic_derivative [CharZero K] {g : K⟦X⟧} (hg : IsAlgebraic K[X] g) :
    IsAlgebraic K[X] (d⁄dX g) := by
  sorry

/-- 3.1: algebraicity is invariant under an algebraic extension of the coefficient field. -/
theorem isAlgebraic_map_algebraMap_iff {L : Type*} [Field L] [Algebra K L]
    [Algebra.IsAlgebraic K L] {g : K⟦X⟧} :
    IsAlgebraic L[X] (map (algebraMap K L) g) ↔ IsAlgebraic K[X] g := by
  sorry

/-! ## Layer 4: algebraic Hadamard products and diagonals -/

/-- 4.1: `m! (∑ C(m + n, m) aⁿ Xⁿ ⊙ g) = (d/dX)ᵐ (Xᵐ g(a X))`, over every commutative ring. -/
theorem factorial_smul_hadamard_mk_choose {R : Type*} [CommRing R] (m : ℕ) (a : R)
    (g : R⟦X⟧) :
    (m.factorial : R) • hadamard (mk fun n ↦ ((m + n).choose m : R) * a ^ n) g =
      (d⁄dX)^[m] (X ^ m * rescale a g) := by
  sorry

end PowerSeries

/-- 4.1: in characteristic zero, the Hadamard product of a rational and an algebraic series is
algebraic. -/
theorem Sequences.IsRational.isAlgebraic_hadamard {K : Type*} [Field K] [CharZero K]
    {f g : PowerSeries K} (hf : Sequences.IsRational f) (hg : IsAlgebraic K[X] g) :
    IsAlgebraic K[X] (PowerSeries.hadamard f g) := by
  sorry

/-- 4.2: over every field, the diagonal of a rational series in two variables is algebraic. -/
theorem MvPowerSeries.IsRational.isAlgebraic_diagonal {K : Type*} [Field K]
    {F : _root_.MvPowerSeries (Fin 2) K} (hF : MvPowerSeries.IsRational F) :
    IsAlgebraic K[X] (MvPowerSeries.diagonal F) := by
  sorry

/-! ## Layer 5: P-recursive sequences and D-finite series -/

section PRecursive

variable (k : Type*) {K : Type*} [Field k] [CommRing K] [Algebra k K]

/-- 5.1: a sequence is P-recursive over `k` if `∑ i ≤ r, qᵢ(n) a(n + i) = 0` for every `n`, with
`qᵢ ∈ k[X]` and `q_r ≠ 0`, the polynomials evaluated at `(n : k)`. -/
def IsPRecursive (a : ℕ → K) : Prop :=
  ∃ (r : ℕ) (q : Fin (r + 1) → k[X]), q (Fin.last r) ≠ 0 ∧
    ∀ n : ℕ, ∑ i, (q i).eval (n : k) • a (n + i) = 0

variable {k}

/-- 5.1: termwise products of P-recursive sequences are P-recursive. -/
theorem IsPRecursive.mul {a b : ℕ → K} (ha : IsPRecursive k a) (hb : IsPRecursive k b) :
    IsPRecursive k (a * b) := by
  sorry

/-- 5.1: a sequence is P-recursive exactly when its shift is. -/
theorem isPRecursive_shift_iff {a : ℕ → K} :
    IsPRecursive k (fun n ↦ a (n + 1)) ↔ IsPRecursive k a := by
  sorry

/-- 5.1: P-recursiveness depends only on the tail of the sequence. -/
theorem IsPRecursive.congr_eventuallyEq {a b : ℕ → K} (ha : IsPRecursive k a)
    (hab : a =ᶠ[Filter.atTop] b) : IsPRecursive k b := by
  sorry

/-- 5.1: partial sums of a P-recursive sequence are P-recursive. -/
theorem IsPRecursive.sum_range {a : ℕ → K} (ha : IsPRecursive k a) :
    IsPRecursive k fun n ↦ ∑ j ∈ Finset.range (n + 1), a j := by
  sorry

/-- 5.1: over a field of characteristic `p`, every sequence is P-recursive. -/
theorem isPRecursive_of_charP (p : ℕ) [Fact p.Prime] [CharP k p] (a : ℕ → K) :
    IsPRecursive k a := by
  refine ⟨0, fun _ ↦ Polynomial.X ^ p - Polynomial.X, ?_, fun n ↦ ?_⟩
  · exact Polynomial.X_pow_sub_X_ne_zero (Fact.out : p.Prime).one_lt
  · have h : (n : k) ^ p = n := by
      have h := congrArg (ZMod.castHom (dvd_refl p) k) (ZMod.pow_card (n : ZMod p))
      rwa [map_pow, map_natCast] at h
    simp [h]

end PRecursive

namespace PowerSeries

open _root_.PowerSeries

section DFinite

variable {k K : Type*} [Field k] [CommRing K] [Algebra k K]

/-- 5.1: a series is D-finite over `k` exactly when its coefficient sequence is P-recursive over
`k`, over every field `k` and every commutative `k`-algebra `K`. -/
theorem isDFinite_iff_isPRecursive {f : K⟦X⟧} :
    IsDFinite k f ↔ IsPRecursive k (fun n ↦ coeff n f) := by
  sorry

/-- 5.2: over a field of characteristic `p`, every series is D-finite, since `(d/dX)ᵖ = 0`. -/
theorem isDFinite_of_charP (p : ℕ) [Fact p.Prime] [CharP k p] (f : K⟦X⟧) : IsDFinite k f := by
  have hp : (d⁄dX)^[p] f = 0 := by
    ext n
    have : (p : K) = 0 := by
      rw [← map_natCast (algebraMap k K), CharP.cast_eq_zero, map_zero]
    obtain ⟨c, hc⟩ := Nat.factorial_dvd_ascFactorial (n + 1) p
    obtain ⟨d, hd⟩ := (Fact.out : p.Prime).dvd_factorial.mpr le_rfl
    simp [coeff_iterate_derivative, hc, hd, this]
  refine ⟨p, fun i ↦ if i = Fin.last p then 1 else 0, by simp, ?_⟩
  rw [Fin.sum_univ_castSucc]
  simp [hp, Fin.castSucc_ne_last]

/-- 5.2: a series whose derivative is D-finite is D-finite (closure under integration). -/
theorem IsDFinite.of_derivative {f : K⟦X⟧} (hf : IsDFinite k (d⁄dX f)) : IsDFinite k f := by
  obtain ⟨n, p, hp, h⟩ := hf
  refine ⟨n + 1, Fin.cons 0 p, by simpa [Fin.last, Fin.cons] using hp, ?_⟩
  rw [Fin.sum_univ_succ]
  simpa using h

variable (k K) in
/-- 5.2: the D-finite series form a `k`-subalgebra of `K⟦X⟧`. -/
def dfiniteSubalgebra : Subalgebra k K⟦X⟧ where
  carrier := {f | IsDFinite k f}
  mul_mem' hf hg := hf.mul hg
  add_mem' hf hg := hf.add hg
  algebraMap_mem' c := by
    have h := isDFinite_algebraMap (k := k) (K := K) (Polynomial.C c)
    rwa [← Polynomial.algebraMap_eq, ← IsScalarTower.algebraMap_apply] at h

/-- 5.2: membership in the D-finite subalgebra. -/
@[simp]
theorem mem_dfiniteSubalgebra {f : K⟦X⟧} : f ∈ dfiniteSubalgebra k K ↔ IsDFinite k f :=
  Iff.rfl

/-- 5.2: if `f` and `g` satisfy equations of orders `r` and `s`, then `f + g` satisfies an
equation of order at most `r + s`. -/
theorem exists_equation_add_le {f g : K⟦X⟧} {r s : ℕ} {p : Fin (r + 1) → k[X]}
    {q : Fin (s + 1) → k[X]} (hp : p (Fin.last r) ≠ 0) (hpf : ∑ i, p i • (d⁄dX)^[i] f = 0)
    (hq : q (Fin.last s) ≠ 0) (hqg : ∑ j, q j • (d⁄dX)^[j] g = 0) :
    ∃ n ≤ r + s, ∃ c : Fin (n + 1) → k[X], c (Fin.last n) ≠ 0 ∧
      ∑ i, c i • (d⁄dX)^[i] (f + g) = 0 := by
  sorry

/-- 5.2: if `f` and `g` satisfy equations of orders `r` and `s`, then `f * g` satisfies an
equation of order at most `r * s`. -/
theorem exists_equation_mul_le {f g : K⟦X⟧} {r s : ℕ} {p : Fin (r + 1) → k[X]}
    {q : Fin (s + 1) → k[X]} (hp : p (Fin.last r) ≠ 0) (hpf : ∑ i, p i • (d⁄dX)^[i] f = 0)
    (hq : q (Fin.last s) ≠ 0) (hqg : ∑ j, q j • (d⁄dX)^[j] g = 0) :
    ∃ n ≤ r * s, ∃ c : Fin (n + 1) → k[X], c (Fin.last n) ≠ 0 ∧
      ∑ i, c i • (d⁄dX)^[i] (f * g) = 0 := by
  sorry

/-! ## Layer 6: closure theorems for D-finite series -/

/-- 6.1: the Hadamard product of two D-finite series is D-finite. -/
theorem IsDFinite.hadamard {f g : K⟦X⟧} (hf : IsDFinite k f) (hg : IsDFinite k g) :
    IsDFinite k (PowerSeries.hadamard f g) := by
  sorry

end DFinite

variable {K : Type*} [Field K]

/-- 6.2: over every field, algebraic series are D-finite. -/
theorem isDFinite_of_isAlgebraic {f : K⟦X⟧} (hf : IsAlgebraic K[X] f) : IsDFinite K f := by
  sorry

/-- 6.2: in characteristic zero, a series annihilated by a nonzero `P ∈ K[X][Y]` of degree `d` in
`Y` satisfies an equation of order at most `d`. -/
theorem exists_equation_le_natDegree [CharZero K] {f : K⟦X⟧} {P : K[X][X]} (hP : P ≠ 0)
    (hPf : Polynomial.aeval f P = 0) :
    ∃ n ≤ P.natDegree, ∃ c : Fin (n + 1) → K[X], c (Fin.last n) ≠ 0 ∧
      ∑ i, c i • (d⁄dX)^[i] f = 0 := by
  sorry

/-- 6.3: substituting an algebraic series with zero constant term into a D-finite series gives a
D-finite series, over every field. -/
theorem IsDFinite.subst {f g : K⟦X⟧} (hf : IsDFinite K f) (hg : IsAlgebraic K[X] g)
    (hg₀ : constantCoeff g = 0) : IsDFinite K (f.subst g) := by
  sorry

end PowerSeries

/-! ## Additions: the normal form in several variables (2.3), the degree of an algebraic series
(3.2), spans of derivatives and inhomogeneous equations (5.3), the inhomogeneous order bound
(6.2) -/

namespace MvPowerSeries

open _root_.MvPowerSeries

/-- 2.3: in finitely many variables, a rational series has a denominator with nonzero constant
coefficient. -/
theorem IsRational.exists_constantCoeff_ne_zero {σ K : Type*} [Field K] [Finite σ]
    {F : MvPowerSeries σ K} (hF : IsRational F) :
    ∃ P Q : MvPolynomial σ K, MvPolynomial.constantCoeff Q ≠ 0 ∧
      (Q : MvPowerSeries σ K) * F = P := by
  sorry

end MvPowerSeries

namespace PowerSeries

open _root_.PowerSeries
open scoped RatFunc LaurentSeries

variable {K : Type*} [Field K]

/-- 3.2: the degree of an algebraic series: the degree of its minimal polynomial over `K(X)`,
read in `K⸨X⸩`; `0` for a transcendental series. -/
def algDegree (f : K⟦X⟧) : ℕ :=
  (minpoly (RatFunc K) (f : K⸨X⸩)).natDegree

/-- 3.2: the degree is positive exactly for algebraic series. -/
theorem algDegree_pos_iff {f : K⟦X⟧} : 0 < algDegree f ↔ IsAlgebraic K[X] f := by
  sorry

/-- 3.2: the degree is the degree of the field `K(X)(f)` over `K(X)`. -/
theorem algDegree_eq_finrank {f : K⟦X⟧} (hf : IsAlgebraic K[X] f) :
    algDegree f =
      Module.finrank (RatFunc K) (IntermediateField.adjoin (RatFunc K) {(f : K⸨X⸩)}) := by
  sorry

/-- 3.2: every nonzero annihilator in `K[X][Y]` has degree at least the degree. -/
theorem algDegree_le_natDegree {f : K⟦X⟧} {P : K[X][X]} (hP : P ≠ 0)
    (hPf : Polynomial.aeval f P = 0) : algDegree f ≤ P.natDegree := by
  sorry

/-- 3.2: some nonzero annihilator in `K[X][Y]` has degree exactly the degree. -/
theorem exists_natDegree_eq_algDegree {f : K⟦X⟧} (hf : IsAlgebraic K[X] f) :
    ∃ P : K[X][X], P ≠ 0 ∧ Polynomial.aeval f P = 0 ∧ P.natDegree = algDegree f := by
  sorry

/-- 3.2: the series of degree one are the rational series. -/
theorem algDegree_eq_one_iff {f : K⟦X⟧} : algDegree f = 1 ↔ Sequences.IsRational f := by
  sorry

/-- 3.2, (6.12): in characteristic zero every iterated derivative of an algebraic series lies in
`K(X)(f)`. -/
theorem iterate_derivative_mem_adjoin [CharZero K] {f : K⟦X⟧} (hf : IsAlgebraic K[X] f) (i : ℕ) :
    (((d⁄dX)^[i] f : K⟦X⟧) : K⸨X⸩) ∈ IntermediateField.adjoin (RatFunc K) {(f : K⸨X⸩)} := by
  sorry

/-- 5.3: D-finite exactly when the derivatives span a finite-dimensional `K(X)`-space. -/
theorem isDFinite_iff_finiteDimensional_span {f : K⟦X⟧} :
    IsDFinite K f ↔ FiniteDimensional (RatFunc K)
      (Submodule.span (RatFunc K) (Set.range fun i : ℕ => (((d⁄dX)^[i] f : K⟦X⟧) : K⸨X⸩))) := by
  sorry

/-- 5.3: D-finite exactly when an inhomogeneous equation with polynomial right side holds. -/
theorem isDFinite_iff_exists_inhomogeneous {f : K⟦X⟧} :
    IsDFinite K f ↔ ∃ (n : ℕ) (q : Fin (n + 1) → K[X]) (p : K[X]), q (Fin.last n) ≠ 0 ∧
      ∑ i, q i • (d⁄dX)^[i] f = (p : K⟦X⟧) := by
  sorry

/-- 6.2: in characteristic zero, a series annihilated by a nonzero `P ∈ K[X][Y]` of degree `d`
satisfies an inhomogeneous equation of order less than `d`. -/
theorem exists_inhomogeneous_equation_lt_natDegree [CharZero K] {f : K⟦X⟧} {P : K[X][X]}
    (hP : P ≠ 0) (hPf : Polynomial.aeval f P = 0) :
    ∃ n < P.natDegree, ∃ (c : Fin (n + 1) → K[X]) (p : K[X]), c (Fin.last n) ≠ 0 ∧
      ∑ i, c i • (d⁄dX)^[i] f = (p : K⟦X⟧) := by
  sorry

end PowerSeries

-- Names of the pinned Tau Ceti that the README cites.

#check @PowerSeries.IsDFinite
#check @PowerSeries.isDFinite_iff_exists_smul_iterate_mem_span
#check @PowerSeries.isDFinite_iff_not_linearIndependent
#check @PowerSeries.IsDFinite.add
#check @PowerSeries.IsDFinite.neg
#check @PowerSeries.IsDFinite.mul
#check @PowerSeries.isDFinite_polynomial
#check @PowerSeries.isDFinite_algebraMap
#check @PowerSeries.isDFinite_exp
#check @PowerSeries.smul_derivative_mem
#check @Submodule.exists_smul_mem_of_forall_exists_smul_mem

-- Names of the pinned Mathlib that the README cites.

#check @PowerSeries.mk
#check @PowerSeries.coeff_mk
#check @PowerSeries.rescale
#check @PowerSeries.coeff_rescale
#check @PowerSeries.coeff_monomial
#check @PowerSeries.map
#check @PowerSeries.coeff_map
#check @PowerSeries.coeff_derivative
#check @PowerSeries.coeff_iterate_derivative
#check @PowerSeries.subst
#check @PowerSeries.HasSubst
#check @PowerSeries.derivative_subst
#check @PowerSeries.substAlgHom
#check @PowerSeries.toMvPowerSeries
#check @PowerSeries.algebraPolynomial
#check @PowerSeries.inv_eq_zero
#check @MvPowerSeries.inv_eq_zero
#check @MvPowerSeries.coeff_mul
#check @MvPowerSeries.coeff_one
#check @MvPowerSeries.rename
#check @MvPolynomial.rename
#check @IsAlgebraic
#check @Subalgebra.algebraicClosure
#check @IsAlgebraic.ringHom_of_comp_eq
#check @IsAlgebraic.restrictScalars
#check @IsAlgebraic.restrictScalars_of_isIntegral
#check @isAlgebraic_algHom_iff
#check @IsAlgebraic.isIntegral
#check @IsIntegral.isUnit
#check @AlgebraicClosure
#check @IsAlgClosed
#check @Algebra.IsIntegral
#check @Polynomial.Monic
#check @Polynomial.coeff_map
#check @Polynomial.reverse
#check @Polynomial.compRingHom
#check @Polynomial.derivative
#check @Polynomial.taylor
#check @Polynomial.pow_mul_divByMonic_rootMultiplicity_eq
#check @PowerSeries.exists_isWeierstrassFactorization
#check @PowerSeries.IsWeierstrassDivisorAt.isWeierstrassDivisionAt_div_mod
#check @PowerSeries.IsWeierstrassDivisorAt.eq_of_mul_add_eq_mul_add
#check @PowerSeries.maximalIdeal_eq_span_X
#check @IsAdicComplete
#check @Submodule.map₂
#check @linearIndependent_le_span'
#check @Nat.factorial_dvd_ascFactorial
#check @ZMod.pow_card
#check @PowerSeries.inv
#check @MvPowerSeries.inv
#check @minpoly
#check @minpoly.dvd
#check @IntermediateField.adjoin.finrank
#check @IsFractionRing.isAlgebraic_iff
#check @RatFunc.liftAlgebra
#check @Ideal.iInf_pow_eq_bot_of_isLocalRing
#check @Localization.AtPrime

end TauCetiRoadmap.HadamardProductsAndDFiniteSeries
