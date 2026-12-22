import Mathlib

/-!
Suggested forms are not exhaustive; README.md is definitive.
The endpoint deliberately avoids `Rack.IsAbelian`, which means mediality.
The support theorem (§4.1), diagonalization (§4.2), odd solvable conjugacy obstruction
(§3.2) and pointed-Hopf consequence (§4.4) cannot be stated at these pins: native
group-algebra Yetter–Drinfeld modules, Nichols algebras and the coradical filtration
are missing carriers owned by the cited roadmaps. The lemmas below are sanity checks;
the closure comparison reuses Mathlib subgroup centralizers.
-/

namespace TauCetiRoadmap.OddOrderNicholsSupport

variable {G : Type*} [Group G]

/-- The source's abelian conjugation support consists of pairwise commuting elements. -/
def CommutingSupport (X : Set G) : Prop :=
  ∀ r ∈ X, ∀ s ∈ X, r * s = s * r

/-- Sanity check: this is trivial conjugation, rather than Mathlib's medial rack condition. -/
theorem commutingSupport_iff_trivial_conjugation (X : Set G) :
    CommutingSupport X ↔ ∀ r ∈ X, ∀ s ∈ X, r * s * r⁻¹ = s := by
  simp [CommutingSupport, mul_inv_eq_iff_eq_mul]

/-- Sanity check: the zero YD object has empty support. -/
theorem commutingSupport_empty : CommutingSupport (∅ : Set G) := by
  simp [CommutingSupport]

/-- Sanity check: a homogeneous rank-one example has a one-point commuting support. -/
theorem commutingSupport_singleton (g : G) : CommutingSupport {g} := by
  simp [CommutingSupport]

/-- Native comparison with the pairwise commuting predicate used by subgroup closure. -/
theorem commutingSupport_isMulCommutative_closure {X : Set G} (h : CommutingSupport X) :
    IsMulCommutative (Subgroup.closure X) :=
  Subgroup.isMulCommutative_closure fun r hr s hs _ => h r hr s hs

end TauCetiRoadmap.OddOrderNicholsSupport
