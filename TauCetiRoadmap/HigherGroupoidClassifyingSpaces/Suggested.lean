module

import Mathlib

/-!
These signatures are suggested forms, not an exhaustive checklist. The README is
 the definitive specification. Proofs may be admitted here. The native monoidal
 category control below is the 2-type specialization of §§0.3 and 2.1, not a
 substitute for monoidal bigroupoid coherence or the classifying 3-type.
-/

open CategoryTheory MonoidalCategory

namespace TauCetiRoadmap.HigherGroupoidClassifyingSpaces

variable (G C : Type*) [Group G] [Category C] [MonoidalCategory C]

/-- Actual coherent group-labelled objects in a native monoidal category.
    The transport maps retain group associativity and unit equalities. -/
structure MonoidalGroupData where
  obj : G → C
  unit : obj 1 ≅ 𝟙_ C
  product : ∀ g h, obj g ⊗ obj h ≅ obj (g * h)
  associativity : ∀ g h l,
    ((product g h).hom ⊗ₘ 𝟙 (obj l)) ≫ (product (g * h) l).hom ≫
        eqToHom (congrArg obj (mul_assoc g h l)) =
      (α_ (obj g) (obj h) (obj l)).hom ≫
        (𝟙 (obj g) ⊗ₘ (product h l).hom) ≫ (product g (h * l)).hom
  unit_left : ∀ g,
    (unit.hom ⊗ₘ 𝟙 (obj g)) ≫ (λ_ (obj g)).hom =
      (product 1 g).hom ≫ eqToHom (congrArg obj (one_mul g))
  unit_right : ∀ g,
    (𝟙 (obj g) ⊗ₘ unit.hom) ≫ (ρ_ (obj g)).hom =
      (product g 1).hom ≫ eqToHom (congrArg obj (mul_one g))

/-- The degree-two triangle's actual map, rather than an existential predicate. -/
def triangleMap (d : MonoidalGroupData G C) (g h : G) :
    d.obj g ⊗ d.obj h ⟶ d.obj (g * h) :=
  (d.product g h).hom

end TauCetiRoadmap.HigherGroupoidClassifyingSpaces
