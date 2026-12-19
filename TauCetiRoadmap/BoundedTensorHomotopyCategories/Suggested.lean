import TauCeti.Algebra.Homology.HomotopyCategory.Bounded.Functor
import Mathlib.Algebra.Homology.HomotopyCategory.HomologicalFunctor

/-!
These are suggested forms, not an exhaustive checklist. README.md is definitive.

The statements below are the splitting and Hom-detection theorems of README §1.2, stated on
Tau Ceti's strict bounded carrier `TauCeti.HomotopyCategory.Bounded C`, for an abelian
category in which every short exact sequence splits. Finite coproducts on the carrier are
supplied by the instance `HasFiniteBiproducts` of a pretriangulated category.

The bounded tensor, braided, symmetric and rigid structures of README §1.1 and the monoidal
structure on `DerivedCategory.Bounded C` of README §1.4 are data, not propositions, so they
are specified in the README rather than stated here.
-/

namespace TauCetiRoadmap.BoundedTensorHomotopyCategories

open CategoryTheory Limits

universe v u

/-- README §1.2: over a semisimple abelian category every bounded complex is split, that is,
isomorphic to a finite coproduct of objects placed in single degrees. -/
theorem split (C : Type u) [Category.{v} C] [Abelian C]
    (hC : ∀ S : ShortComplex C, S.ShortExact → Nonempty S.Splitting)
    (K : TauCeti.HomotopyCategory.Bounded C) :
    ∃ (s : Finset ℤ) (A : ℤ → C), ∀ (c : Cofan fun i : s =>
      (TauCeti.HomotopyCategory.Bounded.singleFunctor C i).obj (A i)),
      IsColimit c → Nonempty (K ≅ c.pt) := sorry

/-- README §1.2: over a semisimple abelian category a bounded complex is concentrated in
degrees `≤ 0` exactly when every morphism into `A[n]`, `n < 0`, vanishes; `A[n]` is
concentrated in degree `-n`. -/
theorem homVanishing_nonpositive (C : Type u) [Category.{v} C] [Abelian C]
    (hC : ∀ S : ShortComplex C, S.ShortExact → Nonempty S.Splitting)
    (K : TauCeti.HomotopyCategory.Bounded C) :
    (∀ (A : C) (n : ℤ), n < 0 → ∀ f : K ⟶
        (TauCeti.HomotopyCategory.Bounded.singleFunctor C (-n)).obj A, f = 0) ↔
      ∀ i : ℤ, 0 < i →
        IsZero ((HomotopyCategory.homologyFunctor C (.up ℤ) i).obj K.obj) := sorry

end TauCetiRoadmap.BoundedTensorHomotopyCategories
