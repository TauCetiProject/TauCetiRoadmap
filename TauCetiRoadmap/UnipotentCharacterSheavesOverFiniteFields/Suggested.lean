import Mathlib.Data.Complex.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Suggested forms for arithmetic character-sheaf normalization

These signatures are aids, not the specification: README.md is definitive,
and this file is not an exhaustive checklist of its targets.

The geometric character-sheaf, arithmetic equivariant derived category,
torsor transport and Weil descent APIs are explicit construction targets in
the README and its suppliers. Their existence is not encoded by unstructured
Prop fields or an admitted definition of a predicate. This prototype states
only the concrete finite-sum normalization and phase comparison that already
use native complex arithmetic. The proofs are admitted; local Lean has not
been run.

Author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
-/

open scoped BigOperators

namespace UnipotentCharacterSheavesOverFiniteFields

variable {H : Type*} [Fintype H]

/-- Section 0.2: the Hermitian mass product on a finite group's class functions. -/
noncomputable def rationalGroupMassPairing (f g : H → ℂ) : ℂ :=
  (Fintype.card H : ℂ)⁻¹ * ∑ x, f x * star (g x)

/-- Section 4.1: connected unipotent groups have cardinality q^d. -/
theorem connected_scaled_mass (q d : ℕ) (f g : H → ℂ)
    (hq : 0 < q) (hcard : Fintype.card H = q ^ d) :
    (q : ℂ) ^ d * rationalGroupMassPairing f g =
      ∑ x, f x * star (g x) := by
  sorry

/-- Section 3.4: row phases do not change orthonormality. -/
theorem phase_pairing (a b : ℂ) (f g : H → ℂ) :
    rationalGroupMassPairing (fun x ↦ a * f x) (fun x ↦ b * g x) =
      a * star b * rationalGroupMassPairing f g := by
  sorry

/-- Sections 0.1 and 3.4: a shift changes an alternating trace by its sign. -/
theorem shift_one_pairing (f g : H → ℂ) :
    rationalGroupMassPairing (fun x ↦ -f x) (fun x ↦ -g x) =
      rationalGroupMassPairing f g := by
  sorry

end UnipotentCharacterSheavesOverFiniteFields
