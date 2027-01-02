import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Linear.Basic

/-!
# Suggested reduced-generator signatures

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.
The marked trivalent, Frobenius, skein and deformation carriers and every
coherence equation are explicit construction targets in the README.
The signatures below are projector sanity checks of Section 2.1 and signed
normalization of Section 3.1; their four `sorry` proofs do not prove a headline.
Section 2.3’s singleton-free basis and equivalence need the trivalent,
cobordism and skein carriers of Sections 0.1, 1.1 and 2.2. Section 3.1’s
recognition functor needs marked trivalent/ribbon functors from Section 0.1.
Sections 3.2 and 4.2 need finite-free marked deformation groupoids. Section 4.1
needs completed comparison carriers from its envelope suppliers and lifting
construction. Each is a README construction target; no missing carrier is
replaced by a bare Prop.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

open CategoryTheory MonoidalCategory

namespace TauCetiRoadmap.DeligneSkeinRecognitionAndDeformations

variable {R : Type*} [CommRing R]
variable {C : Type*} [Category C] [MonoidalCategory C]
  [Preadditive C] [Linear R C]

/-- Section 2.1: unit/counit with an invertible sphere parameter. -/
structure UnitSplitting (U : C) where
  a : Rˣ
  unit : 𝟙_ C ⟶ U
  counit : U ⟶ 𝟙_ C
  unit_counit : unit ≫ counit = (a : R) • 𝟙 (𝟙_ C)

/-- Section 2.1: the endomorphism complementary to the unit summand. -/
def complementProjector {U : C} (d : UnitSplitting (R := R) U) : U ⟶ U :=
  𝟙 U - (↑(d.a⁻¹) : R) • (d.counit ≫ d.unit)

/-- Section 2.1 sanity signature: the complementary endomorphism is idempotent. -/
theorem complementProjector_idempotent {U : C}
    (d : UnitSplitting (R := R) U) :
    complementProjector d ≫ complementProjector d = complementProjector d := by
  sorry

/-- Section 2.1 sanity signature: the projector annihilates the unit map. -/
theorem unit_comp_complementProjector {U : C}
    (d : UnitSplitting (R := R) U) :
    d.unit ≫ complementProjector d = 0 := by
  sorry

/-- Section 2.1 sanity signature: the counit annihilates the projector. -/
theorem complementProjector_comp_counit {U : C}
    (d : UnitSplitting (R := R) U) :
    complementProjector d ≫ d.counit = 0 := by
  sorry

/-- Section 3.1: signed normalization of the recognition coefficient. -/
def recognitionScale (y : Rˣ) : R := -(↑(y⁻¹) : R)

/-- Section 3.1 sanity signature: signed normalization multiplies to −1. -/
theorem recognitionScale_mul (y : Rˣ) :
    recognitionScale y * (y : R) = -1 := by
  sorry

end TauCetiRoadmap.DeligneSkeinRecognitionAndDeformations
