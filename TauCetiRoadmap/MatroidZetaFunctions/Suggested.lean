import Mathlib

/-! # Initial matroids and zeta functions

`basisWeight` and `InitialBase` repeat the integer-weight finite-type input of
MatroidOptimization §1.1 because those supplier declarations are absent at the
pins. Existence of a maximum-weight base is consumed from that supplier, not
restated as a target here. Its §1.2 supplies symmetric exchange.

This roadmap owns exchange for the maximizing family, the resulting matroid
on the same ground set and constant-shift invariance. `M_w` cannot yet be given
a native definition without the exchange proof. The pinned libraries also lack
a matroid characteristic polynomial, and the flag, localized series, Chow ring
and specialization carriers required for the zeta headlines. No definition is
made to depend on an admitted exchange theorem. `sorry` marks unproved targets.
-/
namespace TauCetiRoadmap.MatroidZetaFunctions
noncomputable section
open scoped BigOperators
variable {E : Type*} [Fintype E]

/-- Finite-type specialization of MatroidOptimization §1.1 `weight`. -/
def basisWeight (w : E → ℤ) (B : Set E) : ℤ := by
  classical
  exact ∑ e : E, if e ∈ B then w e else 0

/-- MatroidOptimization §1.1 `IsMaxWeightBase`, repeated for native signatures. -/
def InitialBase (M : Matroid E) (w : E → ℤ) (B : Set E) : Prop :=
  M.IsBase B ∧ ∀ B', M.IsBase B' → basisWeight w B' ≤ basisWeight w B

/-- Maximum-weight bases satisfy the actual native exchange predicate. -/
theorem initial_base_exchange (M : Matroid E) (w : E → ℤ) :
    Matroid.ExchangeProperty (InitialBase M w) := by
  sorry

/-- Construct an initial matroid on the identical ground set, including its loops. -/
theorem exists_initial_matroid (M : Matroid E) (w : E → ℤ) :
    ∃ I : Matroid E, I.E = M.E ∧ ∀ B, I.IsBase B ↔ InitialBase M w B := by
  sorry

/-- Adding one constant to all coordinates preserves the maximizing basis family. -/
theorem initial_base_shift (M : Matroid E) (w : E → ℤ) (c : ℤ) (B : Set E) :
    InitialBase M (fun e => w e + c) B ↔ InitialBase M w B := by
  sorry
end
end TauCetiRoadmap.MatroidZetaFunctions
