import Mathlib

/-!
# DAHA quantum invariants: native arithmetic foundations

The actual DAHA presentation and polynomial action are supplied by
DoubleAffineHeckeAlgebras. This file states the native determinant and stable
specialization foundations. A complete spherical DAHA action, colored skein,
completed symmetric-function representation and equivariant Hilbert-scheme
K-theory are constructions specified in README.md, not existing opaque carriers.
The `sorry` goals are unproved specifications.
-/

namespace TauCetiRoadmap.DAHAQuantumInvariants
noncomputable section

/-- Native integral matrices used to complete primitive slopes. -/
abbrev IntegralMatrix := Matrix (Fin 2) (Fin 2) ℤ

/-- The first-column convention of Cherednik's torus slope. -/
def firstColumn (M : IntegralMatrix) : ℤ × ℤ := (M 0 0, M 1 0)

/-- Primitive slopes have determinant-one completions, including zero and
negative coordinates. -/
theorem primitive_completion (r s : ℤ) (h : IsCoprime r s) :
    ∃ M : IntegralMatrix, Matrix.det M = 1 ∧ firstColumn M = (r, s) := by
  sorry

/-- All completions differ by a right upper-unipotent matrix. This supplies the
stabilizer calculation needed for lift independence. -/
theorem same_column_stabilizer (M N : IntegralMatrix)
    (hM : Matrix.det M = 1) (hN : Matrix.det N = 1)
    (hcol : firstColumn M = firstColumn N) :
    ∃ z : ℤ, N = M * !![1, z; 0, 1] := by
  sorry

/-- Stable rank specializations determine a polynomial only when the evaluation
points are distinct; a finite collection of ranks is insufficient. -/
theorem stable_specializations_unique {k : Type*} [Field k]
    (t : k) (ht : Function.Injective (fun n : ℕ => t ^ n))
    (f g : Polynomial k) (n₀ : ℕ)
    (h : ∀ n : ℕ, n₀ ≤ n → f.eval (t ^ n) = g.eval (t ^ n)) : f = g := by
  sorry

end
end TauCetiRoadmap.DAHAQuantumInvariants
