import Mathlib

/-!
These are suggested forms, not an exhaustive checklist. README.md is definitive.
The Deligne category, Δ and its t-structure are construction targets there;
this file uses the native heart API once a t-structure has been supplied.
-/

namespace TauCetiRoadmap.DeligneAbelianEnvelopesAndTensorIdeals

open CategoryTheory CategoryTheory.Limits CategoryTheory.Triangulated

universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasZeroObject C]
  [HasShift C ℤ] [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]

/-- The native carrier used for the abelian envelope in README §3.3. -/
abbrev HeartCarrier (t : TStructure C) := t.heart.FullSubcategory

/-- The precise intersection condition, not a private proposition placeholder. -/
theorem mem_heart_iff (t : TStructure C) (X : C) :
    t.heart X ↔ t.IsLE X 0 ∧ t.IsGE X 0 := by
  sorry

/-- Shift convention for the Δ-split definition in README §3.1. -/
theorem shift_le (t : TStructure C) (X : C) (a n : ℤ) (h : t.le n X) :
    t.le (n - a) (X⟦a⟧) := by
  sorry

/-- The coaisle uses the same degree convention. -/
theorem shift_ge (t : TStructure C) (X : C) (a n : ℤ) (h : t.ge n X) :
    t.ge (n - a) (X⟦a⟧) := by
  sorry

end TauCetiRoadmap.DeligneAbelianEnvelopesAndTensorIdeals
