import Mathlib

/-!
# Finite type-A VOA realization: suggested arithmetic interfaces

These are suggested forms, not an exhaustive checklist. `README.md` is the specification.
The actual VOA, BRST, all-mode module, local-algebra and equivalence constructions are
required by the README; these native residue signatures do not replace them.
Both admitted statements are arithmetic targets, not proofs of VOA realization.
-/

namespace TauCetiRoadmap.FiniteTypeAVOARealization

/-- README §6.1: the signed sequence includes both actual endpoint ranks.
The prime-progression construction separately supplies positivity and representatives. -/
theorem signed_endpoint_residues (p t u N : ℕ)
    (ht : (t : ZMod p) * (u : ZMod p) = -(N : ZMod p)) :
    (-1 : ZMod p) ^ (t + t + 1) * ((t : ZMod p) * (u : ZMod p)) =
        (N : ZMod p) ∧
    (-1 : ZMod p) ^ (t + (t + 1) + 1) *
        (((t + 1 : ℕ) : ZMod p) * (u : ZMod p)) =
        (u : ZMod p) - (N : ZMod p) := by
  sorry

/-- README §6.1: adjacent signed pair sums satisfy the two-W congruence.
This identity is in the actual residue ring, including composite moduli. -/
theorem signed_adjacent_pair_sums (p t i u : ℕ) :
    ((-1 : ZMod p) ^ (t + i + 1) * ((i : ZMod p) * (u : ZMod p)) +
      (-1 : ZMod p) ^ (t + (i + 1) + 1) *
        (((i + 1 : ℕ) : ZMod p) * (u : ZMod p))) +
    ((-1 : ZMod p) ^ (t + (i + 1) + 1) *
        (((i + 1 : ℕ) : ZMod p) * (u : ZMod p)) +
      (-1 : ZMod p) ^ (t + (i + 2) + 1) *
        (((i + 2 : ℕ) : ZMod p) * (u : ZMod p))) = 0 := by
  sorry

end TauCetiRoadmap.FiniteTypeAVOARealization
