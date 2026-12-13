module

import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
import Mathlib.RingTheory.ReesAlgebra
import Mathlib.Tactic.TypeStar
import TauCeti.Geometry.Toric.Algebraic.Cone.Basic
import TauCeti.Geometry.Toric.Algebraic.DualSemigroup.Basic

/-!
# Toroidal embeddings, Kato fans and the dictionary with cone complexes: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states, against the pinned
Mathlib and Tau Ceti and each with `sorry`, the headline theorems of the roadmap that are statable
there, with the two definitions their statements need; the README carries every other target, its
API and its checks.

A fine saturated monoid `P` with torsion-free group is presented here as the dual semigroup
`P = σ^∨ ∩ M` (`TauCeti.Toric.dualSemigroup`) of a salient rational cone `σ` in `N ⊗ ℝ`, with
`M = Hom(N, ℤ)`; every such monoid is of this form, with `σ` its cone (README 0.1 for the sharp
quotient `P/P^×`, of which `P` is the product with the lattice `P^×`), so this presentation loses no
generality. A finitely generated ideal `J` of `P` is presented by a finite set
`G` of generators, `J = G + P`.

Stated here, the affine toric model of the second headline (README 1.3):

* `isIntegral_reesAlgebra_monomialIdeal_iff`: the integral closure of the Rees algebra
  `ℤ[P][ℤ[J] t]` in `ℤ[P][t]` is `⊕ₙ ℤ[(nJ)^sat] tⁿ`; so the integral closure of `ℤ[J]ⁿ` is
  `ℤ[(nJ)^sat]`, and that of `ℤ[J]` is `ℤ[J^sat]`;
* `exists_pow_monomialIdeal_saturatedMultiple`: there is `n₀` such that for every `n ≥ n₀` and every
  `k`, `ℤ[(nJ)^sat]^k = ℤ[(knJ)^sat]`. With the first statement this says that the Rees algebra of
  `ℤ[(nJ)^sat]` is the `n`-th Veronese subring of the normalized Rees algebra of `ℤ[J]`, so that the
  normalized blow-up of `A_P = Spec ℤ[P]` along `ℤ[J]` is the blow-up along `ℤ[(nJ)^sat]`.

Not statable at the pins. Mathlib and Tau Ceti have no log structures, log regular pairs, log
smooth or log étale morphisms or log differentials (README Conventions: CrystallineCohomology
CR.5:log-algebra.1–4 and CR.5.1, AdicCoefficientsAndComparisonsPartII §4.1), hence no toroidal
schemes (README 2.2); and no cone complexes or subdivisions of them (ConeComplexesAndSubdivisions
§§1.1, 2.1). So the following are not statable:

* the dictionary between subdivisions of the cone complex and toroidal modifications, with the
  lifting criterion (README 4.4, 4.2);
* the toroidal blow-up of a coherent fractional ideal of the log structure as the modification of
  the subdivision of `−ord_J`, the integral closure `J^sat·O_X` of a toroidal ideal and the
  saturation threshold on a toroidal scheme, and toroidal blow-ups as the modifications of
  projective subdivisions (README 5.2–5.4): they also lack the coherent ideals of the log
  structure;
* the regularity criterion, toroidal resolution and principalization (README 6.1, 6.4, 6.5);
* equidimensionality and reduced fibres of toroidal morphisms in characteristic `0`
  (README 7.2, 7.3);
* the resolution of log regular pairs by regular toroidal schemes (README 8.3);
* the comparison with chart-based toroidal embeddings and the log Jacobian criterion
  (README 9.1–9.3);
* in the affine model itself, that the normalized blow-up of `A_P` along `ℤ[J]` is the toric
  modification of the subdivision of `σ` by `−ord_J` (README 1.3, first statement): it lacks the
  toric scheme of a fan over `ℤ` (WeilConjectures §6.2); Tau Ceti's toric schemes of fans are
  over `ℂ`.
-/

open Polynomial TauCeti.Toric

namespace TauCetiRoadmap.ToroidalEmbeddings

noncomputable section

universe u

/-! ## Layer 1: Affine toric models over ℤ -/

/-- The saturation `(nJ)^sat` of the `n`-th multiple of the ideal `J = G + P` of `P = σ^∨ ∩ M`
(README 0.2 and 1.3): the `m` with `c • m ∈ c(nJ) = (cn)J` for some `c ≥ 1`, where `(cn)J` is the
set of sums of `cn` elements of `G` and an element of `P`. It is recorded as a subset of `P`, which
contains it because `P` is saturated. For `n = 0` it is `P`. -/
def saturatedMultiple {N : Type u} [AddCommGroup N] {V : Type*} [AddCommGroup V] [Module ℝ V]
    {i : N →+ V} (hi : IsIntegralLattice i) (σ : PointedCone ℝ V)
    (G : Finset (dualSemigroup hi σ)) (n : ℕ) : Set (dualSemigroup hi σ) :=
  {p | ∃ c : ℕ, 0 < c ∧ ∃ s : Multiset (dualSemigroup hi σ), (∀ g ∈ s, g ∈ G) ∧
    Multiset.card s = c * n ∧
      c • (p : N →+ ℤ) - ((s.sum : dualSemigroup hi σ) : N →+ ℤ) ∈ dualSemigroup hi σ}

/-- The monomial ideal `ℤ[S]` of `ℤ[P]` spanned by the monomials `x^p`, `p ∈ S`, for a subset `S` of
`P = σ^∨ ∩ M` (README 1.3). For an ideal `S` of `P` it consists of the elements of `ℤ[P]` all of
whose exponents lie in `S`. -/
def monomialIdeal {N : Type u} [AddCommGroup N] {V : Type*} [AddCommGroup V] [Module ℝ V]
    {i : N →+ V} (hi : IsIntegralLattice i) (σ : PointedCone ℝ V) (S : Set (dualSemigroup hi σ)) :
    Ideal (AddMonoidAlgebra ℤ (dualSemigroup hi σ)) :=
  Ideal.span (AddMonoidAlgebra.of' ℤ (dualSemigroup hi σ) '' S)

/-- **Integral closure of monomial ideals of toric monoid algebras** (README 1.3; Abramovich–Temkin
2017, Lemma 5.3.5, by the route of README 1.3, which does not use that the Rees monoid of a saturated
ideal is saturated). Let `σ` be a salient rational cone, `P = σ^∨ ∩ M` and `J = G + P` the ideal of
`P` generated by a finite set `G`. An element `f = Σ fₙ tⁿ` of `ℤ[P][t]` is integral over the
Rees algebra `ℤ[P][ℤ[J] t]` exactly when `fₙ ∈ ℤ[(nJ)^sat]` for every `n`. By the Rees-algebra
description of integral closure (IntegralClosureOfIdealsAndReductionsPartII §6.5), the integral
closure of `ℤ[J]ⁿ` in `ℤ[P]` is `ℤ[(nJ)^sat]`. For `G = ∅` the ideal `ℤ[J]` is `0`, `(nJ)^sat` is
empty for `n ≥ 1`, and the statement says that the domain `ℤ[P]` is integrally closed in `ℤ[P][t]`. -/
theorem isIntegral_reesAlgebra_monomialIdeal_iff {N : Type u} [AddCommGroup N] {V : Type*}
    [AddCommGroup V] [Module ℝ V] {i : N →+ V} (hi : IsIntegralLattice i) {σ : PointedCone ℝ V}
    (hσ : IsToricCone i σ) (G : Finset (dualSemigroup hi σ))
    (f : (AddMonoidAlgebra ℤ (dualSemigroup hi σ))[X]) :
    IsIntegral (reesAlgebra (monomialIdeal hi σ G)) f ↔
      ∀ n, f.coeff n ∈ monomialIdeal hi σ (saturatedMultiple hi σ G n) := by
  sorry

/-- **The saturation threshold** (README 1.3; after Abramovich–Temkin 2017, Lemma 5.1.3, which states
the consequence for blow-ups below). Let `σ` be a
salient rational cone, `P = σ^∨ ∩ M` and `J = G + P` the ideal of `P` generated by a finite set `G`
(for `G = ∅`, `ℤ[J] = 0` and `n₀ = 1` serves). There is `n₀` such that for every `n ≥ n₀` and
every `k`, `ℤ[(nJ)^sat]^k = ℤ[(knJ)^sat]`: every multiple of `(nJ)^sat` is saturated. With
`isIntegral_reesAlgebra_monomialIdeal_iff`, the Rees algebra of `ℤ[(nJ)^sat]` is then the `n`-th
Veronese subring of the normalized Rees algebra `⊕ₖ ℤ[(kJ)^sat] tᵏ` of `ℤ[J]`, so the normalized
blow-up of `Spec ℤ[P]` along `ℤ[J]` is its blow-up along `ℤ[(nJ)^sat]`. -/
theorem exists_pow_monomialIdeal_saturatedMultiple {N : Type u} [AddCommGroup N] {V : Type*}
    [AddCommGroup V] [Module ℝ V] {i : N →+ V} (hi : IsIntegralLattice i) {σ : PointedCone ℝ V}
    (hσ : IsToricCone i σ) (G : Finset (dualSemigroup hi σ)) :
    ∃ n₀ : ℕ, ∀ n, n₀ ≤ n → ∀ k : ℕ,
      monomialIdeal hi σ (saturatedMultiple hi σ G n) ^ k =
        monomialIdeal hi σ (saturatedMultiple hi σ G (k * n)) := by
  sorry

end

end TauCetiRoadmap.ToroidalEmbeddings
