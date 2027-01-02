module

public import Mathlib

/-!
# Motivic Steenrod operations: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib,
the headline theorems of the roadmap that are statable there.

Motivic cohomology of pointed motivic spaces, the triangulated category of motives, the Čech
simplicial scheme `Č(X)` and the motivic classifying space `B_• K_n` are not declarations of the
pinned Mathlib or Tau Ceti. So the following headline theorems are not statable here: the
reduced power operations `P^i` with their Cartan formula and Adem relations (README 2.1 to 2.4),
the admissible basis of the motivic Steenrod algebra and the identification of its dual
(README 3.1, 3.2), the exactness of Margolis sequences on `Σ̃Č(X)` (README 4.4), the motivic
degree theorem, which needs the motivic cohomology of `Č(X)` (README 4.5), the symmetric power
triangles and the decomposition of `S^ℓ_tr(𝕃ⁿ)` (README 5.5, 6.3), and the uniqueness of `βP^n`,
which needs the motivic cohomology of `B_• K_n` (README 6.6).

What is stated is the algebraic half of the basis theorem for the dual algebra at the prime `2`
(README 3.2): the commutative algebra presented by the generators `τ_i`, `ξ_{i+1}` and the
relations `τ_i² = τ ξ_{i+1} + ρ τ_{i+1} + ρ τ₀ ξ_{i+1}` is free over its coefficient ring on the
monomials in which every `τ_i` has exponent at most one, for every commutative coefficient ring
and all `τ`, `ρ`.
-/

@[expose] public section

namespace TauCetiRoadmap.MotivicSteenrodOperations

/-! ## Layer 3: the dual algebra at the prime 2 -/

section Dual

open MvPolynomial

variable (H : Type*) [CommRing H] (τ ρ : H)

/-- The defining relation `τ_i² = τ ξ_{i+1} + ρ τ_{i+1} + ρ τ₀ ξ_{i+1}` of the dual motivic
Steenrod algebra at the prime `2` (README 3.2), as a polynomial over the coefficient ring `H`.
The variable `Sum.inl i` is `τ_i` and the variable `Sum.inr i` is `ξ_{i+1}`. -/
noncomputable def dualRelation (i : ℕ) : MvPolynomial (ℕ ⊕ ℕ) H :=
  X (Sum.inl i) ^ 2 -
    (C τ * X (Sum.inr i) + C ρ * X (Sum.inl (i + 1)) + C ρ * X (Sum.inl 0) * X (Sum.inr i))

/-- The commutative `H`-algebra presented by generators `τ_i` (`i ≥ 0`) and `ξ_i` (`i ≥ 1`) and
the relations `dualRelation`. For `H = H^{*,*}(k, ℤ/2)` and `τ`, `ρ` the classes of `-1`, this is
the dual motivic Steenrod algebra (README 3.2); the gradings are not recorded here. -/
abbrev DualSteenrodTwo : Type _ :=
  MvPolynomial (ℕ ⊕ ℕ) H ⧸ Ideal.span (Set.range (dualRelation H τ ρ))

/-- The exponent vectors `τ₀^{ε₀} ξ₁^{r₁} τ₁^{ε₁} ⋯` with every `ε_j ≤ 1`. -/
def milnorExponents : Set ((ℕ ⊕ ℕ) →₀ ℕ) := {m | ∀ i, m (Sum.inl i) ≤ 1}

/-- The class in `DualSteenrodTwo` of the monomial with a given exponent vector. -/
noncomputable def dualMonomial (m : milnorExponents) : DualSteenrodTwo H τ ρ :=
  Ideal.Quotient.mk _ (MvPolynomial.monomial (m : (ℕ ⊕ ℕ) →₀ ℕ) 1)

/-- The monomials in which every `τ_i` has exponent at most one are linearly independent over the
coefficient ring `H` in the presented algebra, for every commutative ring `H` and all `τ`, `ρ`
(README 3.2; Voevodsky, *Reduced power operations in motivic cohomology*, Corollary 12.5, for
`H = H^{*,*}(k, ℤ/2)`). -/
theorem linearIndependent_dualMonomial : LinearIndependent H (dualMonomial H τ ρ) := sorry

/-- The monomials in which every `τ_i` has exponent at most one span the presented algebra over
the coefficient ring `H`, for every commutative ring `H` and all `τ`, `ρ` (README 3.2). -/
theorem span_range_dualMonomial : Submodule.span H (Set.range (dualMonomial H τ ρ)) = ⊤ := sorry

end Dual

end TauCetiRoadmap.MotivicSteenrodOperations
