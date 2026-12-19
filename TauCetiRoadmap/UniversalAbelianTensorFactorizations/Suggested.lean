import Mathlib.CategoryTheory.Preadditive.FreydCategory.RightFreyd

/-!
These are suggested interface forms, not an exhaustive checklist.
The README is the definitive specification. This example exposes the
existing right-presentation supplier; it is not a free-hull construction.

Prepared aided by Muse Spark and Codex.
-/

open CategoryTheory CategoryTheory.Limits

namespace TauCeti.UniversalAbelianFactorizationPrototype

variable (V : Type*) [Category V] [Preadditive V] [HasBinaryBiproducts V]

/-- The native right presentation category already has cokernels.
This statement does not assert that it is abelian.
-/
example : HasCokernels (CategoryTheory.Preadditive.RightFreyd V) := inferInstance

end TauCeti.UniversalAbelianFactorizationPrototype
