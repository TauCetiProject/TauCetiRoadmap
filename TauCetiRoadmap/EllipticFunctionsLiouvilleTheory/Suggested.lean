module

public import Mathlib
import TauCeti.Analysis.Contour.Winding.AbsolutelyContinuous.StarConvex
public import TauCeti.Analysis.SpecialFunctions.Elliptic.Weierstrass.Zeta
public import TauCeti.Analysis.Contour.Residue.Basic
public import TauCeti.Analysis.Contour.Residue.LogDeriv
public import TauCeti.Analysis.Contour.Residue.Cycle
public import TauCeti.Analysis.Complex.RiemannSurface.FunctionField
public import TauCeti.Analysis.Complex.RiemannSurface.ComplexTorus
public import TauCeti.Analysis.Complex.RiemannSurface.FunctionField.Degree
public import TauCeti.Analysis.Contour.Winding.StarConvex
public import TauCeti.Analysis.Contour.Winding.Number.Concat
public import TauCeti.Analysis.Contour.Winding.Number.Segment.Bounds
public import TauCeti.Analysis.Contour.Winding.Integer
public import TauCeti.Analysis.Contour.LogDerivFTC

/-!
# Elliptic functions: Liouville's theorems and the field `ℂ(℘, ℘′)`: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headlines
of the README that carry a Lean name, each with every conclusion the README attaches to it, together
with the definitions their statements need. The README's other headlines are targets of the same
standing, stated there in prose with their locators or proof routes, and are not stated here: the
closure of elliptic functions under inversion, differentiation, translation and reflection (1.1);
unique representatives in a period parallelogram (1.2); the periods of `℘` are exactly the lattice
(1.3); the elliptic functions without zeros and those with the same principal parts (2.1); order `0`
means constant, the base-point independence of the order and the two kinds of elliptic function of
order two (2.3); the dimension count for poles of bounded order at given distinct points (3.1); the
product formula in Weierstrass's `σ` (3.2). The product formula is the one that cannot be stated
against the pinned libraries, which have no Weierstrass `σ` (it is owned by ModularCurvesPartII
§1.4a); the others are statable and are stated in prose with their routes. The entire case of
Liouville's first theorem is not a target: it is a composition of two Mathlib lemmas (README 2.1).

The conventions of the README are used throughout. A lattice is a Mathlib `PeriodPair` `L` with
lattice `L.lattice`. Functions are raw functions `ℂ → ℂ`; an identity between meromorphic
functions is stated on the filter `Filter.codiscrete ℂ`, that is, off a closed discrete set,
since raw values at poles are junk. Orders are Mathlib's `meromorphicOrderAt`, divisors are
`MeromorphicOn.divisor f Set.univ` (which is `0` where the order is `⊤`), and residues are Tau
Ceti's `TauCeti.Contour.residue`. The period parallelogram is half-open, so that each class
modulo the lattice meets it exactly once. The definitions carry no `sorry`. The implementation
namespace of the README is `PeriodPair`; the prototypes live in this roadmap's namespace.
-/

@[expose] public section

noncomputable section

open Filter Set Topology
open scoped Manifold

namespace TauCetiRoadmap.EllipticFunctionsLiouvilleTheory

/-! ## Layer 1: elliptic functions, period parallelograms and periods -/

section Basic

/-- 1.1: a function `f : ℂ → ℂ` is **elliptic** for the lattice of `L` when it is meromorphic on
`ℂ` and periodic with every lattice vector as period. -/
def IsEllipticFunction (L : PeriodPair) (f : ℂ → ℂ) : Prop :=
  Meromorphic f ∧ ∀ l ∈ L.lattice, Function.Periodic f l

/-- 1.1: the elliptic functions for `L` form a `ℂ`-subalgebra of the functions `ℂ → ℂ`. This is
the API object of §1.1, not a carrier of a later statement: its fields are the closure of elliptic
functions under constants, sums and products. -/
def ellipticSubalgebra (L : PeriodPair) : Subalgebra ℂ (ℂ → ℂ) where
  carrier := {f | IsEllipticFunction L f}
  mul_mem' := fun {_ _} hf hg ↦ ⟨hf.1.mul hg.1, fun l hl ↦ (hf.2 l hl).mul (hg.2 l hl)⟩
  add_mem' := fun {_ _} hf hg ↦ ⟨hf.1.add hg.1, fun l hl ↦ (hf.2 l hl).add (hg.2 l hl)⟩
  algebraMap_mem' := fun _ ↦ ⟨fun z ↦ MeromorphicAt.const _ z, fun _ _ _ ↦ rfl⟩

/-- 1.2: the half-open **period parallelogram** with corner `a`,
`{a + s ω₁ + t ω₂ : 0 ≤ s < 1, 0 ≤ t < 1}`. -/
def periodParallelogram (L : PeriodPair) (a : ℂ) : Set ℂ :=
  {z | ∀ i, L.basis.repr (z - a) i ∈ Ico (0 : ℝ) 1}

/-- 1.2: a meromorphic function on `ℂ` has finitely many zeros and poles in a period
parallelogram. -/
theorem finite_support_divisor_inter_periodParallelogram (L : PeriodPair) {f : ℂ → ℂ}
    (hf : Meromorphic f) (a : ℂ) :
    (Function.support (MeromorphicOn.divisor f Set.univ) ∩ periodParallelogram L a).Finite := by
  sorry

/-- 1.2: a sum of a lattice-periodic quantity over a period parallelogram does not depend on the
corner. -/
theorem finsum_mem_periodParallelogram_eq {M : Type*} [AddCommMonoid M] (L : PeriodPair)
    {g : ℂ → M} (hg : ∀ l ∈ L.lattice, Function.Periodic g l) (a b : ℂ) :
    ∑ᶠ z ∈ periodParallelogram L a, g z = ∑ᶠ z ∈ periodParallelogram L b, g z := by
  sorry

/-- 1.3: the **periods** of a function `f : ℂ → ℂ`, the additive subgroup of the `p` with
`f (z + p) = f z` for all `z`. -/
def periods (f : ℂ → ℂ) : AddSubgroup ℂ where
  carrier := {p | Function.Periodic f p}
  add_mem' := fun ha hb ↦ ha.add_period hb
  zero_mem' := fun z ↦ by simp
  neg_mem' := fun ha ↦ ha.neg

/-- 1.3: the periods of a meromorphic function that is not constant off a discrete set form a
discrete subgroup of `ℂ`. -/
theorem discreteTopology_periods {f : ℂ → ℂ} (hf : Meromorphic f)
    (hc : ¬ ∃ c : ℂ, f =ᶠ[codiscrete ℂ] fun _ ↦ c) : DiscreteTopology (periods f) := by
  sorry

/-- 1.3: the periods of a non-constant elliptic function are the lattice of a period pair. -/
theorem IsEllipticFunction.exists_periodPair_periods_eq {L : PeriodPair} {f : ℂ → ℂ}
    (hf : IsEllipticFunction L f) (hc : ¬ ∃ c : ℂ, f =ᶠ[codiscrete ℂ] fun _ ↦ c) :
    ∃ L' : PeriodPair, (L'.lattice : Set ℂ) = periods f := by
  sorry

end Basic

/-! ## Layer 2: Liouville's theorems and Abel's condition -/

section Liouville

variable {L : PeriodPair} {f g : ℂ → ℂ}

/-- 2.1: an elliptic function without poles is constant off a discrete set. -/
theorem IsEllipticFunction.exists_eventuallyEq_const (hf : IsEllipticFunction L f)
    (hpole : ∀ z, 0 ≤ meromorphicOrderAt f z) :
    ∃ c : ℂ, f =ᶠ[codiscrete ℂ] fun _ ↦ c := by
  sorry

/-- 2.1: two elliptic functions, neither vanishing off a discrete set, with the same divisor
differ by a nonzero constant factor. -/
theorem IsEllipticFunction.exists_eventuallyEq_const_mul_of_divisor_eq
    (hf : IsEllipticFunction L f) (hg : IsEllipticFunction L g)
    (hf0 : ¬ f =ᶠ[codiscrete ℂ] 0) (hg0 : ¬ g =ᶠ[codiscrete ℂ] 0)
    (hd : MeromorphicOn.divisor f Set.univ = MeromorphicOn.divisor g Set.univ) :
    ∃ c : ℂ, c ≠ 0 ∧ f =ᶠ[codiscrete ℂ] fun z ↦ c * g z := by
  sorry

/-- 2.2: **Liouville's second theorem.** The residues of an elliptic function in a period
parallelogram add up to zero. -/
theorem IsEllipticFunction.finsum_residue_eq_zero (hf : IsEllipticFunction L f) (a : ℂ) :
    ∑ᶠ z ∈ periodParallelogram L a, TauCeti.Contour.residue f z = 0 := by
  sorry

/-- 2.3: the **order** of a function for `L`: the number of its poles in the period
parallelogram with corner `0`, counted with multiplicity. -/
def ellipticOrder (L : PeriodPair) (f : ℂ → ℂ) : ℕ :=
  ∑ᶠ z ∈ periodParallelogram L 0, (-(MeromorphicOn.divisor f Set.univ z)).toNat

/-- 2.3: **Liouville's third theorem.** An elliptic function has as many zeros as poles in a
period parallelogram, counted with multiplicity. -/
theorem IsEllipticFunction.finsum_divisor_eq_zero (hf : IsEllipticFunction L f) (a : ℂ) :
    ∑ᶠ z ∈ periodParallelogram L a, MeromorphicOn.divisor f Set.univ z = 0 := by
  sorry

/-- 2.3: an elliptic function takes every value as often as its order in a period
parallelogram, counted with multiplicity. -/
theorem IsEllipticFunction.finsum_toNat_divisor_sub_const (hf : IsEllipticFunction L f)
    (a c : ℂ) :
    ∑ᶠ z ∈ periodParallelogram L a, (MeromorphicOn.divisor (fun w ↦ f w - c) Set.univ z).toNat =
      ellipticOrder L f := by
  sorry

/-- 2.3: a non-constant elliptic function has order at least two. -/
theorem IsEllipticFunction.two_le_ellipticOrder (hf : IsEllipticFunction L f)
    (hc : ¬ ∃ c : ℂ, f =ᶠ[codiscrete ℂ] fun _ ↦ c) : 2 ≤ ellipticOrder L f := by
  sorry

/-- 2.3: the derivative of a non-constant elliptic function of order `m` has order between
`m + 1` and `2 m`. -/
theorem IsEllipticFunction.ellipticOrder_deriv (hf : IsEllipticFunction L f)
    (hc : ¬ ∃ c : ℂ, f =ᶠ[codiscrete ℂ] fun _ ↦ c) :
    ellipticOrder L f + 1 ≤ ellipticOrder L (deriv f) ∧
      ellipticOrder L (deriv f) ≤ 2 * ellipticOrder L f := by
  sorry

/-- 2.4: **Abel's condition.** The zeros of an elliptic function in a period parallelogram,
minus its poles, counted with multiplicity, add up to a lattice vector. -/
theorem IsEllipticFunction.finsum_divisor_mul_mem_lattice (hf : IsEllipticFunction L f)
    (a : ℂ) :
    ∑ᶠ z ∈ periodParallelogram L a, (MeromorphicOn.divisor f Set.univ z : ℂ) * z ∈ L.lattice := by
  sorry

end Liouville

/-! ## Layer 3: elliptic functions from `ζ` and `σ` -/

section Construction

/-- 3.1: a constant plus a combination of `ζ(z - u)` and its derivatives whose `ζ`-coefficients
add up to zero is elliptic. -/
theorem isEllipticFunction_add_sum_iteratedDeriv_weierstrassZeta (L : PeriodPair) (C : ℂ)
    (s : Finset ℂ) (n : ℕ) (c : ℂ → ℕ → ℂ) (hres : ∑ u ∈ s, c u 0 = 0) :
    IsEllipticFunction L fun z ↦
      C + ∑ u ∈ s, ∑ j ∈ Finset.range n, c u j * iteratedDeriv j L.weierstrassZeta (z - u) := by
  sorry

/-- 3.1: **Hermite's decomposition.** Every elliptic function is, off a discrete set, a constant
plus a combination of `ζ(z - u)` and its derivatives over a finite set `s` of points of a period
parallelogram containing its poles there, the coefficient of `ζ(z - u)` being the residue at
`u`. -/
theorem IsEllipticFunction.exists_eventuallyEq_add_sum_iteratedDeriv_weierstrassZeta
    {L : PeriodPair} {f : ℂ → ℂ} (hf : IsEllipticFunction L f) :
    ∃ (C : ℂ) (s : Finset ℂ) (n : ℕ) (c : ℂ → ℕ → ℂ),
      (s : Set ℂ) ⊆ periodParallelogram L 0 ∧
      (∀ u ∈ periodParallelogram L 0, meromorphicOrderAt f u < 0 → u ∈ s) ∧
      (∀ u ∈ s, c u 0 = TauCeti.Contour.residue f u) ∧
      f =ᶠ[codiscrete ℂ] fun z ↦
        C + ∑ u ∈ s, ∑ j ∈ Finset.range n, c u j * iteratedDeriv j L.weierstrassZeta (z - u) := by
  sorry

/-- 3.1: the decomposition is unique: a combination over points of one period parallelogram
that vanishes off a discrete set has all coefficients zero. -/
theorem eq_zero_of_add_sum_iteratedDeriv_weierstrassZeta_eventuallyEq_zero (L : PeriodPair)
    (a C : ℂ) (s : Finset ℂ) (n : ℕ) (c : ℂ → ℕ → ℂ) (hs : (s : Set ℂ) ⊆ periodParallelogram L a)
    (h : (fun z ↦ C + ∑ u ∈ s, ∑ j ∈ Finset.range n,
      c u j * iteratedDeriv j L.weierstrassZeta (z - u)) =ᶠ[codiscrete ℂ] 0) :
    C = 0 ∧ ∀ u ∈ s, ∀ j < n, c u j = 0 := by
  sorry

/-- 3.2: **Abel's theorem.** A finitely supported divisor on a period parallelogram is the
divisor there of an elliptic function not vanishing off a discrete set exactly when its degree
is `0` and its weighted sum of points is a lattice vector. -/
theorem exists_isEllipticFunction_divisor_eq_iff (L : PeriodPair) (a : ℂ) (D : ℂ →₀ ℤ)
    (hD : (D.support : Set ℂ) ⊆ periodParallelogram L a) :
    (∃ f : ℂ → ℂ, IsEllipticFunction L f ∧ ¬ f =ᶠ[codiscrete ℂ] 0 ∧
      ∀ z ∈ periodParallelogram L a, MeromorphicOn.divisor f Set.univ z = D z) ↔
      (D.sum fun _ n ↦ n) = 0 ∧ (D.sum fun z n ↦ (n : ℂ) * z) ∈ L.lattice := by
  sorry

end Construction

/-! ## Layer 4: the field `ℂ(℘, ℘′)` -/

section Field

variable {L : PeriodPair} {f g : ℂ → ℂ}

/-- 4.1: an even elliptic function is, off a discrete set, a rational function of `℘`. -/
theorem IsEllipticFunction.exists_ratFunc_of_even (hf : IsEllipticFunction L f)
    (heven : (fun z ↦ f (-z)) =ᶠ[codiscrete ℂ] f) :
    ∃ R : RatFunc ℂ, f =ᶠ[codiscrete ℂ] fun z ↦ R.eval (RingHom.id ℂ) (L.weierstrassP z) := by
  sorry

/-- 4.1: an even elliptic function with poles only at lattice points is, off a discrete set, a
polynomial in `℘` of degree half its order. -/
theorem IsEllipticFunction.exists_polynomial_of_even (hf : IsEllipticFunction L f)
    (heven : (fun z ↦ f (-z)) =ᶠ[codiscrete ℂ] f)
    (hpole : ∀ z ∉ L.lattice, 0 ≤ meromorphicOrderAt f z) :
    ∃ p : Polynomial ℂ, (f =ᶠ[codiscrete ℂ] fun z ↦ p.eval (L.weierstrassP z)) ∧
      2 * p.natDegree = ellipticOrder L f := by
  sorry

/-- 4.2: every elliptic function is, off a discrete set, `R(℘) + ℘′ S(℘)` with rational
functions `R` and `S`. -/
theorem IsEllipticFunction.exists_ratFunc (hf : IsEllipticFunction L f) :
    ∃ R S : RatFunc ℂ, f =ᶠ[codiscrete ℂ] fun z ↦
      R.eval (RingHom.id ℂ) (L.weierstrassP z) +
        L.derivWeierstrassP z * S.eval (RingHom.id ℂ) (L.weierstrassP z) := by
  sorry

/-- 4.2: the representation `R(℘) + ℘′ S(℘)` is unique. -/
theorem ratFunc_eq_zero_of_eventuallyEq_zero (L : PeriodPair) (R S : RatFunc ℂ)
    (h : (fun z ↦ R.eval (RingHom.id ℂ) (L.weierstrassP z) +
      L.derivWeierstrassP z * S.eval (RingHom.id ℂ) (L.weierstrassP z)) =ᶠ[codiscrete ℂ] 0) :
    R = 0 ∧ S = 0 := by
  sorry

/-- 4.3: two elliptic functions `f`, `g`, at least one of them non-constant, satisfy a
polynomial relation `P(f, g) = 0` of degree at most the order of `f` in `g` and at most the
order of `g` in `f`. -/
theorem IsEllipticFunction.exists_mvPolynomial_eval_eq_zero (hf : IsEllipticFunction L f)
    (hg : IsEllipticFunction L g)
    (hc : (¬ ∃ c : ℂ, f =ᶠ[codiscrete ℂ] fun _ ↦ c) ∨ ¬ ∃ c : ℂ, g =ᶠ[codiscrete ℂ] fun _ ↦ c) :
    ∃ P : MvPolynomial (Fin 2) ℂ, P ≠ 0 ∧ P.degreeOf 1 ≤ ellipticOrder L f ∧
      P.degreeOf 0 ≤ ellipticOrder L g ∧
      (fun z ↦ MvPolynomial.eval ![f z, g z] P) =ᶠ[codiscrete ℂ] 0 := by
  sorry

/-- 4.3: **addition theorem for `℘`.** For `z, w ∉ Λ` with `℘(z) ≠ ℘(w)`,
`℘(z + w) = ((℘′(z) − ℘′(w)) / (℘(z) − ℘(w)))² / 4 − ℘(z) − ℘(w)`. -/
theorem weierstrassP_add (L : PeriodPair) {z w : ℂ} (hz : z ∉ L.lattice) (hw : w ∉ L.lattice)
    (h : L.weierstrassP z ≠ L.weierstrassP w) :
    L.weierstrassP (z + w) =
      ((L.derivWeierstrassP z - L.derivWeierstrassP w) /
        (L.weierstrassP z - L.weierstrassP w)) ^ 2 / 4 - L.weierstrassP z - L.weierstrassP w := by
  sorry

/-- 4.3: **addition theorem for `℘′`.** For `z, w ∉ Λ` with `℘(z) ≠ ℘(w)` and
`m = (℘′(z) − ℘′(w)) / (℘(z) − ℘(w))`, `℘′(z + w) = −m (℘(z + w) − ℘(z)) − ℘′(z)`: the points
`(℘(z), ℘′(z))`, `(℘(w), ℘′(w))` and `(℘(z + w), −℘′(z + w))` lie on one line. -/
theorem derivWeierstrassP_add (L : PeriodPair) {z w : ℂ} (hz : z ∉ L.lattice)
    (hw : w ∉ L.lattice) (h : L.weierstrassP z ≠ L.weierstrassP w) :
    L.derivWeierstrassP (z + w) =
      -((L.derivWeierstrassP z - L.derivWeierstrassP w) /
          (L.weierstrassP z - L.weierstrassP w)) *
        (L.weierstrassP (z + w) - L.weierstrassP z) - L.derivWeierstrassP z := by
  sorry

/-- 4.3: **algebraic addition theorem.** An elliptic function `f` satisfies a polynomial relation
between `f(z)`, `f(w)` and `f(z + w)`. -/
theorem IsEllipticFunction.exists_mvPolynomial_eval_add_eq_zero (hf : IsEllipticFunction L f) :
    ∃ P : MvPolynomial (Fin 3) ℂ, P ≠ 0 ∧ ∀ᶠ w in codiscrete ℂ, ∀ᶠ z in codiscrete ℂ,
      MvPolynomial.eval ![f z, f w, f (z + w)] P = 0 := by
  sorry

/-- 4.4: an elliptic function descends to a unique meromorphic function on the torus `ℂ / Λ`,
agreeing with it off a discrete set. -/
theorem IsEllipticFunction.existsUnique_meromorphicFunction (hf : IsEllipticFunction L f) :
    ∃! F : TauCeti.RiemannSurface.MeromorphicFunction (AddAction.orbitRel.Quotient L.lattice ℂ),
      f =ᶠ[codiscrete ℂ] fun z ↦ F.finitePart (Quotient.mk _ z) := by
  sorry

/-- 4.4: every meromorphic function on the torus `ℂ / Λ` lifts to an elliptic function. -/
theorem isEllipticFunction_finitePart_mk (L : PeriodPair)
    (F : TauCeti.RiemannSurface.MeromorphicFunction (AddAction.orbitRel.Quotient L.lattice ℂ)) :
    IsEllipticFunction L fun z ↦ F.finitePart (Quotient.mk _ z) := by
  sorry

/-- 4.4: the field of meromorphic functions on `ℂ / Λ` is generated over `ℂ` by the functions
`P`, `P'` that `℘` and `℘′` descend to. -/
theorem adjoin_eq_top (L : PeriodPair)
    (P P' : TauCeti.RiemannSurface.MeromorphicFunction (AddAction.orbitRel.Quotient L.lattice ℂ))
    (hP : L.weierstrassP =ᶠ[codiscrete ℂ] fun z ↦ P.finitePart (Quotient.mk _ z))
    (hP' : L.derivWeierstrassP =ᶠ[codiscrete ℂ] fun z ↦ P'.finitePart (Quotient.mk _ z)) :
    IntermediateField.adjoin ℂ {P, P'} = ⊤ := by
  sorry

/-- 4.4: the field of meromorphic functions on `ℂ / Λ` has degree `2` over the subfield
generated by the function `P` that `℘` descends to. -/
theorem finrank_adjoin_eq_two (L : PeriodPair)
    (P : TauCeti.RiemannSurface.MeromorphicFunction (AddAction.orbitRel.Quotient L.lattice ℂ))
    (hP : L.weierstrassP =ᶠ[codiscrete ℂ] fun z ↦ P.finitePart (Quotient.mk _ z)) :
    Module.finrank (IntermediateField.adjoin ℂ {P})
      (TauCeti.RiemannSurface.MeromorphicFunction
        (AddAction.orbitRel.Quotient L.lattice ℂ)) = 2 := by
  sorry

end Field

/-! ## Library declarations consumed

The Mathlib and Tau Ceti declarations named in the README. -/

#check @PeriodPair.weierstrassP
#check @PeriodPair.derivWeierstrassP
#check @PeriodPair.periodic_weierstrassP
#check @PeriodPair.periodic_derivWeierstrassP
#check @PeriodPair.meromorphic_weierstrassP
#check @PeriodPair.meromorphic_derivWeierstrassP
#check @PeriodPair.order_weierstrassP
#check @PeriodPair.analyticOnNhd_weierstrassP
#check @PeriodPair.weierstrassP_neg
#check @PeriodPair.derivWeierstrassP_neg
#check @PeriodPair.derivWeierstrassP_sq
#check @PeriodPair.basis
#check @PeriodPair.g₂
#check @PeriodPair.g₃
#check @ZSpan.fundamentalDomain
#check @ZSpan.exist_unique_vadd_mem_fundamentalDomain
#check @PeriodPair.lattice_eq_span_range_basis
#check @Meromorphic
#check @meromorphicOrderAt
#check @MeromorphicOn.divisor
#check @Filter.codiscrete
#check @RatFunc.eval
#check @MvPolynomial.degreeOf
#check @Differentiable.apply_eq_apply_of_bounded
#check @IsZLattice.isCompact_range_of_periodic
#check @Meromorphic.deriv
#check @Meromorphic.logDeriv
#check @Function.Periodic
#check @PeriodPair.weierstrassZeta
#check @PeriodPair.hasDerivAt_weierstrassZeta
#check @PeriodPair.differentiableOn_weierstrassZeta
#check @PeriodPair.hasSumLocallyUniformly_weierstrassZeta
#check @PeriodPair.weierstrassZeta_add_coe
#check @PeriodPair.quasiPeriod
#check @TauCeti.Contour.residue
#check @TauCeti.Contour.residue_logDeriv_eq_meromorphicOrderAt
#check @TauCeti.Contour.classicalResidueTheorem_nullHomologous
#check @AbsolutelyContinuousOnInterval.isNullHomologous_of_starConvex
#check @TauCeti.Contour.windingNumber_concat
#check @TauCeti.Contour.windingNumber_segment_interval
#check @TauCeti.Contour.windingNumber_segment_re_mem_Ioo
#check @TauCeti.Contour.exists_int_windingNumber_of_closed
#check @AbsolutelyContinuousOnInterval.windingNumber_comp_eq_integral_logDeriv
#check @TauCeti.RiemannSurface.MeromorphicFunction
#check @TauCeti.RiemannSurface.MeromorphicFunction.finitePart
#check @TauCeti.RiemannSurface.MeromorphicFunction.instField
#check @TauCeti.RiemannSurface.MeromorphicFunction.ofMeromorphic
#check @TauCeti.RiemannSurface.MeromorphicFunction.meromorphicAt_finitePart
#check @TauCeti.RiemannSurface.MeromorphicFunction.eq_of_eventuallyEq_finitePart
#check @TauCeti.RiemannSurface.MeromorphicFunction.exists_algebraMap_eq_of_forall_ne_infty
#check @TauCeti.RiemannSurface.fiberMultiplicitySum_eq_degree
#check @TauCeti.RiemannSurface.MeromorphicFunction.exists_monic_natDegree_eq_degree_eval₂_eq_zero
#check @TauCeti.RiemannSurface.MeromorphicFunction.natDegree_minpoly_ratFunc_le

end TauCetiRoadmap.EllipticFunctionsLiouvilleTheory

/-- 4.5: **the chord law with `ζ`-slope.** For `z, w ∉ Λ` with `z + w ∉ Λ` and
`m = 2 (ζ(z + w) - ζ(z) - ζ(w))`: `℘'(z) - ℘'(w) = m (℘(z) - ℘(w))`,
`℘(z + w) = m² / 4 - ℘(z) - ℘(w)`, `℘'(z + w) = m (℘(z) - ℘(z + w)) - ℘'(z)` and
`℘''(z) = 2 (℘(z) - ℘(z + w)) (℘(z) - ℘(w)) + m ℘'(z)`, the tangent case `z - w ∈ Λ`
included. -/
theorem TauCetiRoadmap.EllipticFunctionsLiouvilleTheory.weierstrassZeta_chord_law (L : PeriodPair)
    {z w m : ℂ} (hz : z ∉ L.lattice) (hw : w ∉ L.lattice) (hzw : z + w ∉ L.lattice)
    (hm : m = 2 * (L.weierstrassZeta (z + w) - L.weierstrassZeta z - L.weierstrassZeta w)) :
    L.derivWeierstrassP z - L.derivWeierstrassP w = m * (L.weierstrassP z - L.weierstrassP w) ∧
      L.weierstrassP (z + w) = m ^ 2 / 4 - L.weierstrassP z - L.weierstrassP w ∧
      L.derivWeierstrassP (z + w) =
        m * (L.weierstrassP z - L.weierstrassP (z + w)) - L.derivWeierstrassP z ∧
      deriv L.derivWeierstrassP z =
        2 * (L.weierstrassP z - L.weierstrassP (z + w)) * (L.weierstrassP z - L.weierstrassP w) +
          m * L.derivWeierstrassP z := by
  sorry
