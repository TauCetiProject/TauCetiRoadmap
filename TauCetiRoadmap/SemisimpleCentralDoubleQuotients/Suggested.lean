import Mathlib

/-!
# Semisimple central double quotients: suggested statements

`not_tensor_groupAlgebra` is the tensor-factor obstruction of §3.2: a finite-dimensional Hopf
algebra whose grouplikes commute, and on which every central grouplike character takes the value
`1` at every central grouplike, is not Hopf-isomorphic to `K ⊗ k[F]` for a nontrivial finite group
`F`. A character `α : H →ₐ[k] k` is central in `H∨` exactly when its left and right winding maps
agree, which is the hypothesis on `α` below.

The headline theorems on `A(p,q)` itself are not statable at the pins: neither Mathlib nor Tau Ceti
has a Drinfeld double, an R-matrix or a ribbon element. This concerns the ribbon factorizability of
`A(p,q)` with dimension `p²q³` (§§1.1–1.4), the Hopf isomorphism `A/AB⁺ ≃ D_s(kG)` (§2.2), the
ribbon equivalence `E ⊠ Rep(D_s(kG)) ≃ Rep(A)` (§2.4) and the nonproduct theorem (§3.3); README.md
specifies them.

`characterPhase_double` and `centralizer_phase_iff` are sanity checks of the phase bookkeeping of
§2.3, not implementation targets.
-/

namespace TauCetiRoadmap.SemisimpleCentralDoubleQuotients

open scoped TensorProduct

/-- §3.2: the central-character tensor-factor obstruction. -/
theorem not_tensor_groupAlgebra {k H K F : Type*} [Field k] [IsAlgClosed k] [CharZero k]
    [Ring H] [HopfAlgebra k H] [FiniteDimensional k H] [Ring K] [HopfAlgebra k K]
    [Group F] [Finite F] [Nontrivial F]
    (hcomm : ∀ a b : GroupLike k H, a * b = b * a)
    (hpair : ∀ (g : GroupLike k H) (α : H →ₐ[k] k), (∀ h : H, (g : H) * h = h * g) →
      (∀ h : H, TensorProduct.rid k H (LinearMap.lTensor H α.toLinearMap (Coalgebra.comul h)) =
        TensorProduct.lid k H (LinearMap.rTensor H α.toLinearMap (Coalgebra.comul h))) →
      α g = 1) :
    IsEmpty (H ≃ₐc[k] K ⊗[k] MonoidAlgebra k F) := by
  sorry

/-- Sanity check of §2.3: the source R phase on arbitrary invertible characters
`α_(l,m)`, `α_(L,M)`. -/
def characterPhase {q : ℕ} (l m L M : ZMod q) : ZMod q :=
  -l * L + m * L - M * l

/-- Sanity check of §2.3: the antisymmetric character terms cancel in the double braiding. -/
theorem characterPhase_double {q : ℕ} (l m L M : ZMod q) :
    characterPhase l m L M + characterPhase L M l m = -2 * l * L := by
  sorry

/-- Sanity check of §2.3: centralization of the whole group-double image forces the graph
`m = -l`. -/
theorem centralizer_phase_iff {q : ℕ} (l m : ZMod q) :
    (∀ j : ZMod q, -j * (l + m) = 0) ↔ m = -l := by
  sorry

end TauCetiRoadmap.SemisimpleCentralDoubleQuotients
