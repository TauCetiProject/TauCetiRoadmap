/-
Copyright (c) 2026 Jeromie Beasley. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jeromie Beasley
-/
module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.NoncommRing

@[expose] public section

namespace TauCetiRoadmap.FiniteGraphConnectionEnergies

section StarRing

variable {R : Type*} [Ring R] [StarRing R]

/-- The self-commutator of a self-adjoint plus skew-adjoint sum. -/
theorem self_commutator (D A : R) (hD : star D = D) (hA : star A = -A) :
    (D + A) * star (D + A) - star (D + A) * (D + A) =
      2 * (A * D - D * A) := by
  rw [star_add, hD, hA]
  noncomm_ring

/-- The difference between the square and the square of its adjoint. -/
theorem square_sub_star_square (D A : R) (hD : star D = D) (hA : star A = -A) :
    (D + A) ^ 2 - (star (D + A)) ^ 2 = 2 * (D * A + A * D) := by
  rw [star_add, hD, hA]
  noncomm_ring

/-- A skew-block reversal has negative product on a unitary edge. -/
theorem skew_reverse_mul (U : R) (hU : star U * U = 1) : (-star U) * U = -1 := by
  rw [neg_mul, hU]

end StarRing

section Energy

variable {E V L : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The two edge energies sum to twice the endpoint norm budget. -/
theorem edge_energy_add (x y transportedY : E) (hY : ‖transportedY‖ = ‖y‖) :
    ‖x - transportedY‖ ^ 2 + ‖x + transportedY‖ ^ 2 =
      2 * (‖x‖ ^ 2 + ‖y‖ ^ 2) := by
  rw [← hY]
  simpa only [add_comm, sq] using parallelogram_law_with_norm ℝ x transportedY

/-- Sum the paired budget over a finite set of chosen edge orientations. -/
theorem energy_add_endpoint_budget (edges : Finset L) (src dst : L → V)
    (field : V → E) (transport : L → E → E)
    (hTransport : ∀ e ∈ edges, ‖transport e (field (dst e))‖ = ‖field (dst e)‖) :
    (∑ e ∈ edges, ‖field (src e) - transport e (field (dst e))‖ ^ 2) +
      (∑ e ∈ edges, ‖field (src e) + transport e (field (dst e))‖ ^ 2) =
      ∑ e ∈ edges, 2 * (‖field (src e)‖ ^ 2 + ‖field (dst e)‖ ^ 2) := by
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun e he ↦ edge_energy_add _ _ _ (hTransport e he)

end Energy

end TauCetiRoadmap.FiniteGraphConnectionEnergies
