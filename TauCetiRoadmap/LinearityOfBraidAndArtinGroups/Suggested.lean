module

public import Mathlib
public import TauCeti.GroupTheory.Coxeter.Artin
public import TauCeti.GroupTheory.SpecificGroups.Braid.Basic
public import TauCeti.KnotTheory.Burau.Basic

/-!
# Linearity of the braid groups and of the Artin groups of spherical type: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the one definition that
those statements need: the predicate that a pair of units of a commutative ring has a positive
evaluation. Every other target, with its API and its Checks, is specified in `README.md` only; in
particular the Lawrence-Krammer representation itself, with its matrices, appears here only
through the existence statements below.
-/

@[expose] public section

namespace TauCetiRoadmap.LinearityOfBraidAndArtinGroups

open Matrix

/-! ## Layer 1: matrix groups and specialisation -/

/-- An injective ring homomorphism induces an injective homomorphism of general linear groups
(README 1.1). -/
theorem generalLinearGroup_map_injective {n : Type*} [Fintype n] [DecidableEq n] {R S : Type*}
    [CommRing R] [CommRing S] (f : R →+* S) (hf : Function.Injective f) :
    Function.Injective (Matrix.GeneralLinearGroup.map (n := n) f) := by
  sorry

/-- A positive evaluation of two units `q`, `t` of a commutative ring (README, Conventions and
1.2): a ring homomorphism from the subring they generate to `ℝ` sending `t` to `0` and `q` to a
number strictly between `0` and `1`. -/
def HasPositiveEvaluation {R : Type*} [CommRing R] (q t : Rˣ) : Prop :=
  ∃ ev : Subring.closure ({(q : R), (t : R)} : Set R) →+* ℝ,
    ev ⟨t, Subring.subset_closure (Set.mem_insert_of_mem _ rfl)⟩ = 0 ∧
      0 < ev ⟨q, Subring.subset_closure (Set.mem_insert _ _)⟩ ∧
      ev ⟨q, Subring.subset_closure (Set.mem_insert _ _)⟩ < 1

/-- Two real units, the first equal to `1 / 2` and the second transcendental, have a positive
evaluation (README 1.2). -/
theorem hasPositiveEvaluation_real (q t : ℝˣ) (hq : (q : ℝ) = 1 / 2)
    (ht : Transcendental ℤ (t : ℝ)) : HasPositiveEvaluation q t := by
  sorry

/-- No positive evaluation exists over a finite ring (README 1.2). -/
theorem not_hasPositiveEvaluation_of_finite {R : Type*} [CommRing R] [Finite R] (q t : Rˣ) :
    ¬ HasPositiveEvaluation q t := by
  sorry

/-! ## Layer 3: the Burau representation -/

/-- The Burau representation over the Laurent polynomial ring is injective on at most three
strands (README 3.2). -/
theorem burau_injective_of_le_three {n : ℕ} (hn : n ≤ 3) (t : (LaurentPolynomial ℤ)ˣ)
    (ht : (t : LaurentPolynomial ℤ) = LaurentPolynomial.T 1) :
    Function.Injective (TauCeti.KnotTheory.burau n t) := by
  sorry

/-- The Burau representation on five or more strands is not injective, over every commutative ring
and for every unit (README 3.3). -/
theorem not_injective_burau {n : ℕ} (hn : 5 ≤ n) {R : Type*} [CommRing R] (t : Rˣ) :
    ¬ Function.Injective (TauCeti.KnotTheory.burau n t) := by
  sorry

/-! ## Layers 2 and 4: the Lawrence-Krammer representation is faithful -/

/-- Over a commutative ring with two units that have a positive evaluation, the braid group on
`n` strands has an injective representation of rank `n * (n - 1) / 2` (README 2.3 and 4.4). -/
theorem exists_injective_braidGroup_of_hasPositiveEvaluation (n : ℕ) {R : Type*} [CommRing R]
    (q t : Rˣ) (h : HasPositiveEvaluation q t) :
    ∃ f : TauCeti.BraidGroup n →* GL (Fin (n * (n - 1) / 2)) R, Function.Injective f := by
  sorry

/-! ## Layer 5: linearity -/

/-- Every Artin group of spherical type is linear over the real numbers (README 5.2). -/
theorem exists_injective_artinGroup_real {B : Type*} (M : CoxeterMatrix B) [Finite M.Group] :
    ∃ d : ℕ, ∃ f : TauCeti.ArtinGroup M →* GL (Fin d) ℝ, Function.Injective f := by
  sorry

/-- Every Artin group of spherical type is linear over the complex numbers (README 5.2). -/
theorem exists_injective_artinGroup_complex {B : Type*} (M : CoxeterMatrix B) [Finite M.Group] :
    ∃ d : ℕ, ∃ f : TauCeti.ArtinGroup M →* GL (Fin d) ℂ, Function.Injective f := by
  sorry

/-- The braid group on `n` strands has an injective representation of rank `n * (n - 1) / 2` over
the real numbers (README 5.3). -/
theorem exists_injective_braidGroup_real (n : ℕ) :
    ∃ f : TauCeti.BraidGroup n →* GL (Fin (n * (n - 1) / 2)) ℝ, Function.Injective f := by
  sorry

/-- **The braid groups are linear** (README 5.3): every braid group embeds in a general linear
group over the complex numbers. -/
theorem exists_injective_braidGroup_complex (n : ℕ) :
    ∃ d : ℕ, ∃ f : TauCeti.BraidGroup n →* Matrix.GeneralLinearGroup (Fin d) ℂ,
      Function.Injective f := by
  sorry

end TauCetiRoadmap.LinearityOfBraidAndArtinGroups
