import Mathlib

/-!
Suggested forms are not exhaustive; README.md is definitive.
The endpoint deliberately avoids `Rack.IsAbelian`, which means mediality.
The full Nichols/support hypotheses require the construction targets in the README.
-/

namespace TauCetiRoadmap.OddOrderNicholsSupport

variable {G : Type*} [Group G]

/-- The source's abelian conjugation support consists of pairwise commuting elements. -/
def CommutingSupport (X : Set G) : Prop :=
  ∀ r ∈ X, ∀ s ∈ X, r * s = s * r

/-- This is trivial conjugation, rather than Mathlib's medial rack condition. -/
theorem commutingSupport_iff_trivial_conjugation (X : Set G) :
    CommutingSupport X ↔ ∀ r ∈ X, ∀ s ∈ X, r * s * r⁻¹ = s := by
  sorry

/-- The zero YD object has empty support. -/
theorem commutingSupport_empty : CommutingSupport (∅ : Set G) := by
  sorry

/-- A homogeneous rank-one example has a one-point commuting support. -/
theorem commutingSupport_singleton (g : G) : CommutingSupport {g} := by
  sorry

end TauCetiRoadmap.OddOrderNicholsSupport
