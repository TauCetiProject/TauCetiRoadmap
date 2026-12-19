import Mathlib
import TauCeti.CategoryTheory.Simple.Classes
import TauCeti.CategoryTheory.Semisimple.Basic

/-!
# Full centres and categorical modular invariants: target signatures

This file gives suggested acceptance interfaces for README §§0.1, 0.2 and
1.1.  The README is definitive; these declarations are illustrative and
non-exhaustive, and every `sorry` is a roadmap target.

`FullCentre` retains a commutative algebra object in the native Drinfeld
centre, its central map, and the terminal universal property.  In particular,
the Morita target concludes with an isomorphism of commutative algebra objects,
not merely an isomorphism of their underlying centre objects.

The remaining headlines cannot yet be stated without the carriers built by
the roadmap and its suppliers.  README §1.2 needs the finite braided Deligne
product and the monoidal equivalence `E : C ⊠ C^rev ≃ Center C`; §2.1 needs
the categorical regular-trace pairing and its nondegeneracy predicate; and
§2.2 needs the doubled full-centre decomposition before its coefficient
matrix and the two S/T commutation identities can be linked to an algebra.
They are omitted rather than represented by private stand-ins or empty
proposition-valued fields.
-/

open CategoryTheory CategoryTheory.Limits MonoidalCategory TauCeti

universe w v u

namespace TauCetiRoadmap.FullCentresAndModularInvariants

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The displayed map from a centre object commutes with multiplication on
both sides, using the actual half-braiding. -/
def IsCentralMap (A : Mon C) (Z : Center C) (zeta : Z.1 ⟶ A.X) : Prop :=
  (zeta ▷ A.X) ≫ MonObj.mul =
    (Z.2.β A.X).hom ≫ (A.X ◁ zeta) ≫ MonObj.mul

/-- Terminality among central maps into `A`, kept separate from existence and
from the algebra structure subsequently induced by terminality. -/
structure IsFullCentre (A : Mon C) (Z : Center C) (zeta : Z.1 ⟶ A.X) : Prop where
  central : IsCentralMap A Z zeta
  lift : ∀ (W : Center C) (eta : W.1 ⟶ A.X), IsCentralMap A W eta →
    ∃! f : W ⟶ Z, f.f ≫ zeta = eta

/-- A chosen full centre, including its commutative algebra structure in the
native Drinfeld centre. -/
structure FullCentre (A : Mon C) where
  Z : CommMon (Center C)
  zeta : (Center.forget C).mapMon.obj Z.toMon ⟶ A
  isFull : IsFullCentre A Z.X zeta.hom

section FusionExistence

/-- README §0.2: every algebra object in the fusion setting has a full
centre with its induced commutative algebra structure. -/
theorem fullCentre_exists {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (k : Type w) [Field k] [IsAlgClosed k] [CharZero k]
    [Abelian C] [MonoidalPreadditive C] [RigidCategory C]
    [Linear k C] [MonoidalLinear k C] [IsFiniteSemisimpleCategory C]
    [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
    [Simple (𝟙_ C)] [EssentiallySmall.{w} C] [Fintype (SimpleClasses C)]
    (A : Mon C) : Nonempty (FullCentre A) := by
  sorry

end FusionExistence

section MoritaInvariance

variable [HasCoequalizers C]
  [∀ X : C, PreservesColimitsOfSize.{0, 0} (tensorLeft X)]
  [∀ X : C, PreservesColimitsOfSize.{0, 0} (tensorRight X)]

/-- README §1.1: two-sided inverse bimodule witnesses identify the chosen
full centres as commutative algebra objects in the Drinfeld centre. -/
theorem nonempty_fullCentre_iso_of_morita (A B : Mon C) (X : Bimod A B) (Y : Bimod B A)
    (hA : Nonempty (X.tensorBimod Y ≅ Bimod.regular A))
    (hB : Nonempty (Y.tensorBimod X ≅ Bimod.regular B))
    (ZA : FullCentre A) (ZB : FullCentre B) : Nonempty (ZA.Z ≅ ZB.Z) := by
  sorry

end MoritaInvariance

end TauCetiRoadmap.FullCentresAndModularInvariants
