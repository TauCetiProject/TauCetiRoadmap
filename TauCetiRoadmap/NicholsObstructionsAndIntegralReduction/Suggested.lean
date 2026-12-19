import Mathlib

/-!
Suggested forms are not exhaustive; README.md is definitive.
This native character lemma tests the odd-group positive-characteristic exclusion.
Nichols, filtrations and projective orders are construction targets, not empty interfaces.
-/

namespace TauCetiRoadmap.NicholsObstructionsAndIntegralReduction

variable {G k : Type*} [Group G] [Finite G] [Field k]

/-- In characteristic different from two, an odd-order group character cannot take value -1. -/
theorem character_ne_neg_one_of_odd_card (χ : G →* kˣ)
    (hodd : Odd (Nat.card G)) (hchar : (2 : k) ≠ 0) (g : G) :
    χ g ≠ (-1 : kˣ) := by
  sorry

end TauCetiRoadmap.NicholsObstructionsAndIntegralReduction
