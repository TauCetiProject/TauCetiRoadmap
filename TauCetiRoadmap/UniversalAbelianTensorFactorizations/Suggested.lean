module

public import Mathlib

/-!
# UniversalAbelianTensorFactorizations: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones;
discharging them finishes neither a layer nor the roadmap.

`exists_free_abelian_hull` states the object-and-functor part of Freyd's universal property of the
free abelian hull (§0.2)
existentially on native carriers: a small additive category `D` has a fully faithful additive
embedding `j` into a small abelian category through which every additive functor to any abelian
category factors by an exact functor, unique up to isomorphism. The hull is small in the universe
of `D` because §0.1 presents its objects by arrows of `D`, not by presheaves.
The transformation half of [Terenzi] Theorem 1.2(2)(ii), asserting full faithfulness of restriction
on natural transformations between exact extensions, remains part of the definitive README target
and is not stated by this existence theorem.

`exists_universal_abelian_factorization` states the universal faithful exact factorization of §1.1
in the same existential form, including its comparison functor and uniqueness up to isomorphism.
The README's marked groupoid statement additionally controls compatibility among the chosen
comparison isomorphisms.

The monoidal and braided lift of §2.2 with biexact tensor is not stated here: spelling out the
existential carrier together with its monoidal structure, coherence and exactness would be
substantially longer than the acceptance statements below.
-/

@[expose] public section

open CategoryTheory CategoryTheory.Limits

universe u v' u' v'' u''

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

/-- §1.1, the universal faithful exact factorization of an additive functor. The realization `I`
is faithful and exact, and every other faithful exact realization factors through it by an exact
comparison functor, unique up to isomorphism. -/
theorem exists_universal_abelian_factorization (D : Type u) [SmallCategory D] [Preadditive D]
    [HasFiniteBiproducts D] (C : Type u') [Category.{v'} C] [Abelian C] (F : D ⥤ C) [F.Additive] :
    ∃ (A : Type u) (_ : SmallCategory A) (_ : Abelian A) (π : D ⥤ A) (_ : π.Additive)
      (I : A ⥤ C) (_ : I.Faithful) (_ : PreservesFiniteLimits I) (_ : PreservesFiniteColimits I)
      (_ : π ⋙ I ≅ F),
      ∀ (B : Type u'') [Category.{v''} B] [Abelian B] (φ : D ⥤ B) [φ.Additive] (Φ : B ⥤ C)
        [Φ.Faithful] [PreservesFiniteLimits Φ] [PreservesFiniteColimits Φ] (_ : φ ⋙ Φ ≅ F),
        ∃ (H : A ⥤ B) (_ : PreservesFiniteLimits H) (_ : PreservesFiniteColimits H)
          (_ : π ⋙ H ≅ φ) (_ : H ⋙ Φ ≅ I),
          ∀ (H' : A ⥤ B) [PreservesFiniteLimits H'] [PreservesFiniteColimits H']
            (_ : π ⋙ H' ≅ φ), Nonempty (H ≅ H') := by
  sorry

end TauCetiRoadmap.UniversalAbelianTensorFactorizations
