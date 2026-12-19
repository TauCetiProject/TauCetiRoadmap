import Mathlib
import TauCeti.Algebra.MonoidAlgebra.Twisted.Basic
import TauCeti.RepresentationTheory.ProjectiveRepresentation.SchurMultiplier

/-!
# Fiber functors on equivariantizations: target signatures

These are suggested forms, not an exhaustive checklist. README.md is definitive.

The signatures below are the scalar targets of §0.3, stated on the pinned Tau Ceti carriers:
the normalized factor set `TauCeti.IsFactorSet`, the twisted group algebra
`TauCeti.twistedMonoidAlgebra` and the Schur multiplier `TauCeti.schurMultiplier`. Invariance of
`k_α[H]` under a coboundary change (the change of choices in §2.1) is the pinned
`TauCeti.TwistedMonoidAlgebra.equivOfCoboundary`, and invariance under conjugation of `H` is the
pinned `TauCeti.TwistedMonoidAlgebra.domCongr`; neither is restated here.

The headline theorems are not stated here: the fiber-functor classification of §3.1, the finite
Hopf realization of §3.3, the fiber functors on a gauging of §4.3 and the prime cyclic case of
§4.4. Pinned Mathlib and Tau Ceti have no finite tensor category with exact module categories, no
equivariantization `C^G` of a tensor category by a group action, and no equivariant module
category; their carriers are the supplier sections cited in the README.
-/

namespace TauCetiRoadmap.EquivariantizationFiberFunctors

open TauCeti

variable {G k : Type*} [Group G] [Field k] (α : G → G → kˣ) [IsFactorSet α]

/-- §0.3: the twisted group algebra of a finite group over a field of characteristic zero is
semisimple, by the projective version of averaging. -/
theorem isSemisimpleRing_twistedMonoidAlgebra [Finite G] [CharZero k] :
    IsSemisimpleRing (twistedMonoidAlgebra k G α) := by
  sorry

/-- §0.3: over an algebraically closed field, `α` is nondegenerate, that is
`k_α[G]` is simple, exactly when `k_α[G]` is a full matrix algebra over `k`. -/
theorem isSimpleRing_twistedMonoidAlgebra_iff [Finite G] [IsAlgClosed k] :
    IsSimpleRing (twistedMonoidAlgebra k G α) ↔
      ∃ n : ℕ, Nonempty (twistedMonoidAlgebra k G α ≃ₐ[k] Matrix (Fin n) (Fin n) k) := by
  sorry

/-- §0.3: inverting the factor set gives the opposite algebra. This is the comparison behind the
right-module convention of the Conventions section: `e g ↦ (e g)⁻¹` is multiplicative from
`k_(α⁻¹)[G]` to `k_α[G]ᵐᵒᵖ`. -/
theorem nonempty_algEquiv_inv_mulOpposite :
    Nonempty (twistedMonoidAlgebra k G α⁻¹ ≃ₐ[k] (twistedMonoidAlgebra k G α)ᵐᵒᵖ) := by
  sorry

/-- §0.3: a nondegenerate factor set forces `|G| = d²`, where `d` is the dimension of the unique
simple module. -/
theorem natCard_isSquare_of_isSimpleRing [Finite G] [IsAlgClosed k]
    (h : IsSimpleRing (twistedMonoidAlgebra k G α)) : IsSquare (Nat.card G) := by
  sorry

/-- §0.3: the trivial factor set is nondegenerate only for the trivial group; for a nontrivial
group the augmentation ideal is a proper nonzero two-sided ideal. -/
theorem isSimpleRing_twistedMonoidAlgebra_one_iff :
    IsSimpleRing (twistedMonoidAlgebra k G (1 : G → G → kˣ)) ↔ Subsingleton G := by
  sorry

/-- §0.3: a finite cyclic group has trivial Schur multiplier over an algebraically closed field. -/
theorem subsingleton_schurMultiplier_of_isCyclic (k H : Type) [Field k] [IsAlgClosed k]
    [Group H] [Finite H] [IsCyclic H] : Subsingleton (schurMultiplier k H) := by
  sorry

end TauCetiRoadmap.EquivariantizationFiberFunctors
