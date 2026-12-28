import Mathlib

/-!
# DAHA quantum invariants: native arithmetic foundations

The actual DAHA presentation and polynomial action are supplied by
DoubleAffineHeckeAlgebras. Primitive-column completion consumes Mathlib `IsCoprime.exists_SL2_col`.
This file retains arithmetic checks of the column stabilizer and stable
specialization uniqueness; these are not the roadmap's headline comparisons. A complete spherical DAHA action, colored skein,
completed symmetric-function representation and equivariant Hilbert-scheme
K-theory are constructions specified in README.md, not existing opaque carriers.
Missing headline carriers are: the type-A torus comparison at t=q (spherical
DAHA evaluation and colored RT torus formula); both Morton–Samuelson Theorem 7.4
specializations (marked framed satellites, annular Q colors and stable/finite
DAHA models); Samuelson Theorem 5.8 (the symmetrized standard-polynomial/Kauffman carrier at t_std = -q²,
with its separate sign-module adapter at t_sign = 1); and
Gorsky–Negut Theorem 1.1's tableau formula (virtual Hilbert/flag correspondences,
equivariant K-theory, decreasing tableaux and the dual-tautological
character/evaluation dictionary). These are named construction
obligations, not the two arithmetic sanity checks below.
The `sorry` goals are unproved specifications.
-/

namespace TauCetiRoadmap.DAHAQuantumInvariants
noncomputable section

/-- Native integral matrices used to complete primitive slopes. -/
abbrev IntegralMatrix := Matrix (Fin 2) (Fin 2) ℤ

/-- The first-column convention of Cherednik's torus slope. -/
def firstColumn (M : IntegralMatrix) : ℤ × ℤ := (M 0 0, M 1 0)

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
