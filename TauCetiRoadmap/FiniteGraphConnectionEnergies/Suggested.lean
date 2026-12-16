/-
Copyright (c) 2026 Jeromie Beasley. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jeromie Beasley
-/
module

public import Mathlib
public import TauCeti.Analysis.Matrix.Frobenius

/-!
# Finite graph connection energies: target signatures

The roadmap is README.md. These suggested statements cover all the headline results at the
pins. They are not an exhaustive checklist. Each `sorry` marks an implementation target.
The kernel statements express bijectivity of evaluation by unique extension. The README
also asks for its real-linear packaging, the supporting API and the scalar checks.
-/

@[expose] public section

noncomputable section

open Matrix SimpleGraph
open scoped Matrix.Norms.Frobenius

namespace TauCetiRoadmap.FiniteGraphConnectionEnergies

variable {V n : Type*} [Fintype V] [DecidableEq V] [Fintype n] [DecidableEq n]

/-- Skew reversal on ordered pairs, unitarity on edges and zero elsewhere. -/
def IsLinkFamily (G : SimpleGraph V) (A : V → V → Matrix n n ℂ) : Prop :=
  (∀ i j, A j i = -(A i j)ᴴ) ∧
  (∀ i j, G.Adj i j → A i j ∈ unitaryGroup n ℂ) ∧
  (∀ i j, ¬ G.Adj i j → A i j = 0)

/-- The fibre coordinate is first, as in Mathlib's block diagonal. -/
def assembled (D : V → Matrix n n ℂ) (A : V → V → Matrix n n ℂ) :
    Matrix (n × V) (n × V) ℂ :=
  blockDiagonal D + of fun (p q : n × V) => A p.2 q.2 p.1 q.1

/-- The difference energy, using half the ordered sum. -/
def minusEnergy (G : SimpleGraph V) [DecidableRel G.Adj] (A : V → V → Matrix n n ℂ)
    (D : V → Matrix n n ℂ) : ℝ :=
  (∑ i, ∑ j, if G.Adj i j then ‖D i - A i j * D j * (A i j)ᴴ‖ ^ 2 else 0) / 2

/-- The sum energy, with the same counting convention. -/
def plusEnergy (G : SimpleGraph V) [DecidableRel G.Adj] (A : V → V → Matrix n n ℂ)
    (D : V → Matrix n n ℂ) : ℝ :=
  (∑ i, ∑ j, if G.Adj i j then ‖D i + A i j * D j * (A i j)ᴴ‖ ^ 2 else 0) / 2

variable (G : SimpleGraph V) (A : V → V → Matrix n n ℂ) (D : V → Matrix n n ℂ)

/-- The self-commutator measures the difference energy. -/
theorem self_commutator_energy [DecidableRel G.Adj] (hA : IsLinkFamily G A)
    (hD : ∀ i, (D i).IsHermitian) :
    ‖assembled D A * (assembled D A)ᴴ - (assembled D A)ᴴ * assembled D A‖ ^ 2 =
      8 * minusEnergy G A D := by sorry

/-- The skew part of the square, before division by two, measures the sum energy. -/
theorem square_energy [DecidableRel G.Adj] (hA : IsLinkFamily G A)
    (hD : ∀ i, (D i).IsHermitian) :
    ‖(assembled D A) ^ 2 - ((assembled D A)ᴴ) ^ 2‖ ^ 2 =
      8 * plusEnergy G A D := by sorry

/-- The degree budget holds even for arbitrary complex vertex blocks. -/
theorem degree_budget [DecidableRel G.Adj] (hA : IsLinkFamily G A) :
    minusEnergy G A D + plusEnergy G A D =
      2 * ∑ i, (G.degree i : ℝ) * ‖D i‖ ^ 2 := by sorry

/-- Normality is equivalent to parallel transport on every edge. -/
theorem normal_iff_parallel (hA : IsLinkFamily G A) (hD : ∀ i, (D i).IsHermitian) :
    IsStarNormal (assembled D A) ↔
      ∀ i j, G.Adj i j → D i = A i j * D j * (A i j)ᴴ := by sorry

/-- A Hermitian square is equivalent to anti-parallel transport on every edge. -/
theorem hermitian_square_iff_antiParallel (hA : IsLinkFamily G A)
    (hD : ∀ i, (D i).IsHermitian) :
    ((assembled D A) ^ 2).IsHermitian ↔
      ∀ i j, G.Adj i j → D i = -(A i j * D j * (A i j)ᴴ) := by sorry

/-- Multiply from the starting fibre to the ending fibre, with the first step on the right. -/
def walkProduct {g : SimpleGraph V} (B : V → V → Matrix n n ℂ) :
    {u v : V} → g.Walk u v → Matrix n n ℂ
  | _, _, Walk.nil => 1
  | u, _, Walk.cons (v := w) _ p => walkProduct B p * B w u

/-- Exactly the Hermitian loop invariants admit a unique parallel Hermitian extension. -/
theorem parallel_extension (hA : IsLinkFamily G A) (hG : G.Connected)
    (b : V) (X : Matrix n n ℂ) (hX : X.IsHermitian) :
    (∀ p : G.Walk b b, walkProduct A p * X * (walkProduct A p)ᴴ = X) ↔
      ∃! F : V → Matrix n n ℂ, F b = X ∧ (∀ i, (F i).IsHermitian) ∧
        ∀ i j, G.Adj i j → F i = A i j * F j * (A i j)ᴴ := by sorry

/-- The anti-parallel extension uses the parity of each based walk. -/
theorem antiParallel_extension (hA : IsLinkFamily G A) (hG : G.Connected)
    (b : V) (X : Matrix n n ℂ) (hX : X.IsHermitian) :
    (∀ p : G.Walk b b, (-1 : ℂ) ^ p.length •
      (walkProduct A p * X * (walkProduct A p)ᴴ) = X) ↔
      ∃! F : V → Matrix n n ℂ, F b = X ∧ (∀ i, (F i).IsHermitian) ∧
        ∀ i j, G.Adj i j → F i = -(A i j * F j * (A i j)ᴴ) := by sorry

/-- Negating one colour class exchanges both energies. -/
theorem bipartite_swap [DecidableRel G.Adj] (hA : IsLinkFamily G A)
    (c : V → Bool) (hc : ∀ i j, G.Adj i j → c i ≠ c j) :
    let F := fun i => if c i then -D i else D i
    minusEnergy G A F = plusEnergy G A D ∧ plusEnergy G A F = minusEnergy G A D := by sorry

end TauCetiRoadmap.FiniteGraphConnectionEnergies
