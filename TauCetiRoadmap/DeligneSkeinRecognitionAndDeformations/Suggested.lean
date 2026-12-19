import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Linear.Basic

/-!
# Suggested reduced-generator signatures

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.
The marked trivalent, Frobenius, skein and deformation carriers and every
coherence equation are explicit construction targets in the README.
These are actual native linear/category maps of Sections 2.1 and 3.2;
no missing carrier is replaced by a bare Prop.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

open CategoryTheory MonoidalCategory

namespace DeligneSkeinRecognitionAndDeformations

variable {R : Type*} [CommRing R]
variable {C : Type*} [Category C] [MonoidalCategory C]
  [Preadditive C] [Linear R C]

/-- Section 2.1: unit/counit with an invertible sphere parameter. -/
structure UnitSplitting (U : C) where
  a : Rˣ
  unit : 𝟙_ C ⟶ U
  counit : U ⟶ 𝟙_ C
  unit_counit : unit ≫ counit = (a : R) • 𝟙 (𝟙_ C)

def complementProjector {U : C} (d : UnitSplitting (R := R) U) : U ⟶ U :=
  𝟙 U - (↑(d.a⁻¹) : R) • (d.counit ≫ d.unit)

theorem complementProjector_idempotent {U : C}
    (d : UnitSplitting (R := R) U) :
    complementProjector d ≫ complementProjector d = complementProjector d := by
  sorry

theorem unit_comp_complementProjector {U : C}
    (d : UnitSplitting (R := R) U) :
    d.unit ≫ complementProjector d = 0 := by
  sorry

theorem complementProjector_comp_counit {U : C}
    (d : UnitSplitting (R := R) U) :
    complementProjector d ≫ d.counit = 0 := by
  sorry

/-- Section 3.2: signed normalization of the recognition coefficient. -/
def recognitionScale (y : Rˣ) : R := -(↑(y⁻¹) : R)

theorem recognitionScale_mul (y : Rˣ) :
    recognitionScale y * (y : R) = -1 := by
  sorry

end DeligneSkeinRecognitionAndDeformations
