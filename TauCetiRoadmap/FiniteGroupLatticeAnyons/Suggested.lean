import Mathlib.Algebra.Group.Basic

/-!
# Suggested magnetic-label braid signatures

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.
Section 4.2 fixes the positive magnetic exchange. The lattice, Hilbert spaces,
ribbons, operator actions and protected-sector isometries are explicit
construction targets in the README, not bare Prop inputs here.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

namespace FiniteGroupLatticeAnyons

variable {G : Type*} [Group G]

/-- Section 4.2: the positive magnetic exchange of source (58). -/
def magneticBraid (p : G × G) : G × G := (p.1 * p.2 * p.1⁻¹, p.1)

def braidLeft (p : G × G × G) : G × G × G :=
  (p.1 * p.2.1 * p.1⁻¹, p.1, p.2.2)

def braidRight (p : G × G × G) : G × G × G :=
  (p.1, p.2.1 * p.2.2 * p.2.1⁻¹, p.2.1)

theorem magneticBraid_preservesProduct (p : G × G) :
    (magneticBraid p).1 * (magneticBraid p).2 = p.1 * p.2 := by
  sorry

theorem magneticBraid_yangBaxter (p : G × G × G) :
    braidLeft (braidRight (braidLeft p)) =
      braidRight (braidLeft (braidRight p)) := by
  sorry

end FiniteGroupLatticeAnyons
