import Mathlib
import TauCeti.Geometry.Toric.Algebraic.Fan.Basic
import TauCeti.Geometry.Toric.Algebraic.Ray.Primitive
import TauCeti.Geometry.Convex.Cone.LatticePoints
import TauCeti.Algebra.LinearRecurrence.ClosedForm

/-!
# Quasipolynomials, linear Diophantine equations and Ehrhart theory: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each target with `sorry`: the involution
`x ↦ 1/x` of `RatFunc K` and of the fraction field of `MvPolynomial σ K`, the value of a rational
series as a rational function, and the polynomial reciprocity of EC1 Lemma 3.15.11 (§1.1); the
unique extension of shift-annihilated sequences from `ℕ` to `ℤ` (§1.2); the exceptional
correction and EC1 Prop 4.2.2 (§1.3); Popoviciu's reciprocity in cleared and rational-function
form (§1.4); the subalgebra of quasipolynomials of quasiperiod `N` with its constituents (§2.1);
the denominator `(1 − x^N)^(d+1)` (§2.2); triangulations of a toric cone as simplicial fans and
the Möbius function of their face posets (§§3.2–3.3); the solution monoid and solution cone of an
integer matrix (§4.1) and the decomposition (4.17) (§4.2); simplicial monoids and Cor 4.5.8
(§5.1); completely fundamental elements and Theorem 4.5.11 (§5.2); Stanley's reciprocity theorem
4.5.14 (§6.1); rational polytopes, Ehrhart counts, Theorems 4.6.8 and 4.6.9 and Cor 4.6.11
(§§7.1–7.3); magic-square counts (§8.1) and Props 4.6.2 and 4.6.4 (§8.3).

Not statable at the pins, and therefore not stated: anything phrased through Mathlib's
`IsPolytope` (it lands in Mathlib after the pin; `IsRationalPolytope` below is the equivalent
local form the README asks for at the pin). Stated only in the README: the relative volume of
§7.4 and Prop 4.6.13, whose definition is through a `ℤ`-basis of the lattice of the affine span,
and the Birkhoff polytope of §8.2.

Every definition below is complete; only theorems carry `sorry`.
-/

noncomputable section

open Polynomial
open scoped Polynomial PowerSeries Pointwise

namespace TauCetiRoadmap.QuasipolynomialsAndEhrhartTheory

/-! ## Copied supplier definitions -/

namespace Sequences

/-- Verbatim copy of `Sequences.IsRational` of ClassicalArithmeticCompletion §2.26. -/
def IsRational {K : Type*} [Field K] (f : PowerSeries K) : Prop :=
  ∃ P Q : K[X], Q.coeff 0 ≠ 0 ∧ f * (Q : PowerSeries K) = (P : PowerSeries K)

end Sequences

namespace MvPowerSeries

/-- Verbatim copy of `MvPowerSeries.IsRational` of HadamardProductsAndDFiniteSeries §2.3. -/
def IsRational {σ K : Type*} [Field K] (F : MvPowerSeries σ K) : Prop :=
  ∃ P Q : MvPolynomial σ K, Q ≠ 0 ∧ (Q : MvPowerSeries σ K) * F = P

end MvPowerSeries

/-! ## Layer 1: the involution `x ↦ 1/x` and reciprocity -/

section OneVariable

variable {K : Type*} [Field K]

theorem transcendental_inv_X : Transcendental K (RatFunc.X⁻¹ : RatFunc K) := by
  rw [Transcendental, IsAlgebraic.inv_iff]
  exact RatFunc.transcendental_X

/-- §1.1: the substitution `x ↦ 1/x` on `K(x)`. -/
def invX : RatFunc K →ₐ[K] RatFunc K :=
  RatFunc.liftAlgHom (Polynomial.aeval (RatFunc.X⁻¹ : RatFunc K))
    (nonZeroDivisors_le_comap_nonZeroDivisors_of_injective _
      (transcendental_iff_injective.1 transcendental_inv_X))

/-- §1.1: `x ↦ 1/x` is an involution. -/
theorem invX_invX (r : RatFunc K) : invX (invX r) = r := by
  sorry

/-- §1.1: for `deg P ≤ d`, `P(1/x) = x^(-d) · x^d P(1/x)` with `x^d P(1/x) = reflect d P`. -/
theorem invX_algebraMap_eq {P : K[X]} {d : ℕ} (hP : P.natDegree ≤ d) :
    invX (algebraMap K[X] (RatFunc K) P) =
      RatFunc.X ^ (-(d : ℤ)) * algebraMap K[X] (RatFunc K) (P.reflect d) := by
  sorry

/-- §1.1: `intDegree` of `r(1/x)` is minus the order of `r` at `0` (not minus `intDegree r`). -/
theorem intDegree_invX {P Q : K[X]} (hP : P.coeff 0 ≠ 0) (hQ : Q.coeff 0 ≠ 0) (k : ℤ) :
    (invX (RatFunc.X ^ k * (algebraMap K[X] (RatFunc K) P / algebraMap K[X] (RatFunc K) Q))
      ).intDegree = -k := by
  sorry

/-- §1.1: the value of a rational series as a rational function, read off from a chosen
presentation `f · Q = P`; `ratFunc_eq` says that it does not depend on the choice. -/
def Sequences.IsRational.ratFunc {f : K⟦X⟧} (hf : Sequences.IsRational f) : RatFunc K :=
  algebraMap K[X] (RatFunc K) hf.choose / algebraMap K[X] (RatFunc K) hf.choose_spec.choose

/-- §1.1: the value is the unique rational function with the same Laurent expansion as `f`. -/
theorem Sequences.IsRational.coe_ratFunc {f : K⟦X⟧} (hf : Sequences.IsRational f) :
    (hf.ratFunc : LaurentSeries K) = (f : LaurentSeries K) ∧
      ∀ r : RatFunc K, (r : LaurentSeries K) = (f : LaurentSeries K) → r = hf.ratFunc := by
  sorry

/-- §1.1: for `f · Q = P` with `Q(0) ≠ 0`, the value of `f` is `P / Q`. -/
theorem Sequences.IsRational.ratFunc_eq {f : K⟦X⟧} (hf : Sequences.IsRational f) {P Q : K[X]}
    (hQ : Q ≠ 0) (h : f * (Q : K⟦X⟧) = (P : K⟦X⟧)) :
    hf.ratFunc = algebraMap K[X] (RatFunc K) P / algebraMap K[X] (RatFunc K) Q := by
  sorry

/-- §1.1, EC1 Lemma 4.2.23: exact quotients of rational series are rational. -/
theorem Sequences.IsRational.of_mul {f g h : K⟦X⟧} (hf : Sequences.IsRational f)
    (hg : Sequences.IsRational g) (hg0 : g ≠ 0) (hfg : f = g * h) : Sequences.IsRational h := by
  sorry

end OneVariable

/-- The series `F̄(x) = ∑_{n ≥ 1} f(-n) xⁿ` of the values of `f : ℤ → R` at negative integers. -/
def negSeries {R : Type*} [Semiring R] (f : ℤ → R) : R⟦X⟧ :=
  PowerSeries.mk fun n => if n = 0 then 0 else f (-(n : ℤ))

/-- §1.1, EC1 Lemma 3.15.11 (3.69): polynomial reciprocity, denominators cleared, over every
commutative ring. -/
theorem negSeries_eval_mul_one_sub_X_pow {R : Type*} [CommRing R] {f : R[X]} {p : ℕ}
    (hf : f.natDegree ≤ p) {P : R[X]}
    (hP : PowerSeries.mk (fun m : ℕ => f.eval (m : R)) * (1 - PowerSeries.X) ^ (p + 1) =
      (P : R⟦X⟧)) :
    negSeries (fun m : ℤ => f.eval (m : R)) * (1 - PowerSeries.X) ^ (p + 1) =
      (-1) ^ p * PowerSeries.X * ((P.reflect p : R[X]) : R⟦X⟧) := by
  sorry

section Multivariate

variable {σ K : Type*} [Field K]

/-- §1.1: substituting `x_i ↦ x_i⁻¹` in a polynomial is injective: for `n` dominating the
exponents of `P`, `x^n · P(1/x)` is the image of a polynomial with the same coefficients. -/
theorem injective_aeval_inv_X :
    Function.Injective (MvPolynomial.aeval (R := K)
      (fun i : σ => (algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K))
        (MvPolynomial.X i))⁻¹)) := by
  classical
  set ι := algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K))
  set g : σ → FractionRing (MvPolynomial σ K) := fun i => (ι (MvPolynomial.X i))⁻¹
  have hι : Function.Injective ι := IsFractionRing.injective _ _
  have hX : ∀ i, ι (MvPolynomial.X i) ≠ 0 := fun i h =>
    MvPolynomial.X_ne_zero (R := K) i (hι (h.trans (map_zero ι).symm))
  -- `x^d · x^(-d) = 1`
  have hinv : ∀ d : σ →₀ ℕ,
      ι (MvPolynomial.monomial d 1) * MvPolynomial.aeval g (MvPolynomial.monomial d (1 : K)) =
        1 := by
    intro d
    rw [MvPolynomial.aeval_monomial, (algebraMap K _).map_one, one_mul,
      MvPolynomial.monomial_eq, MvPolynomial.C_1, one_mul, map_finsuppProd, ← Finsupp.prod_mul]
    refine Finset.prod_eq_one fun i _ => ?_
    simp only [map_pow, g]
    rw [← mul_pow, mul_inv_cancel₀ (hX i), one_pow]
  -- `x^n · x^(-d) = x^(n - d)` for `d ≤ n`
  have key : ∀ n d : σ →₀ ℕ, d ≤ n → ∀ c : K,
      ι (MvPolynomial.monomial n 1) * MvPolynomial.aeval g (MvPolynomial.monomial d c) =
        ι (MvPolynomial.monomial (n - d) c) := by
    intro n d hd c
    have h1 : (MvPolynomial.monomial n (1 : K)) =
        MvPolynomial.monomial (n - d) 1 * MvPolynomial.monomial d 1 := by
      rw [MvPolynomial.monomial_mul_monomial, tsub_add_cancel_of_le hd, mul_one]
    have h2 : ∀ e : σ →₀ ℕ, (MvPolynomial.monomial e c : MvPolynomial σ K) =
        MvPolynomial.C c * MvPolynomial.monomial e 1 := fun e => by
      rw [MvPolynomial.C_mul_monomial, mul_one]
    have hC : ι (MvPolynomial.C c) = algebraMap K _ c :=
      (IsScalarTower.algebraMap_apply K (MvPolynomial σ K) _ c).symm
    rw [h1, h2 d, h2 (n - d), map_mul, map_mul, map_mul, MvPolynomial.aeval_C, hC]
    linear_combination (ι (MvPolynomial.monomial (n - d) 1) * algebraMap K _ c) * hinv d
  rw [injective_iff_map_eq_zero]
  intro P hP
  set n := P.support.sup id
  have hle : ∀ d ∈ P.support, d ≤ n := fun d hd => Finset.le_sup (f := id) hd
  set Q : MvPolynomial σ K := ∑ d ∈ P.support, MvPolynomial.monomial (n - d) (P.coeff d)
  have hQ : ι Q = 0 := by
    have : ι (MvPolynomial.monomial n 1) * MvPolynomial.aeval g P = ι Q := by
      conv_lhs => rw [P.as_sum]
      rw [map_sum, Finset.mul_sum, map_sum]
      exact Finset.sum_congr rfl fun d hd => key n d (hle d hd) _
    rw [← this, hP, mul_zero]
  have hQ0 : Q = 0 := hι (hQ.trans (map_zero ι).symm)
  refine MvPolynomial.ext _ _ fun d => ?_
  by_contra hd
  have hd' : P.coeff d ≠ 0 := by simpa using hd
  have hdmem : d ∈ P.support := MvPolynomial.mem_support_iff.2 hd'
  have : Q.coeff (n - d) = P.coeff d := by
    rw [MvPolynomial.coeff_sum, Finset.sum_eq_single d]
    · simp [MvPolynomial.coeff_monomial]
    · intro e he hed
      have hne : n - e ≠ n - d := fun h =>
        hed ((tsub_right_inj (hle e he) (hle d hdmem)).1 h)
      simp [MvPolynomial.coeff_monomial, hne]
    · intro h; exact absurd hdmem h
  simp [hQ0] at this
  exact hd' this.symm

/-- §1.1: the inversion of the variables `x_i ↦ x_i⁻¹` on the field of rational functions in the
variables `σ`. -/
def invVars : FractionRing (MvPolynomial σ K) →ₐ[K] FractionRing (MvPolynomial σ K) :=
  IsFractionRing.liftAlgHom (R := K) (A := MvPolynomial σ K)
    (K := FractionRing (MvPolynomial σ K))
    (g := MvPolynomial.aeval (R := K)
      (fun i : σ => (algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K))
        (MvPolynomial.X i))⁻¹))
    injective_aeval_inv_X

/-- §1.1: `invVars` is an involution. -/
theorem invVars_invVars (r : FractionRing (MvPolynomial σ K)) : invVars (invVars r) = r := by
  sorry

/-- §1.1: the Laurent monomial `x^γ` for `γ : σ →₀ ℤ`. -/
def laurentMonomial (γ : σ →₀ ℤ) : FractionRing (MvPolynomial σ K) :=
  γ.prod fun i k => algebraMap (MvPolynomial σ K) _ (MvPolynomial.X i) ^ k

/-- §1.1: `invVars (1 − x^β) = −x^(−β) (1 − x^β)`. -/
theorem invVars_one_sub_monomial (β : σ →₀ ℕ) :
    invVars (1 - algebraMap (MvPolynomial σ K) (FractionRing (MvPolynomial σ K))
        (MvPolynomial.monomial β 1)) =
      -laurentMonomial (-(β.mapRange (Nat.cast : ℕ → ℤ) Nat.cast_zero)) *
        (1 - algebraMap (MvPolynomial σ K) _ (MvPolynomial.monomial β 1)) := by
  sorry

/-- §1.1: the value `P / Q` of a rational series in several variables, read off from a chosen
presentation `Q · F = P`; `frac_eq` says that it does not depend on the choice. -/
def MvPowerSeries.IsRational.frac {F : _root_.MvPowerSeries σ K}
    (hF : MvPowerSeries.IsRational F) : FractionRing (MvPolynomial σ K) :=
  algebraMap (MvPolynomial σ K) _ hF.choose /
    algebraMap (MvPolynomial σ K) _ hF.choose_spec.choose

/-- §1.1: the value does not depend on the presentation. -/
theorem MvPowerSeries.IsRational.frac_eq {F : _root_.MvPowerSeries σ K}
    (hF : MvPowerSeries.IsRational F) {P Q : MvPolynomial σ K} (hQ : Q ≠ 0)
    (h : (Q : _root_.MvPowerSeries σ K) * F = P) :
    hF.frac = algebraMap _ _ P / algebraMap _ _ Q := by
  sorry

end Multivariate

section Shift

variable {R : Type*} [CommRing R]

/-- The shift `g ↦ (n ↦ g (n + 1))` of sequences indexed by `ℤ`. -/
abbrev shiftInt (R : Type*) [CommRing R] : Module.End R (ℤ → R) :=
  LinearMap.funLeft R R (· + 1)

/-- §1.2: when `p(0)` is a unit, restriction to `ℕ` is a bijection from the sequences on `ℤ`
annihilated by `p` at the shift onto those on `ℕ`. -/
theorem existsUnique_int_extension {p : R[X]} (hp : IsUnit (p.coeff 0)) {f : ℕ → R}
    (hf : Polynomial.aeval (LinearMap.funLeft R R Nat.succ) p f = 0) :
    ∃! g : ℤ → R, Polynomial.aeval (shiftInt R) p g = 0 ∧ ∀ n : ℕ, g n = f n := by
  sorry

/-- §1.2: exponential polynomials on `ℤ` with unit bases are annihilated by `p` when each
coefficient polynomial has degree below the multiplicity of its base. -/
theorem aeval_shiftInt_sum_eval_mul_zpow {p : R[X]} {s : Finset Rˣ} {P : Rˣ → R[X]}
    (hP : ∀ θ ∈ s, (P θ).degree < p.rootMultiplicity (θ : R)) :
    Polynomial.aeval (shiftInt R) p
      (fun n : ℤ => ∑ θ ∈ s, (P θ).eval (n : R) * ((θ ^ n : Rˣ) : R)) = 0 := by
  sorry

/-- §1.4, EC1 Prop 4.2.3 with denominators cleared, over every commutative ring: if `f : ℤ → R`
satisfies Stanley's recurrence (4.2) of `Q` on all of `ℤ` and `F · Q = P`, then
`F̄ · reflect d Q = −reflect d P` with `d = natDegree Q`. -/
theorem negSeries_mul_reflect {Q P : R[X]} {f : ℤ → R}
    (hf : Polynomial.aeval (shiftInt R) (Q.reflect Q.natDegree) f = 0)
    (hFQ : PowerSeries.mk (fun n : ℕ => f n) * (Q : R⟦X⟧) = (P : R⟦X⟧)) :
    negSeries f * ((Q.reflect Q.natDegree : R[X]) : R⟦X⟧) =
      -((P.reflect Q.natDegree : R[X]) : R⟦X⟧) := by
  sorry

end Shift

/-- §1.3: the exceptional correction of `P / Q`, as a finitely supported sequence recorded by its
coefficients: minus the quotient of `P` by `Q` in the division algorithm. -/
def exceptionalCorrection {K : Type*} [Field K] (P Q : K[X]) : K[X] :=
  -(P / Q)

/-- §1.3, EC1 Prop 4.2.2: `f + f₁` has a numerator of degree `< deg Q` exactly when `f₁` is the
exceptional correction. -/
theorem exists_degree_lt_iff_eq_exceptionalCorrection {K : Type*} [Field K] {P Q : K[X]}
    (hQ : Q.coeff 0 ≠ 0) {f : ℕ → K} (hf : PowerSeries.mk f * (Q : K⟦X⟧) = (P : K⟦X⟧))
    (f₁ : K[X]) :
    (∃ R : K[X], R.degree < Q.degree ∧
      PowerSeries.mk (fun n => f n + f₁.coeff n) * (Q : K⟦X⟧) = (R : K⟦X⟧)) ↔
      f₁ = exceptionalCorrection P Q := by
  sorry

/-- §1.4, EC1 Prop 4.2.3: `F̄ = −F(1/x)` as rational functions. -/
theorem ratFunc_negSeries {K : Type*} [Field K] {Q : K[X]} (hQ : Q.coeff 0 ≠ 0) {f : ℤ → K}
    (hf : Polynomial.aeval (shiftInt K) (Q.reflect Q.natDegree) f = 0)
    (hF : Sequences.IsRational (PowerSeries.mk fun n : ℕ => f n))
    (hF' : Sequences.IsRational (negSeries f)) :
    hF'.ratFunc = -invX hF.ratFunc := by
  sorry

/-! ## Layer 2: quasipolynomials -/

/-- §2.1: the quasipolynomials of quasiperiod `N` on `ℤ`: the functions `g` with
`g n = (c n).eval n` for constituents `c : ZMod N → R[X]`. It is a subalgebra of `ℤ → R`. -/
def quasipolynomials (R : Type*) [CommRing R] (N : ℕ) [NeZero N] : Subalgebra R (ℤ → R) where
  carrier := {g | ∃ c : ZMod N → R[X], ∀ n : ℤ, g n = (c n).eval (n : R)}
  mul_mem' := by
    rintro f g ⟨c, hc⟩ ⟨d, hd⟩
    exact ⟨c * d, fun n => by simp [hc n, hd n]⟩
  add_mem' := by
    rintro f g ⟨c, hc⟩ ⟨d, hd⟩
    exact ⟨c + d, fun n => by simp [hc n, hd n]⟩
  algebraMap_mem' r := ⟨fun _ => Polynomial.C r, fun n => by simp⟩

/-- §2.1: a quasipolynomial is a function on `ℤ` with some positive quasiperiod. -/
def IsQuasipolynomial {R : Type*} [CommRing R] (g : ℤ → R) : Prop :=
  ∃ (N : ℕ) (_ : NeZero N), g ∈ quasipolynomials R N

/-- §2.1: quasipolynomials of quasiperiods `N` and `M` are quasipolynomials of quasiperiod
`lcm N M`; together with `quasipolynomials_mono` this makes all quasipolynomials a subalgebra. -/
theorem quasipolynomials_mono {R : Type*} [CommRing R] {N M : ℕ} [NeZero N] [NeZero M]
    (h : N ∣ M) : quasipolynomials R N ≤ quasipolynomials R M := by
  sorry

/-- §2.1: over a domain of characteristic zero the constituents are unique. -/
theorem quasipolynomials.constituent_unique {R : Type*} [CommRing R] [IsDomain R] [CharZero R]
    {N : ℕ} [NeZero N] {c d : ZMod N → R[X]}
    (h : ∀ n : ℤ, (c n).eval (n : R) = (d n).eval (n : R)) : c = d := by
  sorry

/-- §2.2, EC1 (4.4.8): quasiperiod `N` and degree `≤ d` on `ℕ` iff the generating function has
denominator `(1 − x^N)^(d+1)` and numerator of degree `< N(d+1)`. -/
theorem exists_quasipolynomial_iff {K : Type*} [Field K] [CharZero K] {N : ℕ} [NeZero N]
    (d : ℕ) (f : ℕ → K) :
    (∃ c : ZMod N → K[X], (∀ a, (c a).natDegree ≤ d) ∧ ∀ n : ℕ, f n = (c n).eval (n : K)) ↔
      ∃ P : K[X], P.natDegree < N * (d + 1) ∧
        PowerSeries.mk f * (1 - PowerSeries.X ^ N) ^ (d + 1) = (P : K⟦X⟧) := by
  sorry

/-! ## Layer 3: cones and triangulations -/

section Cones

open TauCeti.Toric

variable {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V]

/-- §3.1: the standard lattice `ℤ^ι ⊆ ℝ^ι` is an integral lattice. -/
theorem isIntegralLattice_intCast (ι : Type*) [Fintype ι] :
    IsIntegralLattice ((Int.castAddHom ℝ).compLeft ι) := by
  sorry

/-- §3.2: a fan is a triangulation of the cone `C` when its cones are simplicial and its support
is `C`. -/
def Fan.IsTriangulation {i : N →+ V} (Φ : Fan i) (C : PointedCone ℝ V) : Prop :=
  (∀ σ ∈ Φ.cones, σ.IsSimplicial) ∧ Φ.support = (C : Set V)

/-- §3.2, EC1 Lemma 4.5.1: every toric cone has a triangulation whose rays are its rays. -/
theorem exists_isTriangulation {i : N →+ V} (hi : IsIntegralLattice i) {C : PointedCone ℝ V}
    (hC : IsToricCone i C) :
    ∃ Φ : Fan i, Fan.IsTriangulation Φ C ∧ ∀ ρ : PointedCone ℝ V,
      (ρ ∈ Φ.cones ∧ Module.finrank ℝ (Submodule.span ℝ (ρ : Set V)) = 1) ↔
        (ρ.IsFaceOf C ∧ Module.finrank ℝ (Submodule.span ℝ (ρ : Set V)) = 1) := by
  sorry

open Classical in
/-- §3.3, EC1 Lemma 4.5.2(b): in the face poset of a triangulation with a top adjoined,
`μ(σ, τ) = (−1)^(dim τ − dim σ)`. -/
theorem mu_coe_coe {i : N →+ V} {Φ : Fan i} {C : PointedCone ℝ V}
    (hΦ : Fan.IsTriangulation Φ C) {σ τ : Φ.cones} (h : σ ≤ τ) :
    letI : Fintype Φ.cones := Φ.finite_cones.fintype
    letI : LocallyFiniteOrder (WithTop Φ.cones) := Fintype.toLocallyFiniteOrder
    IncidenceAlgebra.mu ℤ (σ : WithTop Φ.cones) (τ : WithTop Φ.cones) =
      (-1) ^ (Module.finrank ℝ (Submodule.span ℝ ((τ : PointedCone ℝ V) : Set V)) -
        Module.finrank ℝ (Submodule.span ℝ ((σ : PointedCone ℝ V) : Set V))) := by
  sorry

end Cones

/-! ## Layer 4: linear homogeneous Diophantine systems -/

section Diophantine

variable {κ ι : Type*} [Fintype κ] [Fintype ι] [DecidableEq ι]

/-- §4.1: the monoid `E_Φ` of `ℕ`-solutions of `Φ α = 0`. -/
def solutionMonoid (Φ : Matrix κ ι ℤ) : AddSubmonoid (ι → ℕ) where
  carrier := {α | Φ.mulVec (fun i => (α i : ℤ)) = 0}
  zero_mem' := Matrix.mulVec_zero Φ
  add_mem' := by
    intro a b ha hb
    have ha' : Φ.mulVec (fun i => (a i : ℤ)) = 0 := ha
    have hb' : Φ.mulVec (fun i => (b i : ℤ)) = 0 := hb
    have hab : (fun i => ((a + b) i : ℤ)) = (fun i => (a i : ℤ)) + fun i => (b i : ℤ) := by
      funext i
      simp
    change Φ.mulVec (fun i => ((a + b) i : ℤ)) = 0
    rw [hab, Matrix.mulVec_add, ha', hb', add_zero]

/-- §4.1: the positive solutions `Ē_Φ`. -/
def positiveSolutions (Φ : Matrix κ ι ℤ) : Set (ι → ℕ) :=
  {α | α ∈ solutionMonoid Φ ∧ ∀ i, 0 < α i}

/-- §4.1: the solution cone `C_Φ = {x ∈ ℝ^ι : x ≥ 0, Φ x = 0}`. -/
def solutionCone (Φ : Matrix κ ι ℤ) : PointedCone ℝ (ι → ℝ) where
  carrier := {x | 0 ≤ x ∧ (Φ.map (Int.cast : ℤ → ℝ)).mulVec x = 0}
  zero_mem' := by simp
  add_mem' := by
    rintro a b ⟨ha0, ha⟩ ⟨hb0, hb⟩
    exact ⟨add_nonneg ha0 hb0, by rw [Matrix.mulVec_add, ha, hb, add_zero]⟩
  smul_mem' := by
    rintro c x ⟨hx0, hx⟩
    refine ⟨?_, ?_⟩
    · exact smul_nonneg c.2 hx0
    · change (Φ.map (Int.cast : ℤ → ℝ)).mulVec ((c : ℝ) • x) = 0
      rw [Matrix.mulVec_smul, hx, smul_zero]

/-- §4.1: the solution cone is a toric cone for the standard lattice. -/
theorem isToricCone_solutionCone (Φ : Matrix κ ι ℤ) :
    TauCeti.Toric.IsToricCone ((Int.castAddHom ℝ).compLeft ι) (solutionCone Φ) := by
  sorry

/-- §4.1: the generating function `∑_{α ∈ G} x^α` of a set of vectors, over any commutative
semiring. -/
def genFun (R : Type*) [CommSemiring R] (G : Set (ι → ℕ)) : _root_.MvPowerSeries ι R :=
  fun d => by
    classical
    exact if (Finsupp.equivFunOnFinite d) ∈ G then 1 else 0

/-- §4.1: the dimension `|ι| − rank Φ` of the solution cone of a positive system. -/
theorem finrank_span_solutionCone {Φ : Matrix κ ι ℤ} (hpos : (positiveSolutions Φ).Nonempty) :
    Module.finrank ℝ (Submodule.span ℝ (solutionCone Φ : Set (ι → ℝ))) =
      Fintype.card ι - (Φ.map (Int.cast : ℤ → ℚ)).rank := by
  sorry

end Diophantine

/-! ## Layer 5: simplicial monoids and rationality -/

section Simplicial

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]

/-- §5.1: the simplicial monoid `M(α)` of a finite family of vectors. -/
def simplicialMonoid (α : κ → ι → ℕ) : Set (ι → ℕ) :=
  {γ | ∃ n : ℕ, 0 < n ∧ ∃ c : κ → ℕ, n • γ = ∑ k, c k • α k}

/-- §5.1: its interior `M̄(α)`, with all coefficients positive. -/
def simplicialInterior (α : κ → ι → ℕ) : Set (ι → ℕ) :=
  {γ | ∃ n : ℕ, 0 < n ∧ ∃ c : κ → ℕ, (∀ k, 0 < c k) ∧ n • γ = ∑ k, c k • α k}

/-- §5.1: the fundamental parallelepiped `D(α)`. -/
def parallelepiped (α : κ → ι → ℕ) : Set (ι → ℕ) :=
  {γ | ∃ b : κ → ℚ, (∀ k, 0 ≤ b k ∧ b k < 1) ∧
    (fun i => (γ i : ℚ)) = ∑ k, b k • fun i => (α k i : ℚ)}

/-- §5.1: the half-open parallelepiped `D̄(α)` with coefficients in `(0, 1]`. -/
def parallelepipedBar (α : κ → ι → ℕ) : Set (ι → ℕ) :=
  {γ | ∃ b : κ → ℚ, (∀ k, 0 < b k ∧ b k ≤ 1) ∧
    (fun i => (γ i : ℚ)) = ∑ k, b k • fun i => (α k i : ℚ)}

theorem parallelepiped_finite (α : κ → ι → ℕ) : (parallelepiped α).Finite := by
  sorry

/-- The monomial `x^γ` of a vector `γ : ι → ℕ`. -/
def monomialVec (R : Type*) [CommSemiring R] (γ : ι → ℕ) : _root_.MvPowerSeries ι R :=
  _root_.MvPowerSeries.monomial (Finsupp.equivFunOnFinite.symm γ) 1

/-- §5.1, EC1 Cor 4.5.8 (4.24) with the denominator cleared, over every commutative ring. -/
theorem genFun_simplicialMonoid_mul_prod (R : Type*) [CommRing R] {α : κ → ι → ℕ}
    (hα : LinearIndependent ℚ fun k i => (α k i : ℚ)) :
    genFun R (simplicialMonoid α) * ∏ k, (1 - monomialVec R (α k)) =
      ∑ γ ∈ (parallelepiped_finite α).toFinset, monomialVec R γ := by
  sorry

/-- §5.1, EC1 Lemma 4.5.12, for every finite family: `D̄(α) = (∑ α) − D(α)`. -/
theorem parallelepipedBar_eq_image (α : κ → ι → ℕ) :
    parallelepipedBar α = (fun β => (∑ k, α k) - β) '' parallelepiped α := by
  sorry

/-- §5.2: `β` is completely fundamental in `F`: `β ∈ F`, `β ≠ 0`, and whenever
`n • β = a + a'` with `a, a' ∈ F`, then `a = i • β` and `a' = (n − i) • β` for some `i ≤ n`. -/
def IsCompletelyFundamental {M : Type*} [AddMonoid M] (F : Set M) (β : M) : Prop :=
  β ∈ F ∧ β ≠ 0 ∧ ∀ n : ℕ, 0 < n → ∀ a ∈ F, ∀ a' ∈ F, n • β = a + a' →
    ∃ i ≤ n, a = i • β ∧ a' = (n - i) • β

variable {κ' : Type*} [Fintype κ']

theorem finite_completelyFundamental (Φ : Matrix κ' ι ℤ) :
    {β | IsCompletelyFundamental (solutionMonoid Φ : Set (ι → ℕ)) β}.Finite := by
  sorry

/-- §5.2, EC1 Theorem 4.5.11 (a): `E(x) · ∏_{β ∈ CF(E)} (1 − x^β)` is a polynomial. -/
theorem exists_genFun_solutionMonoid_mul_prod (R : Type*) [CommRing R] (Φ : Matrix κ' ι ℤ) :
    ∃ P : MvPolynomial ι R,
      genFun R (solutionMonoid Φ : Set (ι → ℕ)) *
          ∏ β ∈ (finite_completelyFundamental Φ).toFinset, (1 - monomialVec R β) =
        (P : _root_.MvPowerSeries ι R) := by
  sorry

/-! ## Layer 6: reciprocity -/

/-- §6.1, EC1 Theorem 4.5.14: `Ē(x) = (−1)^d E(1/x)` for a positive system, `d = dim C_Φ`. -/
theorem frac_positiveSolutions {K : Type*} [Field K] (Φ : Matrix κ' ι ℤ)
    (hpos : (positiveSolutions Φ).Nonempty)
    (hE : MvPowerSeries.IsRational (genFun K (solutionMonoid Φ : Set (ι → ℕ))))
    (hĒ : MvPowerSeries.IsRational (genFun K (positiveSolutions Φ))) :
    hĒ.frac = (-1) ^ Module.finrank ℝ (Submodule.span ℝ (solutionCone Φ : Set (ι → ℝ))) *
      invVars hE.frac := by
  sorry

end Simplicial

/-! ## Layer 7: Ehrhart theory -/

section Ehrhart

variable {ι : Type*} [Fintype ι]

/-- §7.1: a rational polytope in `ℝ^ι`: the convex hull of finitely many rational points. At the
pin this is the local form of Mathlib's `IsPolytope ℝ P` with rational vertices. -/
def IsRationalPolytope (P : Set (ι → ℝ)) : Prop :=
  ∃ s : Finset (ι → ℚ), convexHull ℝ ((fun q i => (q i : ℝ)) '' (s : Set (ι → ℚ))) = P

/-- §7.1: an integral polytope: the convex hull of finitely many integer points. -/
def IsIntegralPolytope (P : Set (ι → ℝ)) : Prop :=
  ∃ s : Finset (ι → ℤ), convexHull ℝ ((fun z i => (z i : ℝ)) '' (s : Set (ι → ℤ))) = P

/-- §7.2: `i(P, n)`, the number of integer points of `n P`. -/
def ehrhartCount (P : Set (ι → ℝ)) (n : ℕ) : ℕ :=
  Nat.card {z : ι → ℤ // (fun i => (z i : ℝ)) ∈ (n : ℝ) • P}

/-- §7.2: `ī(P, n)`, the number of integer points of `n` times the relative interior. -/
def interiorEhrhartCount (P : Set (ι → ℝ)) (n : ℕ) : ℕ :=
  Nat.card {z : ι → ℤ // (fun i => (z i : ℝ)) ∈ (n : ℝ) • intrinsicInterior ℝ P}

/-- The dimension of a set: that of the direction of its affine span. -/
def dim (P : Set (ι → ℝ)) : ℕ :=
  Module.finrank ℝ (affineSpan ℝ P).direction

/-- The denominator of a rational vector: the least `q ≥ 1` with `q α` integral. -/
def den (α : ι → ℚ) : ℕ :=
  Finset.univ.lcm fun i => (α i).den

/-- §7.3, EC1 Theorem 4.6.8 (a): the Ehrhart series times `∏_{α ∈ s} (1 − λ^(den α))` is a
polynomial of degree `< ∑ den α`, for `s` the rational points that are vertices. -/
theorem exists_ehrhartSeries_mul_prod (s : Finset (ι → ℚ)) (hs : s.Nonempty)
    (hV : ∀ q ∈ s, (fun i => (q i : ℝ)) ∈ Set.extremePoints ℝ
      (convexHull ℝ ((fun q i => (q i : ℝ)) '' (s : Set (ι → ℚ))))) :
    ∃ N : ℤ[X], N.natDegree < ∑ q ∈ s, den q ∧
      PowerSeries.mk (fun n => (ehrhartCount
          (convexHull ℝ ((fun q i => (q i : ℝ)) '' (s : Set (ι → ℚ)))) n : ℤ)) *
        ∏ q ∈ s, ((1 - X ^ den q : ℤ[X]) : ℤ⟦X⟧) = (N : ℤ⟦X⟧) := by
  sorry

/-- §7.3, EC1 Theorem 4.6.8 (b): `n ↦ i(P, n)` is the restriction to `ℕ` of a quasipolynomial. -/
theorem exists_isQuasipolynomial_ehrhartCount {P : Set (ι → ℝ)} (hP : IsRationalPolytope P) :
    ∃ q : ℤ → ℚ, IsQuasipolynomial q ∧ ∀ n : ℕ, q n = ehrhartCount P n := by
  sorry

/-- §7.3, EC1 Theorem 4.6.9: Ehrhart reciprocity, `ī(P, n) = (−1)^d q(−n)` for `n ≥ 1`. -/
theorem interiorEhrhartCount_eq {P : Set (ι → ℝ)} (hP : IsRationalPolytope P) (hne : P.Nonempty)
    {q : ℤ → ℚ} (hq : IsQuasipolynomial q) (hqP : ∀ n : ℕ, q n = ehrhartCount P n)
    {n : ℕ} (hn : 1 ≤ n) :
    (interiorEhrhartCount P n : ℚ) = (-1) ^ dim P * q (-(n : ℤ)) := by
  sorry

/-- §7.4, EC1 Cor 4.6.11 (corrected): for an integral polytope, `i(P, n)` is a polynomial of
degree `dim P`, and `ī(P, n) = (−1)^(dim P) i(P, −n)` for `n ≥ 1`. -/
theorem exists_ehrhartPolynomial {P : Set (ι → ℝ)} (hP : IsIntegralPolytope P)
    (hne : P.Nonempty) :
    ∃ p : ℚ[X], p.natDegree = dim P ∧ (∀ n : ℕ, p.eval (n : ℚ) = ehrhartCount P n) ∧
      ∀ n : ℕ, 1 ≤ n → (interiorEhrhartCount P n : ℚ) = (-1) ^ dim P * p.eval (-(n : ℚ)) := by
  sorry

end Ehrhart

/-! ## Layer 8: magic squares -/

/-- §8.1: `H_n(r)`, the number of `n × n` matrices over `ℕ` with all line sums `r`. -/
def magicCount (n r : ℕ) : ℕ :=
  Nat.card {A : Matrix (Fin n) (Fin n) ℕ // (∀ i, ∑ j, A i j = r) ∧ ∀ j, ∑ i, A i j = r}

/-- §8.1: `S_n(r)`, the number of symmetric ones. -/
def symmetricMagicCount (n r : ℕ) : ℕ :=
  Nat.card {A : Matrix (Fin n) (Fin n) ℕ // A.transpose = A ∧ ∀ i, ∑ j, A i j = r}

/-- §8.3, EC1 Prop 4.6.2: `H_n` is a polynomial of degree `(n − 1)²` vanishing at
`−1, …, −(n − 1)` with `H_n(−n − r) = (−1)^(n−1) H_n(r)`. -/
theorem exists_magicCount_polynomial {n : ℕ} (hn : 1 ≤ n) :
    ∃ p : ℚ[X], p.natDegree = (n - 1) ^ 2 ∧ (∀ r : ℕ, p.eval (r : ℚ) = magicCount n r) ∧
      (∀ k : ℕ, 1 ≤ k → k ≤ n - 1 → p.eval (-(k : ℚ)) = 0) ∧
      ∀ r : ℚ, p.eval (-(n : ℚ) - r) = (-1) ^ (n - 1) * p.eval r := by
  sorry

/-- §8.3, EC1 Prop 4.6.4: `S_n(r) = P(r) + (−1)^r Q(r)` with `deg P = C(n, 2)`, and the
extension `S(t) = P(t) + (−1)^t Q(t)` satisfies `S(−n − t) = (−1)^C(n,2) S(t)`. -/
theorem exists_symmetricMagicCount_eq {n : ℕ} (hn : 1 ≤ n) :
    ∃ P Q : ℚ[X], P.natDegree = n.choose 2 ∧
      (∀ r : ℕ, (symmetricMagicCount n r : ℚ) = P.eval (r : ℚ) + (-1) ^ r * Q.eval (r : ℚ)) ∧
      ∀ t : ℤ, P.eval ((-(n : ℤ) - t : ℤ) : ℚ) + (-1 : ℚ) ^ (-(n : ℤ) - t) *
          Q.eval ((-(n : ℤ) - t : ℤ) : ℚ) =
        (-1) ^ n.choose 2 * (P.eval (t : ℚ) + (-1 : ℚ) ^ t * Q.eval (t : ℚ)) := by
  sorry

end TauCetiRoadmap.QuasipolynomialsAndEhrhartTheory
