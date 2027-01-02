module

import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.Coalgebra.Primitive
import Mathlib.RingTheory.HopfAlgebra.Basic
import TauCeti.Algebra.Coalgebra.Subcoalgebra.Basic

/-!
Suggested signatures for diagonal Nichols algebras and pointed generation.

The README is the definitive specification, and admitted proofs are targets rather
than completed results.  This file states the pointed-generation headline using the
native Hopf, group-like, skew-primitive and subcoalgebra interfaces.  The §2.2
presentation headline and §3.2 pre-Nichols rigidity headline are not yet statable:
the pinned libraries do not declare the required Yetter–Drinfeld category or Nichols
quotient carriers.  The small coordinate and commutator results below are sanity
checks for formulas used by those future carriers, not substitutes for the headlines.
-/

namespace TauCetiRoadmap.DiagonalNicholsAlgebrasAndPointedGeneration

/-- A coalgebra is pointed when every simple subcoalgebra is one-dimensional. -/
def IsPointedCoalgebra (k H : Type*) [Field k] [AddCommGroup H] [Module k H]
    [Coalgebra k H] : Prop :=
  ∀ D : TauCeti.Subcoalgebra k H, IsAtom D → Module.finrank k D.carrier = 1

/-- The abelian-grouplike pointed-generation headline of README §3.3. -/
theorem pointed_generation (k H : Type*) [Field k] [IsAlgClosed k] [CharZero k] [Ring H]
    [HopfAlgebra k H] [FiniteDimensional k H] (hp : IsPointedCoalgebra k H)
    (hab : ∀ g h : H, IsGroupLikeElem k g → IsGroupLikeElem k h → g * h = h * g) :
    Algebra.adjoin k ({a : H | IsGroupLikeElem k a} ∪ {a : H | ∃ g h : H,
      IsGroupLikeElem k g ∧ IsGroupLikeElem k h ∧
        Coalgebra.IsSkewPrimitiveElem k g h a}) = ⊤ := by
  sorry

section Coordinates
variable {I K : Type*} [Fintype I] [CommRing K]

/-- The actual lattice bicharacter of diagonal braided coordinates (README §0.1). -/
def latticeBicharacter (q : I → I → Kˣ) (α β : I → ℤ) : Kˣ :=
  ∏ i, ∏ j, q i j ^ (α i * β j)

/-- The left lattice argument is additive, with a multiplicative target. -/
theorem latticeBicharacter_add_left (q : I → I → Kˣ) (α β γ : I → ℤ) :
    latticeBicharacter q (α + β) γ =
      latticeBicharacter q α γ * latticeBicharacter q β γ := by
  sorry

/-- The right argument retains every asymmetric q_ij coefficient. -/
theorem latticeBicharacter_add_right (q : I → I → Kˣ) (α β γ : I → ℤ) :
    latticeBicharacter q α (β + γ) =
      latticeBicharacter q α β * latticeBicharacter q α γ := by
  sorry

/-- Quantum integer used in the explicit Cartan-bound equation (README §0.3). -/
def quantumInteger (q : K) (n : ℕ) : K :=
  ∑ r ∈ Finset.range n, q ^ r

/-- This polynomial identity does not divide by q−1, so also applies at q=1. -/
theorem quantumInteger_geometric (q : K) (n : ℕ) :
    (q - 1) * quantumInteger q n = q ^ n - 1 := by
  sorry

/-- The unbraided limit distinguishes the characteristic-zero polynomial case. -/
theorem quantumInteger_one (n : ℕ) : quantumInteger (1 : K) n = (n : K) := by
  sorry
end Coordinates

section Commutator
variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- Applied to homogeneous u,v with q=χ(deg u,deg v), this is [u,v]_c (§0.2). -/
def braidedCommutator (q : K) (u v : A) : A :=
  u * v - q • (v * u)

/-- The coefficient q is essential even in the scalar example. -/
theorem braidedCommutator_one (q : K) :
    braidedCommutator q (1 : A) 1 = algebraMap K A (1 - q) := by
  sorry
end Commutator

end TauCetiRoadmap.DiagonalNicholsAlgebrasAndPointedGeneration
