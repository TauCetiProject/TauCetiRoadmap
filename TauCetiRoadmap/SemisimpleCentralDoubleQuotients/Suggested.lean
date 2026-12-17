import Mathlib

/-! Suggested scalar phase identities. README.md specifies all Hopf/category targets. -/

namespace TauCetiRoadmap.SemisimpleCentralDoubleQuotients

/-- Source R phase on arbitrary invertible characters α_(l,m), α_(L,M). -/
def characterPhase {q : ℕ} (l m L M : ZMod q) : ZMod q :=
  -l * L + m * L - M * l

/-- The antisymmetric character terms cancel in double braiding. -/
theorem characterPhase_double {q : ℕ} (l m L M : ZMod q) :
    characterPhase l m L M + characterPhase L M l m = -2 * l * L := by
  sorry

/-- Centralization of the whole group-double image forces the graph m=-l. -/
theorem centralizer_phase_iff {q : ℕ} (l m : ZMod q) :
    (∀ j : ZMod q, -j * (l + m) = 0) ↔ m = -l := by
  sorry

end TauCetiRoadmap.SemisimpleCentralDoubleQuotients
