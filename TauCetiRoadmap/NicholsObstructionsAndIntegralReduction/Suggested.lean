import Mathlib

/-!
Suggested forms are not exhaustive; README.md is definitive.
The character lemma is a native sanity check used in OddOrderNicholsSupport §2.2.
The two-summand bound (§2.2), star obstruction (§2.4), rigidity (§2.5), normal-p filtration
(§1.3) and specialization (§3.2) are not statable against these pins: the group-algebra
Yetter–Drinfeld and Nichols carriers are absent. Reuse their roadmap owners; no empty
carrier or Prop-valued stand-in is introduced.
-/

namespace TauCetiRoadmap.NicholsObstructionsAndIntegralReduction

variable {G k : Type*} [Group G] [Field k]

/-- Sanity check for OddOrderNicholsSupport §2.2: in characteristic different from two, an odd-order group character cannot take value -1. -/
theorem character_ne_neg_one_of_odd_card (χ : G →* kˣ)
    (hodd : Odd (Nat.card G)) (hchar : (2 : k) ≠ 0) (g : G) :
    χ g ≠ (-1 : kˣ) := by
  intro hg
  have h := congrArg χ (pow_card_eq_one' (x := g))
  rw [map_pow, map_one, hg] at h
  have hv := congrArg (fun u : kˣ => (u : k)) h
  have hm : (-1 : k) = 1 := by simpa [hodd.neg_one_pow] using hv
  have htwo : (2 : k) = 0 := by linear_combination -hm
  exact hchar htwo

end TauCetiRoadmap.NicholsObstructionsAndIntegralReduction
