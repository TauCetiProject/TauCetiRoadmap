import Mathlib
import TauCeti.RingTheory.Derivation.TaylorExp
import TauCeti.RingTheory.Polynomial.Pochhammer
import TauCeti.RingTheory.PowerSeries.Coordinate.Basic

/-!
# The finite operator calculus: suggested statements

This file is not the roadmap: the roadmap is `README.md`. It states, against the pinned Mathlib
and Tau Ceti, the headlines of the README: the statements that carry a Lean name, each with every
conclusion the README attaches to it, together with the definitions their statements need. Its
theorems are of three kinds, listed below: 32 targets, stated with `sorry`; 10 proved API lemmas,
which do not depend on `sorry`; and 12 corollaries derived here from targets, which depend on
`sorry` through those targets and only through them.

The headline theorems are:
* Layer 1: the representation theorem `derivativeActionₗ_indicator`, the characterization
  `mem_shiftInvariant_iff` by commuting with `D`, the isomorphism theorem
  `exists_algEquiv_shiftInvariant` and the invertibility criterion `isUnit_derivativeActionₗ_iff`;
* Layer 2: the operator rule `derivativeActionₗ_shefferPoly`;
* Layer 3: delta series `isDeltaOperator_derivativeActionₗ_iff`, the generating function of the
  basic sequence `isBasicSequence_iff_eq_shefferPoly` with
  `IsDeltaOperator.existsUnique_isBasicSequence`, the characterization of binomial type
  `isBinomialType_iff`, and the pairs `isBasicSequence_descPochhammer`,
  `isBasicSequence_ascPochhammer` and `isBasicSequence_touchard`;
* Layer 4: `isShefferSequence_iff_exists_unit`, the Sheffer identity `IsShefferSequence.eval_add`
  and the binomial form `isAppell_iff` of Appell sequences;
* Layer 5: the first expansion theorem `IsBasicSequence.expansion`, the Pincherle derivative
  `pincherleDeriv_derivativeActionₗ`, the factorization `isDeltaOperator_iff_exists_derivative_mul`,
  the transfer formulas `IsBasicSequence.transfer` with `IsBasicSequence.succ_eq_X_mul`, the Abel
  polynomials `isBasicSequence_abelPolynomial` and Abel's identity `add_pow_eq_sum_abelPolynomial`;
* Layer 6: the composition law `umbralComp_shefferPoly`, the Sheffer group
  `RiordanGroup.toSheffer_mul`, `RiordanGroup.toSheffer_injective` and
  `RiordanGroup.range_toSheffer`, the subgroups `RiordanGroup.isBinomialType_toSheffer_iff` and
  `RiordanGroup.isAppell_toSheffer_iff`, and the connection constants
  `IsBasicSequence.eq_sum_connection`.

The 32 statements with `sorry` are the targets of this file. They are the headline theorems
above, except the six that are derived corollaries (`exists_algEquiv_shiftInvariant`,
`IsDeltaOperator.existsUnique_isBasicSequence`, `pincherleDeriv_derivativeActionₗ`,
`IsBasicSequence.succ_eq_X_mul`, `RiordanGroup.toSheffer_mul` and
`RiordanGroup.toSheffer_injective`), and nine more, the API of the owned definitions and the steps
of the routes that are not one step from a definition or from another target:
`derivativeActionₗ_apply`, `derivativeActionₗ_algebra`,
`derivativeAction_X_mul`, `natDegree_shefferPoly`, `eval_zero_shefferPoly`,
`IsDeltaOperator.apply_eq_zero_iff`, `IsBasicSequence.indicator_eq_subst`,
`isShefferSequence_X_sub_C_pow` and `eval_add_abelPolynomial`.

The declarations marked "proved API" are proved here in a few lines from Mathlib and do not depend
on `sorry`; they are sanity statements of the definitions they accompany, not targets:
`natDegree_derivativeAction_le` and `eval_zero_derivativeAction_X_pow` (1.1), `mem_shiftInvariant`
(1.2), `eq_zero_of_eval_natCast_eq_zero` (1.3), `mk_shefferPoly` and `shefferPoly_one_X` (2.1),
`shefferPoly_X_mul` (2.3), `umbralLinearMap_monomial` and `umbralComp_assoc` (6.1) and
`RiordanGroup.toSheffer_one` (6.3).

The declarations marked "derived from" are the derived corollaries of the README. Each has here a
complete derivation, in a few lines, from the targets its docstring names. It carries no `sorry`
of its own, depends on `sorry` through those targets, and is a theorem once they are proved:
`taylor_mem_shiftInvariant` (1.2), `indicator_derivativeActionₗ`, `derivativeActionₗ_injective`
and `exists_algEquiv_shiftInvariant` (1.3), `isSheffer_iff_eq_shefferPoly` (2.3),
`IsDeltaOperator.existsUnique_isBasicSequence` (3.2), `isShefferSequence_derivativeActionₗ_iff`
(4.1), `pincherleDeriv_derivativeActionₗ` and `IsDeltaOperator.isUnit_pincherleDeriv` (5.2),
`IsBasicSequence.succ_eq_X_mul` (5.3), `RiordanGroup.toSheffer_mul` and
`RiordanGroup.toSheffer_injective` (6.3).

The README also states corollaries in prose, without a Lean name, each because it is one step from
a statement of this file or from a supplier:
* 1.2: Boole's formula `Eᵃ = e^{aD}` and `Δ = e^D − 1`, from Tau Ceti's
  `Polynomial.taylorExp_smul_derivative'` and `Derivation.taylorExp_apply_eq_sum` with
  `derivativeActionₗ_apply`;
* 1.3: the shift-invariant operators as the `f(D)`, from `derivativeActionₗ_indicator` and
  `taylor_mem_shiftInvariant`; the commutativity of shift-invariant operators, from
  `exists_algEquiv_shiftInvariant`;
* 2.2: the coefficients of `shefferPoly g φ` as the entries of the exponential Riordan array
  `[g, φ]`, the row-polynomial corollary of BellPolynomialsAndRiordanArrays 6.2;
* 3.1: the indicator of a delta operator, from `isDeltaOperator_derivativeActionₗ_iff` and
  `derivativeActionₗ_indicator`;
* 3.3: the classical characterization over a field of characteristic `0`, and the egf
  characterization of binomial type over a nontrivial `A`, from `isBinomialType_iff` and
  `isBasicSequence_iff_eq_shefferPoly`;
* 3.4: over a nontrivial `A`, the pair `D ↔ xⁿ`, from Mathlib's
  `Polynomial.derivative_X_pow`; the binomial type of the falling and the rising factorials and
  the Touchard polynomials, from `isBinomialType_iff` and the three pairs of 3.4;
* 4.1: the generating function `σ(f̄)⁻¹ e^{x f̄}` of the Sheffer sequence with `S = σ(D)`, from
  `derivativeActionₗ_shefferPoly`; the lowering characterization for arbitrary unit `s₀` and
  `f′(0)`, from the lowering criterion of SpecialFunctionsOrthogonalPolynomialsGeneral 10.3
  after rescaling;
* 4.2: the generating-function form of Appell sequences and their identification with the
  Sheffer sequences for `D`, from the same section with `u = X`; the Bernoulli and Hermite
  examples, from that section and Mathlib;
* 5.1: the expansion of `f(Q)` for every delta operator `Q` (the isomorphism theorem relative to
  `Q`), from `IsBasicSequence.indicator_eq_subst`;
* 5.2: the Leibniz rule for the Pincherle derivative and its shift invariance, from the
  definition and `pincherleDeriv_derivativeActionₗ`;
* 5.4: the generating function of the Abel polynomials through the tree function of
  FormalLagrangeInversion 7.2, and Comtet's expansion of a polynomial, from 5.1 with `Q = D Eᵘ`;
* 6.3: the row-polynomial form of `x.toSheffer`, from 2.2; the group structure on Sheffer
  sequences, transported along `RiordanGroup.toSheffer`;
* 6.4: over a nontrivial `A`, the isomorphisms of the group of Appell sequences with `s₀` a unit
  with the units, and of the group of sequences of binomial type with a unit coefficient of `x`
  in `p₁` with the formal coordinates, from BellPolynomialsAndRiordanArrays 2.3; the closure and
  commutativity of umbral composition of Appell sequences with `s₀` a unit.
The Stirling and Lah expansions named in 6.5 are instances owned by StirlingLahAndBellNumbers
1.2, 1.3 and 6.3; they are not targets of this roadmap.
Each layer ends with the `#check` lines of the supplier declarations that the README names in
code font in that layer and that no declaration of this file uses.

Conventions. `A` is a commutative `ℚ`-algebra and `R` a commutative ring; the statements that
would fail over the zero ring carry `[Nontrivial A]`. Operators on `A[X]` are elements of
`Module.End A A[X]`, whose product is composition; `D` is `Polynomial.derivative` and `Eᵃ` is
`Polynomial.taylor a`. Power series are Mathlib's `PowerSeries`; `φ.subst ψ` is the substitution
`φ(ψ)`, used for `ψ` with constant coefficient `0`, and `f̄` is
`PowerSeries.substInvOfIsUnit f _`. Exponential generating functions of polynomial sequences live
in `PowerSeries A[X]`, as in SpecialFunctionsOrthogonalPolynomialsGeneral 10.3: `e^{x φ(t)}` is
`(PowerSeries.exp A[X]).subst (PowerSeries.C X * PowerSeries.map C φ)`.
`derivativeAction` and `IsSheffer` are verbatim local copies of
SpecialFunctionsOrthogonalPolynomialsGeneral 10.3; `riordanAction`, `RiordanGroup` with
`RiordanGroup.d` and `RiordanGroup.h`, `RiordanGroup.appellSubgroup`,
`RiordanGroup.lagrangeSubgroup` and `expRiordanArray` are verbatim local copies of
BellPolynomialsAndRiordanArrays 2.1, 2.3 and 6.1. The definitions carry no `sorry`.

In Tau Ceti the definitions and theorems live in the namespace `TauCeti`; here they live in
`TauCetiRoadmap.FiniteOperatorCalculus`.
-/

noncomputable section

open Polynomial Finset TauCeti
open scoped PowerSeries

namespace TauCetiRoadmap.FiniteOperatorCalculus

/-! ## Local copies of definitions owned by other roadmaps -/

section SpecialFunctionsOrthogonalPolynomialsGeneral

/-- Verbatim copy of SpecialFunctionsOrthogonalPolynomialsGeneral 10.3: the operator
`v(D) = Σ_k v_k Dᵏ` on polynomials, for a formal power series `v`. -/
def derivativeAction {R : Type*} [CommRing R] (v : PowerSeries R) (p : R[X]) : R[X] :=
  ∑ k ∈ range (p.natDegree + 1), C (PowerSeries.coeff k v) * derivative^[k] p

/-- Verbatim copy of SpecialFunctionsOrthogonalPolynomialsGeneral 10.3: Sheffer polynomials with
`c_n = 1` (DLMF 18.2.45): `f(t) exp(x u(t)) = Σ p_n(x) tⁿ/n!`. -/
def IsSheffer {R : Type*} [CommRing R] [Algebra ℚ R] (p : ℕ → R[X]) (f u : PowerSeries R) :
    Prop :=
  PowerSeries.constantCoeff f = 1 ∧ PowerSeries.constantCoeff u = 0 ∧
    PowerSeries.coeff 1 u = 1 ∧ (∀ n, (p n).natDegree = n) ∧
    PowerSeries.mk (fun n => ((n.factorial : ℚ)⁻¹ • p n)) =
      PowerSeries.map Polynomial.C f *
        (PowerSeries.exp R[X]).subst (PowerSeries.C (X : R[X]) * PowerSeries.map Polynomial.C u)

end SpecialFunctionsOrthogonalPolynomialsGeneral

section BellPolynomialsAndRiordanArrays

open PowerSeries

/-- Verbatim copy of BellPolynomialsAndRiordanArrays 2.1: the action of the opposite of the group
of formal coordinates on the units of `R⟦X⟧` by substitution: `h` acts by `d ↦ d(h)`. -/
def riordanAction (R : Type*) [CommRing R] :
    (FormalCoordinate R)ᵐᵒᵖ →* MulAut R⟦X⟧ˣ where
  toFun h := Units.mapEquiv h.unop.substAlgEquiv.toMulEquiv
  map_one' := by
    ext u
    simp
  map_mul' h g := by
    ext u
    simp [FormalCoordinate.subst_subst]

/-- Verbatim copy of BellPolynomialsAndRiordanArrays 2.1: the Riordan group over `R`, the
semidirect product `R⟦X⟧ˣ ⋊ (FormalCoordinate R)ᵐᵒᵖ`, with the product
`(d, h) (e, g) = (d · e(h), g(h))`. -/
abbrev RiordanGroup (R : Type*) [CommRing R] :=
  R⟦X⟧ˣ ⋊[riordanAction R] (FormalCoordinate R)ᵐᵒᵖ

namespace RiordanGroup

variable {R : Type*} [CommRing R]

/-- Verbatim copy of BellPolynomialsAndRiordanArrays 2.1: the first component `d` of `(d, h)`. -/
def d (x : RiordanGroup R) : R⟦X⟧ :=
  x.left

/-- Verbatim copy of BellPolynomialsAndRiordanArrays 2.1: the second component `h` of `(d, h)`. -/
def h (x : RiordanGroup R) : R⟦X⟧ :=
  x.right.unop.toPowerSeries

variable (R) in
/-- Verbatim copy of BellPolynomialsAndRiordanArrays 2.3: the Appell subgroup, the elements
`(d, t)`: the kernel of the projection to the second factor. -/
def appellSubgroup : Subgroup (RiordanGroup R) :=
  SemidirectProduct.rightHom.ker

variable (R) in
/-- Verbatim copy of BellPolynomialsAndRiordanArrays 2.3: the Lagrange subgroup, the elements
`(1, h)`: the range of the second factor. -/
def lagrangeSubgroup : Subgroup (RiordanGroup R) :=
  SemidirectProduct.inr.range

end RiordanGroup

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- Verbatim copy of BellPolynomialsAndRiordanArrays 6.1: the exponential Riordan array `[g, f]`,
with entries `n! [tⁿ] g fᵏ / k!`. -/
def expRiordanArray (g f : A⟦X⟧) : Matrix ℕ ℕ A :=
  fun n k ↦ algebraMap ℚ A ((n.factorial : ℚ) / k.factorial) * coeff n (g * f ^ k)

end BellPolynomialsAndRiordanArrays

/-! ## Layer 1: shift-invariant operators -/

section Action

variable {R : Type*} [CommRing R]

/-- 1.1: the operator `f(D)` as a linear map: on `Xⁿ` it is `derivativeAction f (Xⁿ)`, and it
is extended linearly. -/
def derivativeActionₗ (f : R⟦X⟧) : R[X] →ₗ[R] R[X] :=
  Polynomial.lsum fun n ↦ LinearMap.toSpanSingleton R R[X] (derivativeAction f (X ^ n))

/-- 1.1: the linear map agrees with `derivativeAction` on every polynomial. -/
theorem derivativeActionₗ_apply (f : R⟦X⟧) (p : R[X]) :
    derivativeActionₗ f p = derivativeAction f p := by
  sorry

/-- 1.1 (proved API): `f(D)` does not raise the degree. -/
theorem natDegree_derivativeAction_le (f : R⟦X⟧) (p : R[X]) :
    (derivativeAction f p).natDegree ≤ p.natDegree := by
  unfold derivativeAction
  refine natDegree_sum_le_of_forall_le _ _ fun k _ ↦ ?_
  exact (natDegree_C_mul_le _ _).trans ((natDegree_iterate_derivative p k).trans (Nat.sub_le _ _))

/-- 1.1 (proved API): `(f(D) xᵏ)(0) = k! fₖ`. -/
theorem eval_zero_derivativeAction_X_pow (f : R⟦X⟧) (k : ℕ) :
    (derivativeAction f (X ^ k)).eval 0 = (k.factorial : R) * PowerSeries.coeff k f := by
  rcases subsingleton_or_nontrivial R with h | h
  · exact Subsingleton.elim _ _
  rw [derivativeAction, natDegree_X_pow, eval_finsetSum, Finset.sum_eq_single k]
  · simp [iterate_derivative_X_pow_eq_smul, Nat.descFactorial_self, mul_comm]
  · intro j hj hjk
    have hlt : j < k := lt_of_le_of_ne (Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)) hjk
    simp [iterate_derivative_X_pow_eq_smul, Nat.sub_ne_zero_of_lt hlt]
  · simp

/-- 1.1: **the action of `R⟦X⟧` on `R[X]`** (Roman, (2.2.2), p. 12, and (2.2.3), p. 13):
`f ↦ f(D)` is additive and multiplicative, a constant `c` acts as the scalar `c`, and
`t(D) = D`. -/
theorem derivativeActionₗ_algebra (f g : R⟦X⟧) (c : R) :
    derivativeActionₗ (f + g) = derivativeActionₗ f + derivativeActionₗ g ∧
      derivativeActionₗ (f * g) = derivativeActionₗ f * derivativeActionₗ g ∧
      derivativeActionₗ (algebraMap R R⟦X⟧ c) = algebraMap R (Module.End R R[X]) c ∧
      derivativeActionₗ (PowerSeries.X : R⟦X⟧) = derivative := by
  sorry

/-- 1.1: the Leibniz rule `f(D) (x q) = x f(D) q + f′(D) q`. -/
theorem derivativeAction_X_mul (f : R⟦X⟧) (q : R[X]) :
    derivativeAction f (X * q) =
      X * derivativeAction f q + derivativeAction (PowerSeries.derivative f) q := by
  sorry

variable (R) in
/-- 1.2: the subalgebra of **shift-invariant** operators on `R[X]`: the centralizer of the shifts
`Eᵃ` (Rota–Kahaner–Odlyzko, Section 2, p. 687). -/
def shiftInvariant : Subalgebra R (Module.End R R[X]) :=
  Subalgebra.centralizer R (Set.range fun a : R ↦ (taylor a : Module.End R R[X]))

/-- 1.2 (proved API): an operator is shift-invariant iff it commutes with every shift. -/
theorem mem_shiftInvariant {T : Module.End R R[X]} :
    T ∈ shiftInvariant R ↔ ∀ (a : R) (p : R[X]), T (taylor a p) = taylor a (T p) := by
  simp only [shiftInvariant, Subalgebra.mem_centralizer_iff, Set.forall_mem_range]
  refine forall_congr' fun a ↦ ?_
  rw [LinearMap.ext_iff]
  exact ⟨fun h p ↦ (h p).symm, fun h p ↦ (h p).symm⟩

/-- 1.2 (derived from `derivativeActionₗ_apply`): the shifts and the operators `f(D)` are
shift-invariant. `Eᵇ` commutes with `D`, hence with every `Dᵏ`. -/
theorem taylor_mem_shiftInvariant (a : R) (f : R⟦X⟧) :
    (taylor a : Module.End R R[X]) ∈ shiftInvariant R ∧
      derivativeActionₗ f ∈ shiftInvariant R := by
  refine ⟨mem_shiftInvariant.2 fun b p ↦ by rw [taylor_taylor, taylor_taylor, add_comm],
    mem_shiftInvariant.2 fun b p ↦ ?_⟩
  have hD : ∀ (k : ℕ) (q : R[X]), derivative^[k] (taylor b q) = taylor b (derivative^[k] q) := by
    intro k
    induction k with
    | zero => exact fun q ↦ rfl
    | succ k ih =>
      intro q
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih, taylor_apply,
        derivative_comp, taylor_apply]
      simp
  simp only [derivativeActionₗ_apply, derivativeAction, natDegree_taylor, map_sum, hD, taylor_mul,
    taylor_C]

end Action

section Vanishing

/-- 1.3 (proved API): over a commutative ring with unique division by natural numbers, for example
a `ℚ`-algebra (`HasUniqueDiv.of_module_rat`), a polynomial that vanishes at `0, 1, …, natDegree p`
is zero. The `natDegree p`-th forward difference of `p` is the constant
`(natDegree p)! • p.leadingCoeff`, and at `0` it is an integral combination of these values. -/
theorem eq_zero_of_eval_natCast_eq_zero {R : Type*} [CommRing R] [HasUniqueDiv R] (p : R[X])
    (h : ∀ m ≤ p.natDegree, p.eval (m : R) = 0) : p = 0 := by
  have hd := congrFun p.fwdDiff_iter_degree_eq_factorial 0
  have hsum : (fwdDiff 1)^[p.natDegree] p.eval 0 = 0 := by
    rw [fwdDiff_iter_eq_sum_shift]
    exact Finset.sum_eq_zero fun k hk ↦ by
      simp [h k (Nat.lt_succ_iff.mp (Finset.mem_range.mp hk))]
  rw [hsum] at hd
  simp only [Pi.smul_apply, Pi.natCast_apply, smul_eq_mul, ← nsmul_eq_mul'] at hd
  exact leadingCoeff_eq_zero.mp
    ((nsmul_eq_zero_iff_right (Nat.factorial_ne_zero _)).mp hd.symm)

end Vanishing

section Indicator

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 1.3: the **indicator** `Σ_k (T xᵏ)(0) tᵏ / k!` of an operator `T` (Rota–Kahaner–Odlyzko,
Section 4, p. 694). -/
def indicator (T : Module.End A A[X]) : A⟦X⟧ :=
  PowerSeries.mk fun k ↦ algebraMap ℚ A (k.factorial : ℚ)⁻¹ * (T (X ^ k)).eval 0

/-- 1.3 (derived from `derivativeActionₗ_apply`, with the proved
`eval_zero_derivativeAction_X_pow`): the indicator of `f(D)` is `f` (Rota–Kahaner–Odlyzko,
Section 4, p. 694). -/
theorem indicator_derivativeActionₗ (f : A⟦X⟧) : indicator (derivativeActionₗ f) = f := by
  ext k
  simp only [indicator, PowerSeries.coeff_mk, derivativeActionₗ_apply,
    eval_zero_derivativeAction_X_pow]
  rw [← mul_assoc, ← map_natCast (algebraMap ℚ A), ← map_mul,
    inv_mul_cancel₀ (Nat.cast_ne_zero.mpr k.factorial_ne_zero), map_one, one_mul]

/-- 1.3: **the representation theorem** (Rota–Kahaner–Odlyzko, Theorem 2, p. 691, at `Q = D`;
Roman, Corollary 2.2.9, p. 17): every shift-invariant operator is `f(D)` for its indicator `f`. -/
theorem derivativeActionₗ_indicator {T : Module.End A A[X]} (hT : T ∈ shiftInvariant A) :
    derivativeActionₗ (indicator T) = T := by
  sorry

/-- 1.3 (derived from `indicator_derivativeActionₗ`): the operators `f(D)` determine `f`. -/
theorem derivativeActionₗ_injective :
    Function.Injective (derivativeActionₗ : A⟦X⟧ → Module.End A A[X]) := fun f g h ↦ by
  rw [← indicator_derivativeActionₗ f, h, indicator_derivativeActionₗ]

/-- 1.3: an operator is shift-invariant iff it commutes with `D` (Roman, Theorem 2.2.7,
p. 15). -/
theorem mem_shiftInvariant_iff {T : Module.End A A[X]} :
    T ∈ shiftInvariant A ↔ Commute T (derivative : Module.End A A[X]) := by
  sorry

/-- 1.3 (derived from `derivativeActionₗ_algebra`, `taylor_mem_shiftInvariant`,
`derivativeActionₗ_injective` and `derivativeActionₗ_indicator`): **the isomorphism theorem**
(Rota–Kahaner–Odlyzko, Theorem 3, p. 692; Kung–Rota–Yan, 4.3.5, p. 194): `f ↦ f(D)` is an algebra
isomorphism from `A⟦X⟧` onto the shift-invariant operators. -/
theorem exists_algEquiv_shiftInvariant :
    ∃ e : A⟦X⟧ ≃ₐ[A] shiftInvariant A, ∀ f, (e f : Module.End A A[X]) = derivativeActionₗ f := by
  let φ : A⟦X⟧ →ₐ[A] shiftInvariant A :=
    { toFun := fun f ↦ ⟨derivativeActionₗ f, (taylor_mem_shiftInvariant 0 f).2⟩
      map_one' := Subtype.ext (by
        simpa using (derivativeActionₗ_algebra (0 : A⟦X⟧) 0 (1 : A)).2.2.1)
      map_mul' := fun f g ↦ Subtype.ext (derivativeActionₗ_algebra f g 0).2.1
      map_zero' := Subtype.ext (by
        simpa using (derivativeActionₗ_algebra (0 : A⟦X⟧) 0 (0 : A)).2.2.1)
      map_add' := fun f g ↦ Subtype.ext (derivativeActionₗ_algebra f g 0).1
      commutes' := fun c ↦ Subtype.ext (derivativeActionₗ_algebra (0 : A⟦X⟧) 0 c).2.2.1 }
  refine ⟨AlgEquiv.ofBijective φ ⟨fun f g h ↦ ?_, fun T ↦ ?_⟩, fun f ↦ rfl⟩
  · exact derivativeActionₗ_injective (congrArg Subtype.val h)
  · exact ⟨indicator (T : Module.End A A[X]), Subtype.ext (derivativeActionₗ_indicator T.2)⟩

/-- 1.3: `f(D)` is invertible iff `f(0)` is a unit (Rota–Kahaner–Odlyzko, Theorem 3,
Corollary 1, p. 692). -/
theorem isUnit_derivativeActionₗ_iff (f : A⟦X⟧) :
    IsUnit (derivativeActionₗ f) ↔ IsUnit (PowerSeries.constantCoeff f) := by
  sorry

end Indicator

-- Supplier declarations that the README names in this layer and that no declaration here uses.
#check @Polynomial.derivative_mul
#check @HasUniqueDiv.of_module_rat
#check @PowerSeries.coeff_mul
#check @Polynomial.taylorExp_smul_derivative'
#check @Derivation.taylorExp_apply_eq_sum

/-! ## Layer 2: the polynomials of `g(t) e^{x φ(t)}` -/

section ShefferPoly

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 2.1: the **Sheffer polynomials** of `(g, φ)`: `n!` times the coefficient of `tⁿ` in
`g(t) e^{x φ(t)}`, computed in `PowerSeries A[X]`. -/
def shefferPoly (g φ : A⟦X⟧) (n : ℕ) : A[X] :=
  (n.factorial : A[X]) * PowerSeries.coeff n
    (PowerSeries.map Polynomial.C g *
      (PowerSeries.exp A[X]).subst (PowerSeries.C (X : A[X]) * PowerSeries.map Polynomial.C φ))

/-- 2.1 (proved API): the generating function `Σ sₙ(x) tⁿ/n! = g(t) e^{x φ(t)}`. -/
theorem mk_shefferPoly (g φ : A⟦X⟧) :
    PowerSeries.mk (fun n ↦ (n.factorial : ℚ)⁻¹ • shefferPoly g φ n) =
      PowerSeries.map Polynomial.C g *
        (PowerSeries.exp A[X]).subst
          (PowerSeries.C (X : A[X]) * PowerSeries.map Polynomial.C φ) := by
  ext n : 1
  rw [PowerSeries.coeff_mk, shefferPoly, ← nsmul_eq_mul, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul,
    inv_mul_cancel₀ (Nat.cast_ne_zero.mpr n.factorial_ne_zero), one_smul]

/-- 2.1 (proved API): the Sheffer polynomials of `(1, t)` are the monomials `xⁿ`. -/
theorem shefferPoly_one_X (n : ℕ) : shefferPoly (1 : A⟦X⟧) PowerSeries.X n = X ^ n := by
  have h : (PowerSeries.exp A[X]).subst
      (PowerSeries.C (X : A[X]) * PowerSeries.map Polynomial.C (PowerSeries.X : A⟦X⟧)) =
      PowerSeries.rescale (X : A[X]) (PowerSeries.exp A[X]) := by
    rw [PowerSeries.rescale_eq_subst, PowerSeries.map_X, PowerSeries.smul_eq_C_mul]
  rw [shefferPoly, h, map_one, one_mul, PowerSeries.coeff_rescale, PowerSeries.coeff_exp,
    mul_left_comm, ← map_natCast (algebraMap ℚ A[X]), ← map_mul,
    mul_one_div_cancel (Nat.cast_ne_zero.mpr n.factorial_ne_zero), map_one, mul_one]

/-- 2.2: if `g(0)` and `φ′(0)` are units and `φ(0) = 0`, then `sₙ` has degree `n` and leading
coefficient `g(0) φ′(0)ⁿ`. -/
theorem natDegree_shefferPoly [Nontrivial A] {g φ : A⟦X⟧}
    (hg : IsUnit (PowerSeries.constantCoeff g)) (hφ : PowerSeries.constantCoeff φ = 0)
    (hφ₁ : IsUnit (PowerSeries.coeff 1 φ)) (n : ℕ) :
    (shefferPoly g φ n).natDegree = n ∧
      (shefferPoly g φ n).coeff n = PowerSeries.constantCoeff g * PowerSeries.coeff 1 φ ^ n := by
  sorry

/-- 2.2: the values at `0`: `sₙ(0) = n! [tⁿ] g` when `φ(0) = 0`. -/
theorem eval_zero_shefferPoly (g : A⟦X⟧) {φ : A⟦X⟧} (hφ : PowerSeries.constantCoeff φ = 0)
    (n : ℕ) : (shefferPoly g φ n).eval 0 = (n.factorial : A) * PowerSeries.coeff n g := by
  sorry

/-- 2.3: `D` acts on `e^{x φ(t)}` as multiplication by `φ`: `σ(D) sₙ(g, φ) = sₙ(g σ(φ), φ)`. -/
theorem derivativeActionₗ_shefferPoly (σ g : A⟦X⟧) {φ : A⟦X⟧}
    (hφ : PowerSeries.constantCoeff φ = 0) (n : ℕ) :
    derivativeActionₗ σ (shefferPoly g φ n) = shefferPoly (g * σ.subst φ) φ n := by
  sorry

/-- 2.3 (proved API): the factor `t` lowers the index: `sₙ₊₁(t g, φ) = (n + 1) sₙ(g, φ)`. -/
theorem shefferPoly_X_mul (g φ : A⟦X⟧) (n : ℕ) :
    shefferPoly (PowerSeries.X * g) φ (n + 1) = ((n + 1 : ℕ) : A) • shefferPoly g φ n := by
  simp only [shefferPoly, map_mul, PowerSeries.map_X, mul_assoc, PowerSeries.coeff_succ_X_mul,
    Nat.factorial_succ, Nat.cast_mul, Algebra.smul_def, algebraMap_eq, map_natCast]

/-- 2.3 (derived from `natDegree_shefferPoly`, with the proved `mk_shefferPoly`): **the bridge to
`IsSheffer`**: for `g(0) = 1`, `φ(0) = 0` and `φ′(0) = 1`, the Sheffer
polynomials of `(g, φ)` are Sheffer in the sense of SpecialFunctionsOrthogonalPolynomialsGeneral
10.3, and every such Sheffer system is of this form. -/
theorem isSheffer_iff_eq_shefferPoly [Nontrivial A] (p : ℕ → A[X]) {g φ : A⟦X⟧}
    (hg : PowerSeries.constantCoeff g = 1) (hφ : PowerSeries.constantCoeff φ = 0)
    (hφ₁ : PowerSeries.coeff 1 φ = 1) :
    IsSheffer p g φ ↔ p = shefferPoly g φ := by
  constructor
  · rintro ⟨-, -, -, -, h⟩
    funext n
    have hn := congrArg (PowerSeries.coeff n) (h.trans (mk_shefferPoly g φ).symm)
    simp only [PowerSeries.coeff_mk] at hn
    have h2 := congrArg (fun q ↦ (n.factorial : ℚ) • q) hn
    have hne : (n.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr n.factorial_ne_zero
    simpa [smul_smul, mul_inv_cancel₀ hne] using h2
  · rintro rfl
    exact ⟨hg, hφ, hφ₁,
      fun n ↦ (natDegree_shefferPoly (by simp [hg]) hφ (by simp [hφ₁]) n).1, mk_shefferPoly g φ⟩

end ShefferPoly

-- Supplier declarations that the README names in this layer and that no declaration here uses.
#check @PowerSeries.coeff_subst'
#check @PowerSeries.subst_mul
#check @PowerSeries.derivative_subst
#check @PowerSeries.derivative_exp

/-! ## Layer 3: delta operators and basic sequences -/

section Delta

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 3.1: a **delta operator**: a shift-invariant `Q` with `Q x` a constant that is a unit
(Rota–Kahaner–Odlyzko, p. 687). -/
def IsDeltaOperator {R : Type*} [CommRing R] (Q : Module.End R R[X]) : Prop :=
  Q ∈ shiftInvariant R ∧ ∃ c : R, IsUnit c ∧ Q X = Polynomial.C c

/-- 3.1: `f(D)` is a delta operator iff `f(0) = 0` and `f′(0)` is a unit
(Rota–Kahaner–Odlyzko, Theorem 3, Corollary 2, p. 693). -/
theorem isDeltaOperator_derivativeActionₗ_iff (f : A⟦X⟧) :
    IsDeltaOperator (derivativeActionₗ f) ↔
      PowerSeries.constantCoeff f = 0 ∧ IsUnit (PowerSeries.coeff 1 f) := by
  sorry

/-- 3.1: a delta operator kills exactly the constants, and lowers the degree by one
(Rota–Kahaner–Odlyzko, Propositions 1–2, pp. 687–688; Kung–Rota–Yan, Lemma 4.3.2, p. 190). -/
theorem IsDeltaOperator.apply_eq_zero_iff {Q : Module.End A A[X]}
    (hQ : IsDeltaOperator Q) (p : A[X]) :
    (Q p = 0 ↔ p = Polynomial.C (p.eval 0)) ∧ (Q p).natDegree = p.natDegree - 1 := by
  sorry

/-- 3.2: the **basic sequence** of an operator `Q`: `p₀ = 1`, `deg pₙ = n`, `pₙ(0) = 0` for
`n ≥ 1` and `Q pₙ₊₁ = (n + 1) pₙ` (Rota–Kahaner–Odlyzko, p. 688; the degree condition is
part of their notion of a polynomial sequence, Section 2, p. 686). -/
def IsBasicSequence {R : Type*} [CommRing R] (Q : Module.End R R[X]) (p : ℕ → R[X]) : Prop :=
  p 0 = 1 ∧ (∀ n, (p n).natDegree = n) ∧ (∀ n, (p (n + 1)).eval 0 = 0) ∧
    ∀ n, Q (p (n + 1)) = ((n + 1 : ℕ) : R) • p n

/-- 3.2: **the basic sequence of `f(D)`** has generating function `e^{x f̄(t)}`
(Rota–Kahaner–Odlyzko, Theorem 3, Corollary 3, p. 693; Kung–Rota–Yan, Theorem 4.3.3,
pp. 190–191; Roman, Theorem 2.4.3, p. 25). -/
theorem isBasicSequence_iff_eq_shefferPoly [Nontrivial A] {f : A⟦X⟧}
    (hf : PowerSeries.constantCoeff f = 0) (hf₁ : IsUnit (PowerSeries.coeff 1 f))
    (p : ℕ → A[X]) :
    IsBasicSequence (derivativeActionₗ f) p ↔
      p = shefferPoly 1 (PowerSeries.substInvOfIsUnit f hf₁) := by
  sorry

/-- 3.2 (derived from `derivativeActionₗ_indicator`, `isDeltaOperator_derivativeActionₗ_iff` and
`isBasicSequence_iff_eq_shefferPoly`): **existence and uniqueness of basic sequences**
(Rota–Kahaner–Odlyzko, Proposition 3, p. 688). -/
theorem IsDeltaOperator.existsUnique_isBasicSequence [Nontrivial A] {Q : Module.End A A[X]}
    (hQ : IsDeltaOperator Q) : ∃! p, IsBasicSequence Q p := by
  have hQf := derivativeActionₗ_indicator hQ.1
  have hd := (isDeltaOperator_derivativeActionₗ_iff (indicator Q)).mp (hQf.symm ▸ hQ)
  have key : ∀ p, IsBasicSequence Q p ↔
      p = shefferPoly 1 (PowerSeries.substInvOfIsUnit (indicator Q) hd.2) := fun p ↦ by
    have h := isBasicSequence_iff_eq_shefferPoly hd.1 hd.2 p
    rwa [hQf] at h
  exact ⟨_, (key _).mpr rfl, fun p hp ↦ (key p).mp hp⟩

/-- 3.3: a polynomial sequence of **binomial type**:
`pₙ(x + y) = Σ_k (n choose k) p_k(x) p_{n−k}(y)` (Rota–Kahaner–Odlyzko, p. 687). -/
def IsBinomialType {R : Type*} [CommRing R] (p : ℕ → R[X]) : Prop :=
  (∀ n, (p n).natDegree = n) ∧
    ∀ (n : ℕ) (x y : R), (p n).eval (x + y) =
      ∑ k ∈ range (n + 1), (n.choose k : R) * (p k).eval x * (p (n - k)).eval y

/-- 3.3: **characterization of binomial type** (Rota–Kahaner–Odlyzko, Theorem 1, pp. 689–691;
Kung–Rota–Yan, Theorem 4.3.3, pp. 190–191; Roman, Theorem 2.4.7, p. 26): a sequence of binomial
type with a unit coefficient of `x` in `p₁` is the basic sequence of a delta operator, and
conversely. -/
theorem isBinomialType_iff (p : ℕ → A[X]) :
    (IsBinomialType p ∧ IsUnit ((p 1).coeff 1)) ↔
      ∃ Q : Module.End A A[X], IsDeltaOperator Q ∧ IsBasicSequence Q p := by
  sorry

/-- 3.4: **the forward difference** `Δ = E¹ − I` is a delta operator with basic sequence the
falling factorials (Rota–Kahaner–Odlyzko, p. 742; Roman, Example 2, pp. 28–29). -/
theorem isBasicSequence_descPochhammer [Nontrivial A] :
    IsDeltaOperator ((taylor (1 : A) : Module.End A A[X]) - 1) ∧
      IsBasicSequence ((taylor (1 : A) : Module.End A A[X]) - 1) (descPochhammer A) := by
  sorry

/-- 3.4: **the backward difference** `∇ = I − E⁻¹` is a delta operator with basic sequence the
rising factorials (Rota–Kahaner–Odlyzko, p. 742; Roman, p. 63). -/
theorem isBasicSequence_ascPochhammer [Nontrivial A] :
    IsDeltaOperator (1 - (taylor (-1 : A) : Module.End A A[X])) ∧
      IsBasicSequence (1 - (taylor (-1 : A) : Module.End A A[X])) (ascPochhammer A) := by
  sorry

/-- 3.4: the **Touchard (exponential) polynomials** `Tₙ(x) = Σ_k S(n, k) xᵏ`. -/
def touchard (R : Type*) [CommSemiring R] (n : ℕ) : R[X] :=
  ∑ k ∈ range (n + 1), C (Nat.stirlingSecond n k : R) * X ^ k

/-- 3.4: `log(I + D)` is a delta operator with basic sequence the Touchard polynomials
(Rota–Kahaner–Odlyzko, p. 747; Roman, §4.1.3, pp. 63–64; Kung–Rota–Yan, p. 214). -/
theorem isBasicSequence_touchard [Nontrivial A] :
    IsDeltaOperator (derivativeActionₗ (PowerSeries.log A)) ∧
      IsBasicSequence (derivativeActionₗ (PowerSeries.log A)) (touchard A) := by
  sorry

end Delta

-- Supplier declarations that the README names in this layer and that no declaration here uses.
#check @Polynomial.derivative_X_pow
#check @Polynomial.eval_map
#check @descPochhammer_map
#check @descPochhammer_succ_left
#check @ascPochhammer_map
#check @ascPochhammer_succ_left
#check @monic_ascPochhammer
#check @ascPochhammer_natDegree
#check @Polynomial.Monic.natDegree_map
#check @PowerSeries.exp_mul_exp_eq_exp_add
#check @PowerSeries.subst_log_exp_sub_one
#check @TauCeti.descPochhammer_natDegree

/-! ## Layer 4: Sheffer and Appell sequences -/

section Sheffer

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 4.1: a **Sheffer sequence** for a delta operator `Q`: the Sheffer polynomials of `(g, φ)` with
`g(0)` a unit, `φ(0) = 0` and `f(φ) = t` for the indicator `f` of `Q` (Rota–Kahaner–Odlyzko,
p. 698 and Proposition 5, p. 702; Kung–Rota–Yan, Theorem 4.4.1, p. 205). -/
def IsShefferSequence (Q : Module.End A A[X]) (s : ℕ → A[X]) : Prop :=
  IsDeltaOperator Q ∧
    ∃ g φ : A⟦X⟧, IsUnit (PowerSeries.constantCoeff g) ∧ PowerSeries.constantCoeff φ = 0 ∧
      (indicator Q).subst φ = PowerSeries.X ∧ s = shefferPoly g φ

/-- 4.1 (derived from `indicator_derivativeActionₗ` and `isDeltaOperator_derivativeActionₗ_iff`):
for `Q = f(D)` a delta operator, the Sheffer sequences are the `sₙ(g, f̄)` with `g(0)` a unit
(Roman, Theorem 2.3.4, p. 18, in Roman's convention). -/
theorem isShefferSequence_derivativeActionₗ_iff {f : A⟦X⟧}
    (hf : PowerSeries.constantCoeff f = 0) (hf₁ : IsUnit (PowerSeries.coeff 1 f))
    (s : ℕ → A[X]) :
    IsShefferSequence (derivativeActionₗ f) s ↔
      ∃ g : A⟦X⟧, IsUnit (PowerSeries.constantCoeff g) ∧
        s = shefferPoly g (PowerSeries.substInvOfIsUnit f hf₁) := by
  have hind := indicator_derivativeActionₗ f
  constructor
  · rintro ⟨-, g, φ, hg, hφ, hsub, rfl⟩
    rw [hind] at hsub
    exact ⟨g, hg, by rw [PowerSeries.eq_substInvOfIsUnit_of_subst_eq_X f hf hf₁
      (PowerSeries.HasSubst.of_constantCoeff_zero' hφ) hsub]⟩
  · rintro ⟨g, hg, rfl⟩
    refine ⟨(isDeltaOperator_derivativeActionₗ_iff f).mpr ⟨hf, hf₁⟩, g, _, hg,
      PowerSeries.constantCoeff_substInvOfIsUnit f hf₁, ?_, rfl⟩
    rw [hind]
    exact PowerSeries.subst_substInvOfIsUnit_right f hf hf₁

/-- 4.1: **Sheffer sequences as `S⁻¹ pₙ`** (Rota–Kahaner–Odlyzko, Proposition 1, pp. 698–699, and
Proposition 5, p. 702): for a delta operator `Q` with basic sequence `p`, `s` is a Sheffer
sequence for `Q` iff `S sₙ = pₙ` for an invertible shift-invariant `S`. -/
theorem isShefferSequence_iff_exists_unit {Q : Module.End A A[X]}
    (hQ : IsDeltaOperator Q) {p : ℕ → A[X]} (hp : IsBasicSequence Q p) (s : ℕ → A[X]) :
    IsShefferSequence Q s ↔
      ∃ S : (Module.End A A[X])ˣ, (S : Module.End A A[X]) ∈ shiftInvariant A ∧
        ∀ n, (S : Module.End A A[X]) (s n) = p n := by
  sorry

/-- 4.1: **the Sheffer identity** (Rota–Kahaner–Odlyzko, Proposition 2, pp. 700–701; Roman,
Theorem 2.3.9, p. 21): for `s` Sheffer for `Q` and `p` a basic sequence of `Q`,
`sₙ(x + y) = Σ_k (n choose k) s_k(x) p_{n−k}(y)`. -/
theorem IsShefferSequence.eval_add {Q : Module.End A A[X]} {p s : ℕ → A[X]}
    (hp : IsBasicSequence Q p) (hs : IsShefferSequence Q s) (n : ℕ) (x y : A) :
    (s n).eval (x + y) =
      ∑ k ∈ range (n + 1), (n.choose k : A) * (s k).eval x * (p (n - k)).eval y := by
  sorry

/-- 4.2: an **Appell sequence**: `deg sₙ = n` and `s′ₙ₊₁ = (n + 1) sₙ` (Roman, Section 2.5,
pp. 26–27). -/
def IsAppell {R : Type*} [CommRing R] (s : ℕ → R[X]) : Prop :=
  (∀ n, (s n).natDegree = n) ∧ ∀ n, derivative (s (n + 1)) = ((n + 1 : ℕ) : R) • s n

/-- 4.2: **the binomial form of Appell sequences** (Kung–Rota–Yan, p. 209):
`sₙ(x) = Σ_k (n choose k) s_k(0) x^{n−k}`, with `s₀ ≠ 0`. -/
theorem isAppell_iff (s : ℕ → A[X]) :
    IsAppell s ↔ s 0 ≠ 0 ∧ ∀ n, s n =
      ∑ k ∈ range (n + 1), Polynomial.C ((n.choose k : A) * (s k).eval 0) * X ^ (n - k) := by
  sorry

end Sheffer

-- Supplier declarations that the README names in this layer and that no declaration here uses.
#check @Polynomial.coeff_iterate_derivative
#check @Polynomial.bernoulli
#check @Polynomial.derivative_bernoulli
#check @Polynomial.hermite
#check @PowerSeries.subst_comp_subst_apply
#check @PowerSeries.isUnit_iff_constantCoeff

/-! ## Layer 5: expansion, Pincherle derivative, transfer and Abel polynomials -/

section Expansion

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 5.1: **the first expansion theorem** (Rota–Kahaner–Odlyzko, Theorem 2, p. 691; Kung–Rota–Yan,
4.3.4, p. 193): `T = Σ_k (T p_k)(0)/k! Qᵏ`, a finite sum on each polynomial. -/
theorem IsBasicSequence.expansion {Q : Module.End A A[X]} (hQ : IsDeltaOperator Q)
    {p : ℕ → A[X]} (hp : IsBasicSequence Q p) {T : Module.End A A[X]}
    (hT : T ∈ shiftInvariant A) (r : A[X]) :
    T r = ∑ k ∈ range (r.natDegree + 1),
      (algebraMap ℚ A (k.factorial : ℚ)⁻¹ * (T (p k)).eval 0) • (Q ^ k) r := by
  sorry

/-- 5.1: the series form (Roman, Theorem 2.4.1, p. 25): the indicator of `T` is
`(Σ_k (T p_k)(0) tᵏ/k!)(f)`, with `f` the indicator of `Q`. -/
theorem IsBasicSequence.indicator_eq_subst {Q : Module.End A A[X]} (hQ : IsDeltaOperator Q)
    {p : ℕ → A[X]} (hp : IsBasicSequence Q p) {T : Module.End A A[X]}
    (hT : T ∈ shiftInvariant A) :
    indicator T = (PowerSeries.mk fun k ↦
      algebraMap ℚ A (k.factorial : ℚ)⁻¹ * (T (p k)).eval 0).subst (indicator Q) := by
  sorry

end Expansion

section Pincherle

variable {R : Type*} [CommRing R]

/-- 5.2: the **Pincherle derivative** `T′ = T x − x T` (Rota–Kahaner–Odlyzko, Section 4,
p. 694). -/
def pincherleDeriv (T : Module.End R R[X]) : Module.End R R[X] :=
  T * LinearMap.mulLeft R (X : R[X]) - LinearMap.mulLeft R (X : R[X]) * T

/-- 5.2 (derived from `derivativeActionₗ_apply` and `derivativeAction_X_mul`): the Pincherle
derivative of `f(D)` is `f′(D)` (Rota–Kahaner–Odlyzko, Proposition 2, p. 695). -/
theorem pincherleDeriv_derivativeActionₗ (f : R⟦X⟧) :
    pincherleDeriv (derivativeActionₗ f) = derivativeActionₗ (PowerSeries.derivative f) := by
  refine LinearMap.ext fun p ↦ ?_
  simp [pincherleDeriv, derivativeActionₗ_apply, derivativeAction_X_mul]

end Pincherle

section Transfer

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 5.2 (derived from `derivativeActionₗ_indicator`, `isDeltaOperator_derivativeActionₗ_iff`,
`pincherleDeriv_derivativeActionₗ` and `isUnit_derivativeActionₗ_iff`): the Pincherle derivative
of a delta operator is invertible (Rota–Kahaner–Odlyzko, p. 696). -/
theorem IsDeltaOperator.isUnit_pincherleDeriv {Q : Module.End A A[X]} (hQ : IsDeltaOperator Q) :
    IsUnit (pincherleDeriv Q) := by
  have hQf := derivativeActionₗ_indicator hQ.1
  have hd := (isDeltaOperator_derivativeActionₗ_iff (indicator Q)).mp (hQf.symm ▸ hQ)
  rw [← hQf, pincherleDeriv_derivativeActionₗ, isUnit_derivativeActionₗ_iff,
    ← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_derivative]
  simpa using hd.2

/-- 5.3: `Q` is a delta operator iff `Q = D P` with `P` invertible and shift-invariant
(Rota–Kahaner–Odlyzko, Proposition 4, p. 695; Kung–Rota–Yan, Lemma 4.3.8, p. 195). -/
theorem isDeltaOperator_iff_exists_derivative_mul (Q : Module.End A A[X]) :
    IsDeltaOperator Q ↔ ∃ P : (Module.End A A[X])ˣ, (P : Module.End A A[X]) ∈ shiftInvariant A ∧
      Q = derivative * (P : Module.End A A[X]) := by
  sorry

/-- 5.3: **the transfer formulas** (Rota–Kahaner–Odlyzko, Theorem 4, formulas (1) and (3), p. 695;
Roman, Theorem 3.8.1, p. 50; Kung–Rota–Yan, Proposition 4.3.10, p. 196): for the basic sequence
of `Q = D P`, `pₙ₊₁ = x P^{−(n+1)} xⁿ` and `pₙ = Q′ P^{−(n+1)} xⁿ`. -/
theorem IsBasicSequence.transfer {P : (Module.End A A[X])ˣ}
    (hP : (P : Module.End A A[X]) ∈ shiftInvariant A) {p : ℕ → A[X]}
    (hp : IsBasicSequence (derivative * (P : Module.End A A[X])) p) (n : ℕ) :
    p (n + 1) = X * (((P⁻¹ : (Module.End A A[X])ˣ) : Module.End A A[X]) ^ (n + 1)) (X ^ n) ∧
      p n = pincherleDeriv (derivative * (P : Module.End A A[X]))
        ((((P⁻¹ : (Module.End A A[X])ˣ) : Module.End A A[X]) ^ (n + 1)) (X ^ n)) := by
  sorry

/-- 5.3 (derived from `isDeltaOperator_iff_exists_derivative_mul` and `IsBasicSequence.transfer`):
**the recurrence** `pₙ₊₁ = x (Q′)⁻¹ pₙ` (Rota–Kahaner–Odlyzko, Theorem 4, formula (4),
pp. 695–696; Roman, Corollary 3.6.6(i), p. 48). -/
theorem IsBasicSequence.succ_eq_X_mul {Q : Module.End A A[X]} (hQ : IsDeltaOperator Q)
    {p : ℕ → A[X]} (hp : IsBasicSequence Q p) (u : (Module.End A A[X])ˣ)
    (hu : (u : Module.End A A[X]) = pincherleDeriv Q) (n : ℕ) :
    p (n + 1) = X * (((u⁻¹ : (Module.End A A[X])ˣ) : Module.End A A[X]) (p n)) := by
  obtain ⟨P, hP, rfl⟩ := (isDeltaOperator_iff_exists_derivative_mul Q).mp hQ
  obtain ⟨h₁, h₂⟩ := hp.transfer hP n
  rw [h₁, h₂, ← hu, ← mul_apply_eq_comp, Units.inv_mul, one_apply_eq_self]

end Transfer

section Abel

/-- 5.4: the **Abel polynomials** `A₀ = 1`, `Aₙ(x; z) = x (x − n z)ⁿ⁻¹` for `n ≥ 1`. -/
def abelPolynomial {R : Type*} [CommRing R] (z : R) : ℕ → R[X]
  | 0 => 1
  | n + 1 => X * (X - C (z * ((n + 1 : ℕ) : R))) ^ n

/-- 5.4: the Abel polynomials are the basic sequence of `D Eᶻ` (Rota–Kahaner–Odlyzko, p. 744;
Roman, Example 3, p. 29, and §4.1.5, p. 72; Kung–Rota–Yan, p. 197). -/
theorem isBasicSequence_abelPolynomial {A : Type*} [CommRing A] [Algebra ℚ A] [Nontrivial A]
    (z : A) :
    IsDeltaOperator (derivative * (taylor z : Module.End A A[X])) ∧
      IsBasicSequence (derivative * (taylor z : Module.End A A[X])) (abelPolynomial z) := by
  sorry

/-- 5.4: `(x − n z)ⁿ` is a Sheffer sequence for `D Eᶻ` (Roman, §4.1.5, p. 73). -/
theorem isShefferSequence_X_sub_C_pow {A : Type*} [CommRing A] [Algebra ℚ A] (z : A) :
    IsShefferSequence (derivative * (taylor z : Module.End A A[X]))
      (fun n ↦ (X - C ((n : A) * z)) ^ n) := by
  sorry

/-- 5.4: **the binomial identity of the Abel polynomials** over every commutative ring
(Comtet, [1f], p. 129; Kung–Rota–Yan, p. 197). -/
theorem eval_add_abelPolynomial {R : Type*} [CommRing R] (z x y : R) (n : ℕ) :
    (abelPolynomial z n).eval (x + y) =
      ∑ k ∈ range (n + 1),
        (n.choose k : R) * (abelPolynomial z k).eval x * (abelPolynomial z (n - k)).eval y := by
  sorry

/-- 5.4: **Abel's identity** over every commutative ring (Comtet, Theorem B, [1b], p. 128;
Rota–Kahaner–Odlyzko, p. 745; Roman, (4.1.9), p. 73, with `y − nz` in place of `y`):
`(x + y)ⁿ = Σ_k (n choose k) A_k(x; z) (y + k z)^{n−k}`. -/
theorem add_pow_eq_sum_abelPolynomial {R : Type*} [CommRing R] (z x y : R) (n : ℕ) :
    (x + y) ^ n =
      ∑ k ∈ range (n + 1),
        (n.choose k : R) * (abelPolynomial z k).eval x * (y + k * z) ^ (n - k) := by
  sorry

end Abel

-- Supplier declarations that the README names in this layer and that no declaration here uses.
#check @Polynomial.taylor_X_pow
#check @PowerSeries.subst_substInvOfIsUnit_left
#check @PowerSeries.eq_X_mul_shift_add_const
#check @MvPolynomial.map_injective

/-! ## Layer 6: umbral composition, the Sheffer group and connection constants -/

section Umbral

variable {R : Type*} [CommRing R]

/-- 6.1: the linear map `xᵏ ↦ sₖ` attached to a sequence `s`. -/
def umbralLinearMap (s : ℕ → R[X]) : R[X] →ₗ[R] R[X] :=
  Polynomial.lsum fun k ↦ LinearMap.toSpanSingleton R R[X] (s k)

/-- 6.1: the **umbral composition** `rₙ(𝐬) = Σ_k a_{n,k} sₖ` of `rₙ = Σ_k a_{n,k} xᵏ` and `s`
(Roman, Section 3.4, (3.4.4), p. 41). -/
def umbralComp (r s : ℕ → R[X]) (n : ℕ) : R[X] :=
  umbralLinearMap s (r n)

/-- 6.1 (proved API): the linear map of `s` sends `a xᵏ` to `a sₖ`. -/
theorem umbralLinearMap_monomial (s : ℕ → R[X]) (k : ℕ) (a : R) :
    umbralLinearMap s (monomial k a) = a • s k := by
  simp [umbralLinearMap, Polynomial.lsum_apply, Polynomial.sum_monomial_index]

/-- 6.1 (proved API): umbral composition is associative, with two-sided identity `(xⁿ)`, and the
linear map of a composite is the composite of the linear maps. -/
theorem umbralComp_assoc (r s u : ℕ → R[X]) :
    umbralComp (umbralComp r s) u = umbralComp r (umbralComp s u) ∧
      umbralComp (fun n ↦ X ^ n) s = s ∧ umbralComp r (fun n ↦ X ^ n) = r ∧
      umbralLinearMap (umbralComp s u) = umbralLinearMap u ∘ₗ umbralLinearMap s := by
  have h4 : umbralLinearMap (umbralComp s u) = umbralLinearMap u ∘ₗ umbralLinearMap s := by
    refine Polynomial.lhom_ext' fun k ↦ LinearMap.ext_ring ?_
    simp [umbralLinearMap_monomial, umbralComp]
  have hid : umbralLinearMap (fun n ↦ (X : R[X]) ^ n) = LinearMap.id := by
    refine Polynomial.lhom_ext' fun k ↦ LinearMap.ext_ring ?_
    rw [LinearMap.comp_apply, LinearMap.comp_apply, umbralLinearMap_monomial, one_smul,
      LinearMap.id_apply, monomial_one_right_eq_X_pow]
  refine ⟨?_, ?_, ?_, h4⟩
  · funext n; simp [umbralComp, h4]
  · funext n; simp [umbralComp, ← monomial_one_right_eq_X_pow, umbralLinearMap_monomial]
  · funext n; simp [umbralComp, hid]

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 6.2: **the generating-function law of umbral composition** (Roman, Theorem 3.5.5, p. 44, in
Roman's convention; Rota–Kahaner–Odlyzko, Theorem 7, pp. 708–709; Kung–Rota–Yan, 4.5.2, p. 213):
if `f(0) = l(0) = 0`, the umbral composition of the
Sheffer polynomials of `(g, f)` and `(h, l)` is the sequence of `(g · h(f), l(f))`. -/
theorem umbralComp_shefferPoly (g h : A⟦X⟧) {f l : A⟦X⟧} (hf : PowerSeries.constantCoeff f = 0)
    (hl : PowerSeries.constantCoeff l = 0) :
    umbralComp (shefferPoly g f) (shefferPoly h l) = shefferPoly (g * h.subst f) (l.subst f) := by
  sorry

namespace RiordanGroup

/-- 6.3: the **Sheffer sequence** of `(d, h)`: the row polynomials of `[d, h]`, with generating
function `d(t) e^{x h(t)}`. -/
def toSheffer (x : RiordanGroup A) : ℕ → A[X] :=
  shefferPoly x.d x.h

/-- 6.3 (derived from `umbralComp_shefferPoly`): **products go to umbral composition** (Shapiro et
al., Theorem 6.13, p. 141), by the product law `(d, h) (e, g) = (d · e(h), g(h))`. -/
theorem toSheffer_mul (x y : RiordanGroup A) :
    (x * y).toSheffer = umbralComp x.toSheffer y.toSheffer := by
  have hd : (x * y).d = x.d * y.d.subst x.h := by simp [d, h, riordanAction]
  have hh : (x * y).h = y.h.subst x.h := rfl
  have hx : PowerSeries.constantCoeff x.h = 0 := x.right.unop.constantCoeff_toPowerSeries
  have hy : PowerSeries.constantCoeff y.h = 0 := y.right.unop.constantCoeff_toPowerSeries
  rw [toSheffer, toSheffer, toSheffer, hd, hh, umbralComp_shefferPoly _ _ hx hy]

/-- 6.3 (proved API): the identity `(1, t)` has Sheffer sequence `(xⁿ)`. -/
theorem toSheffer_one : (1 : RiordanGroup A).toSheffer = fun n ↦ X ^ n :=
  funext fun n ↦ shefferPoly_one_X n

/-- 6.3 (derived from `eval_zero_shefferPoly` and `derivativeActionₗ_shefferPoly`): an element of
the Riordan group is determined by its Sheffer sequence. The values `sₙ(0) = n! [tⁿ] d` give `d`,
and the values `(D sₙ)(0) = n! [tⁿ] d h` give `d h`, hence `h`. -/
theorem toSheffer_injective : Function.Injective (toSheffer : RiordanGroup A → ℕ → A[X]) := by
  intro x y hxy
  have hx : PowerSeries.constantCoeff x.h = 0 := x.right.unop.constantCoeff_toPowerSeries
  have hy : PowerSeries.constantCoeff y.h = 0 := y.right.unop.constantCoeff_toPowerSeries
  have key : ∀ {g g' φ φ' : A⟦X⟧}, PowerSeries.constantCoeff φ = 0 →
      PowerSeries.constantCoeff φ' = 0 → shefferPoly g φ = shefferPoly g' φ' → g = g' := by
    intro g g' φ φ' hφ hφ' hs
    ext n
    have h0 := congrArg (fun p ↦ p.eval 0) (congrFun hs n)
    simp only [eval_zero_shefferPoly _ hφ, eval_zero_shefferPoly _ hφ'] at h0
    have hu : IsUnit (n.factorial : A) := by
      rw [← map_natCast (algebraMap ℚ A)]
      exact (IsUnit.mk0 _ (Nat.cast_ne_zero.mpr n.factorial_ne_zero)).map _
    exact hu.mul_left_cancel h0
  have hd : x.d = y.d := key hx hy hxy
  have hdh : x.d * x.h = y.d * y.h := by
    have h1 : shefferPoly (x.d * (PowerSeries.X : A⟦X⟧).subst x.h) x.h =
        shefferPoly (y.d * (PowerSeries.X : A⟦X⟧).subst y.h) y.h := by
      funext n
      rw [← derivativeActionₗ_shefferPoly _ _ hx, ← derivativeActionₗ_shefferPoly _ _ hy]
      exact congrArg _ (congrFun hxy n)
    have h2 := key hx hy h1
    rwa [PowerSeries.subst_X (PowerSeries.HasSubst.of_constantCoeff_zero' hx),
      PowerSeries.subst_X (PowerSeries.HasSubst.of_constantCoeff_zero' hy)] at h2
  have hh : x.h = y.h := by
    have hu : IsUnit x.d := x.left.isUnit
    rw [← hd] at hdh
    exact hu.mul_left_cancel hdh
  rcases x with ⟨xl, xr⟩
  rcases y with ⟨yl, yr⟩
  simp only [d, h] at hd hh
  congr 1
  · exact Units.ext hd
  · exact MulOpposite.unop_injective (FormalCoordinate.ext hh)

/-- 6.3: the image of `toSheffer` is the set of Sheffer sequences of delta operators (Shapiro et
al., Theorem 6.12, p. 140). -/
theorem range_toSheffer :
    Set.range (toSheffer : RiordanGroup A → ℕ → A[X]) =
      {s | ∃ Q : Module.End A A[X], IsShefferSequence Q s} := by
  sorry

/-- 6.4: **the binomial-type subgroup** (Shapiro et al., Theorem 6.14, p. 142; Roman,
Theorem 3.4.6, p. 41): the Sheffer sequence of `x` is of binomial type iff `x` lies in the
Lagrange subgroup. -/
theorem isBinomialType_toSheffer_iff [Nontrivial A] (x : RiordanGroup A) :
    IsBinomialType x.toSheffer ↔ x ∈ lagrangeSubgroup A := by
  sorry

/-- 6.4: **the Appell subgroup** (Shapiro et al., Theorem 6.14, p. 142): the Sheffer sequence of
`x` is Appell iff `x` lies in the Appell subgroup. -/
theorem isAppell_toSheffer_iff [Nontrivial A] (x : RiordanGroup A) :
    IsAppell x.toSheffer ↔ x ∈ appellSubgroup A := by
  sorry

end RiordanGroup

/-- 6.5: **connection constants** (Roman, Chapter 5, §1, pp. 131–132; Rota–Kahaner–Odlyzko,
Theorem 7, Corollary 4, p. 710; Kung–Rota–Yan, Corollary 4.5.3, pp. 213–214): if `p` and `q`
are the basic sequences of `f(D)` and `h(D)`, then `pₙ = Σ_k c_{n,k} q_k` with `c_{n,k}` the
entries of `[1, h(f̄)]`, that is `Σ_n c_{n,k} tⁿ/n! = h(f̄(t))ᵏ/k!`. -/
theorem IsBasicSequence.eq_sum_connection {f h : A⟦X⟧} (hf₁ : IsUnit (PowerSeries.coeff 1 f))
    {p q : ℕ → A[X]} (hp : IsBasicSequence (derivativeActionₗ f) p)
    (hq : IsBasicSequence (derivativeActionₗ h) q) (n : ℕ) :
    p n = ∑ k ∈ range (n + 1),
      expRiordanArray 1 (h.subst (PowerSeries.substInvOfIsUnit f hf₁)) n k • q k := by
  sorry

end Umbral

end TauCetiRoadmap.FiniteOperatorCalculus
