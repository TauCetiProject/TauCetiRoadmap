module

public import Mathlib

/-!
# UniversalAbelianTensorFactorizations: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones;
discharging them finishes neither a layer nor the roadmap.

`exists_free_abelian_hull` states Freyd's universal property of the free abelian hull (§0.2)
existentially on native carriers: a small additive category `D` has a fully faithful additive
embedding `j` into a small abelian category through which every additive functor to any abelian
category factors by an exact functor, unique up to isomorphism. The hull is small in the universe
of `D` because §0.1 presents its objects by arrows of `D`, not by presheaves.

Two headlines are not stated here:

* the universal faithful exact factorization `D → A(F) → C` of §1.1, whose initiality is
  among factorizations with *marked* comparisons, so a faithful statement needs the marked functor
  groupoids of §1.1 rather than a bare existence of comparison functors;
* the monoidal and braided lift of §2.2 with biexact tensor, which needs a monoidal structure on
  `A(F)`, a category that this file only provides existentially.
-/

@[expose] public section

open CategoryTheory CategoryTheory.Limits

universe u v' u'

namespace TauCetiRoadmap.UniversalAbelianTensorFactorizations

/-- §0.2, Freyd's universal property of the free abelian hull. A small additive category `D`
has a fully faithful additive embedding `j : D ⥤ A` into a small abelian category such that every
additive functor `F` from `D` to an abelian category `C`, in any universe, extends along `j` to an
exact functor `G : A ⥤ C`, and any two such extensions are isomorphic. -/
theorem exists_free_abelian_hull (D : Type u) [SmallCategory D] [Preadditive D]
    [HasFiniteBiproducts D] :
    ∃ (A : Type u) (_ : SmallCategory A) (_ : Abelian A) (j : D ⥤ A)
      (_ : j.Additive) (_ : j.Full) (_ : j.Faithful),
      ∀ (C : Type u') [Category.{v'} C] [Abelian C] (F : D ⥤ C) [F.Additive],
        ∃ (G : A ⥤ C) (_ : PreservesFiniteLimits G) (_ : PreservesFiniteColimits G)
          (_ : j ⋙ G ≅ F),
          ∀ (G' : A ⥤ C) [PreservesFiniteLimits G'] [PreservesFiniteColimits G']
            (_ : j ⋙ G' ≅ F), Nonempty (G ≅ G') := by
  sorry

end TauCetiRoadmap.UniversalAbelianTensorFactorizations
