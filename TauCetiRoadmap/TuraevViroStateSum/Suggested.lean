import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Suggested forms for TuraevViroStateSum

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.

The cylinder-image construction of section 2.2 has a native linear-algebra
interface. Its maps and composition law are actual data and an explicit law.
The geometric skeletons, relative contraction maps and bordism category of
sections 0.2 and 2.1 must be constructed before the full TQFT signatures can
be stated on those carriers. No abstract surface or unspecified Prop field
stands in for that construction here.

The admissions below are prototype constructions and proofs, not completed
geometric implementation or mathematical verification.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

universe u v w

namespace TuraevViroStateSum

/-- Linear-algebra data supplied by relative cylinder evaluation. -/
structure CylinderSystem (k : Type u) [Field k] (ι : Type v) (V : ι → Type w)
    [∀ i, AddCommGroup (V i)] [∀ i, Module k (V i)] where
  map : ∀ i j, V i →ₗ[k] V j
  comp : ∀ i j l, (map j l).comp (map i j) = map i l

namespace CylinderSystem

variable {k : Type u} [Field k] {ι : Type v} {V : ι → Type w}
  [∀ i, AddCommGroup (V i)] [∀ i, Module k (V i)]
  (s : CylinderSystem k ι V)

/-- Section 2.2: the state space at a chosen boundary skeleton. -/
def stateSpace (i : ι) : Submodule k (V i) := LinearMap.range (s.map i i)

/-- Section 2.2: the full composition law implies cylinder idempotence. -/
theorem cylinder_idempotent (i : ι) :
    ∀ x : V i, s.map i i (s.map i i x) = s.map i i x := by
  sorry

/-- Section 2.2: the cylinder is the identity on its image. -/
theorem cylinder_eq_self (i : ι) (x : s.stateSpace i) :
    s.map i i (x : V i) = (x : V i) := by
  sorry

/-- Section 2.2: different skeleton choices have linearly equivalent images. -/
def imageEquiv (i j : ι) : s.stateSpace i ≃ₗ[k] s.stateSpace j := by
  sorry

/-- The comparison is the given cylinder map, rather than an arbitrary equivalence. -/
theorem imageEquiv_apply (i j : ι) (x : s.stateSpace i) :
    (s.imageEquiv i j x : V j) = s.map i j (x : V i) := by
  sorry

/-- Section 2.2: three-choice coherence on the projector images. -/
theorem imageEquiv_trans (i j l : ι) :
    (s.imageEquiv i j).trans (s.imageEquiv j l) = s.imageEquiv i l := by
  sorry

end CylinderSystem

end TuraevViroStateSum
