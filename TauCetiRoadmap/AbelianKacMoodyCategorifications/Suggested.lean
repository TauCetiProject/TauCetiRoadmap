/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
import Mathlib
import TauCeti.Algebra.NilHecke.Basic

/-!
# Kac–Moody categorifications on locally finite and Schurian categories: target signatures

This file is not the roadmap: the roadmap is `README.md`, which is definitive. This file is read
as suggested forms, never as an exhaustive checklist. It states some of the roadmap's targets
against the pinned Mathlib and Tau Ceti, each with `sorry`, with only the definitions their
statements need.

The headline theorems (README Summary) are: the structure of `E_i L` for a simple object `L`
(simple head and socle, endomorphisms `k[x]/(x^ε_i(L))`) and the crystal it defines (§2.1); the
perfect basis of simple classes and the dual perfect basis of projective covers, with normality
(§2.2); Losev's tensor product rule on highest-weight categorifications (§2.4); the generalized
cyclotomic quotients `H_Z(μ|ν)` with their universal property, finiteness and endomorphism ring
`Z` of the empty word (§3.2), and the mixed-sequence categories (§3.3); and unfurling, with the
tricolore basis and tensor product theorems (Layer 4).

Not statable at the pins:

* Every headline lacks the 2-category `𝒰` of TwoKacMoodyAlgebras §§0.2–0.3 and its
  2-representations (TwoKacMoodyAlgebras §3.1): presentations of `k`-linear 2-categories by
  generators and relations, which Mathlib does not have.
* The crystal statements of §§2.1–2.2 also lack the seminormal crystals of KacMoodyPartII §0.3 and
  the perfect bases of Berenstein–Kazhdan; §2.4 lacks the finite highest weight categories of
  StratifiedAlgebras, on which its lower finite ones are built.
* The quotients of §3.2 and the categories of Layer 4 lack `𝒰` and the completed quiver Hecke
  algebras of README §4.1.

Stated here, as the foundations the headlines are built on:

* README §0.1: locally finite abelian categories (`IsLocallyFiniteAbelian`) and Schurian
  categories (`IsSchurian`, with `A-mod^lfd` modelled on a small `k`-linear category `A`).
  Takeuchi's theorem lands in Tau Ceti's `TauCeti.FGComoduleCat`, which this file does not
  import.
* README §0.2: sweet functors (`SweetFunctor`), their exactness, and the criterion that a
  transformation of sweet functors invertible on simple objects is invertible, in the locally
  finite abelian case.
* README §0.4: the deformed nilHecke quotients, on Tau Ceti's `TauCeti.NilHeckeAlgebra`. The
  commutative ring `R` plays the role of the README's `Z`.

The graded and ungraded modules and change of field of §0.3, and the new-dot formula of §2.3,
which needs a categorification, are not stated.
-/

noncomputable section

open CategoryTheory CategoryTheory.Limits TauCeti Polynomial

namespace TauCetiRoadmap.AbelianKacMoodyCategorifications

universe v u

section Categories

variable (k : Type v) [Field k]

/-- README §0.1: a locally finite abelian `k`-linear category: essentially small, with
finite-dimensional Hom spaces, and every object of finite length (artinian and noetherian). -/
class IsLocallyFiniteAbelian (C : Type u) [Category.{v} C] [Abelian C] [Linear k C] : Prop where
  essentiallySmall : EssentiallySmall.{v} C
  finiteDimensional_hom (X Y : C) : FiniteDimensional k (X ⟶ Y)
  isArtinianObject (X : C) : IsArtinianObject X
  isNoetherianObject (X : C) : IsNoetherianObject X

/-- README §0.1: the modules `A-mod^lfd` over a small `k`-linear category `A`, viewed as a locally
unital algebra: `k`-linear functors to `k`-modules with finite-dimensional values. -/
def LfdModules (A : Type v) [SmallCategory A] [Preadditive A] [Linear k A] : Type _ :=
  ObjectProperty.FullSubcategory fun M : A ⥤ ModuleCat.{v} k ↦
    M.Additive ∧ M.Linear k ∧ ∀ a : A, FiniteDimensional k (M.obj a)

instance (A : Type v) [SmallCategory A] [Preadditive A] [Linear k A] :
    Category.{v} (LfdModules k A) :=
  inferInstanceAs (Category (ObjectProperty.FullSubcategory _))

/-- README §0.1: a Schurian category, equivalent to `A-mod^lfd` for a locally
finite-dimensional small `k`-linear category `A`. -/
def IsSchurian (C : Type u) [Category.{v} C] : Prop :=
  ∃ (A : Type v) (_ : SmallCategory A) (_ : Preadditive A) (_ : Linear k A),
    (∀ a b : A, FiniteDimensional k (a ⟶ b)) ∧ Nonempty (C ≌ LfdModules k A)

variable (C : Type u) [Category.{v} C] [Abelian C] [Linear k C]

/-- README §0.2 (BSW-HKM §2.2): a sweet endofunctor, a `k`-linear endofunctor together with a
functor that is both its left and its right adjoint. -/
structure SweetFunctor where
  /-- The endofunctor. -/
  functor : C ⥤ C
  /-- Its two-sided adjoint. -/
  adjoint : C ⥤ C
  [linear : functor.Linear k]
  /-- The adjoint is a left adjoint of the functor. -/
  adjLeft : adjoint ⊣ functor
  /-- The adjoint is a right adjoint of the functor. -/
  adjRight : functor ⊣ adjoint

variable {k C}

/-- README §0.2: a sweet functor is exact. -/
theorem SweetFunctor.preservesFiniteLimits_and_colimits (S : SweetFunctor k C) :
    PreservesFiniteLimits S.functor ∧ PreservesFiniteColimits S.functor := by
  sorry

/-- README §0.2, locally finite abelian case: a natural transformation of sweet endofunctors that
is invertible on every simple object is invertible, by the five lemma on composition series.
Brundan–Davidson Lemma 2.12 and BSW-HKM Lemma 2.1 prove the Schurian case. -/
theorem SweetFunctor.isIso_of_isIso_app_simple [IsLocallyFiniteAbelian k C]
    {S T : SweetFunctor k C} (η : S.functor ⟶ T.functor)
    (h : ∀ L : C, Simple L → IsIso (η.app L)) : IsIso η := by
  sorry

end Categories

section DeformedNilHecke

variable {R : Type*} [CommRing R]

/-- The two-sided ideal of the nilHecke algebra on `q > 0` strands generated by `f(x₁)`
(README §0.4). -/
def deformedIdeal (q : ℕ) (hq : 0 < q) (f : R[X]) : TwoSidedIdeal (NilHeckeAlgebra R q) :=
  TwoSidedIdeal.span {aeval (NilHeckeAlgebra.x ⟨0, hq⟩ : NilHeckeAlgebra R q) f}

/-- The deformed nilHecke quotient `NH_q^f = NH_q/⟨f(x₁)⟩` (README §0.4). -/
def DeformedNilHecke (q : ℕ) (hq : 0 < q) (f : R[X]) : Type _ :=
  (deformedIdeal q hq f).ringCon.Quotient

instance (q : ℕ) (hq : 0 < q) (f : R[X]) : Ring (DeformedNilHecke q hq f) :=
  inferInstanceAs (Ring (deformedIdeal q hq f).ringCon.Quotient)

instance (q : ℕ) (hq : 0 < q) (f : R[X]) : Algebra R (DeformedNilHecke q hq f) :=
  inferInstanceAs (Algebra R (deformedIdeal q hq f).ringCon.Quotient)

/-- The quotient map `NH_q → NH_q^f`. -/
def DeformedNilHecke.mk (q : ℕ) (hq : 0 < q) (f : R[X]) :
    NilHeckeAlgebra R q →ₐ[R] DeformedNilHecke q hq f :=
  (deformedIdeal q hq f).ringCon.mkₐ R

/-- README §0.4 (Rouquier, *Quiver Hecke algebras and 2-Lie algebras*, Lemma 4.27): for `f`
monic of degree `q`, the dots of `NH_q^f` satisfy `∏ₐ (u − xₐ) = f(u)`. -/
theorem prod_X_sub_C_dots (q : ℕ) (hq : 0 < q) (f : R[X]) (hf : f.Monic)
    (hdeg : f.natDegree = q) :
    ((List.finRange q).map fun a ↦
        (X - C (DeformedNilHecke.mk q hq f (NilHeckeAlgebra.x a)) :
          (DeformedNilHecke q hq f)[X])).prod =
      f.map (algebraMap R (DeformedNilHecke q hq f)) := by
  sorry

/-- README §0.4: for `f` monic of degree `q`, `NH_q^f ≅ Mat_(q!)(R)`. -/
theorem nonempty_algEquiv_matrix (q : ℕ) (hq : 0 < q) (f : R[X]) (hf : f.Monic)
    (hdeg : f.natDegree = q) :
    Nonempty (DeformedNilHecke q hq f ≃ₐ[R] Matrix (Fin q.factorial) (Fin q.factorial) R) := by
  sorry

end DeformedNilHecke

end TauCetiRoadmap.AbelianKacMoodyCategorifications
