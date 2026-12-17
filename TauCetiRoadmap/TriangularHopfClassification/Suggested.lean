import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.RepresentationTheory.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.Ring.Parity

/-!
# TriangularHopfClassification: native target signatures

This file contains suggested forms, never an exhaustive checklist; README.md
is definitive. Actual supergroup Hopf models, minimal parts, projective group
twists and septuple quotients are the explicit README constructions. The
data below are native parity representations, invertible symmetric matrices
and finite nilpotent exponentials, not fake Hopf/category carriers.
Four admitted theorems specify genuine basic controls, not completed proofs.
-/

namespace TauCetiRoadmap.TriangularHopfClassification

noncomputable section

universe u v w z

/-- Native parity data for the modified supergroup model, roadmap 1.3. -/
structure ParityData (k : Type u) [Field k] (G : Type v) [Group G]
    (W : Type w) [AddCommGroup W] [Module k W] where
  action : Representation k G W
  parityElement : G
  central : ∀ g, parityElement * g = g * parityElement
  involutive : parityElement * parityElement = 1
  oddAction : ∀ w, action parityElement w = -w

/-- A basis identifies the symmetric tensor Y*→Y with this invertible matrix.
Its inverse, rather than this matrix, represents the induced form on Y. -/
structure SymmetricTensorCoordinates (k : Type u) [Field k] (m : ℕ) where
  matrix : Matrix (Fin m) (Fin m) k
  symmetric : matrix.transpose = matrix
  nondegenerate : IsUnit matrix

/-- Dimension of the existing-parity-element model, roadmap 1.3. -/
def supergroupDimension (G : Type v) [Fintype G] (m : ℕ) : ℕ :=
  Fintype.card G * 2 ^ m

/-- A genuine finite polynomial in a nilpotent element, roadmap 2.4. -/
def nilpotentExp {k : Type u} [Field k] {H : Type v} [Ring H] [Algebra k H]
    (N : ℕ) (b : H) : H :=
  ∑ i ∈ Finset.range N, (1 / (i.factorial : k)) • b ^ i

theorem parity_one_forces_subsingleton {k : Type u} [Field k] [CharZero k]
    {G : Type v} [Group G] {W : Type w} [AddCommGroup W] [Module k W]
    (d : ParityData k G W) (h : d.parityElement = 1) : Subsingleton W := by
  sorry

theorem odd_dimension_forces_no_odd_part (G : Type v) [Group G] [Fintype G]
    (m : ℕ) (h : Odd (supergroupDimension G m)) : m = 0 := by
  sorry

theorem nilpotentExp_mul {k : Type u} [Field k] [CharZero k]
    {H : Type v} [Ring H] [Algebra k H] (N : ℕ) (b c : H)
    (hb : b ^ N = 0) (hc : c ^ N = 0) (hbc : Commute b c) :
    nilpotentExp (k := k) N b * nilpotentExp (k := k) N c =
      nilpotentExp (k := k) (2 * N) (b + c) := by
  sorry

theorem nilpotentExp_mul_neg {k : Type u} [Field k] [CharZero k]
    {H : Type v} [Ring H] [Algebra k H] (N : ℕ) (hN : 0 < N) (b : H)
    (hb : b ^ N = 0) :
    nilpotentExp (k := k) N b * nilpotentExp (k := k) N (-b) = 1 := by
  sorry

end

end TauCetiRoadmap.TriangularHopfClassification
