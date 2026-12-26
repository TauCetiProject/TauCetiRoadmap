import Mathlib

/-!
# Hopf central quotients: target signatures

These are suggested forms, not an exhaustive checklist. README.md is definitive.

This file states, against the pinned Mathlib, the bicharacter matrix criterion of README §1.1, the
dimension of the central augmentation quotient of §0.1, the factorizability criterion of §1.2 for
that quotient, and the odd-order ribbon criterion of §2.3. Each is a target with `sorry`, not an
established theorem. The R-matrix axioms are restated from HopfBraidingAndDoubles, whose Lean file
cannot be imported. The quotient carries Mathlib's Hopf algebra structure on `H ⧸ I` for a
two-sided Hopf ideal `I`.

Not stated here: the categorical statements of §§0.2–0.4 and the subcategory identifications of
§1.2 (no braided representation category with relative centralizers is attached to an R-matrix at
the pins), and the cyclic double computations of §§3.1–3.2 (no Drinfeld double carrier at the
pins).
-/

open scoped TensorProduct

namespace TauCetiRoadmap.HopfCentralQuotients

open Algebra.TensorProduct in
/-- The ordinary R-matrix axioms, on the existing Hopf/tensor carriers (as in
HopfBraidingAndDoubles). -/
structure RMat (k H : Type*) [Field k] [Ring H] [HopfAlgebra k H] where
  R : (H ⊗[k] H)ˣ
  twist : ∀ h : H,
    Algebra.TensorProduct.comm k H H (Bialgebra.comulAlgHom k H h) * R =
      R * Bialgebra.comulAlgHom k H h
  comul_left :
    map (Bialgebra.comulAlgHom k H) (AlgHom.id k H) (R : H ⊗[k] H) =
      map (includeLeft : H →ₐ[k] H ⊗[k] H) (AlgHom.id k H) (R : H ⊗[k] H) *
      map (includeRight : H →ₐ[k] H ⊗[k] H) (AlgHom.id k H) (R : H ⊗[k] H)
  comul_right :
    map (AlgHom.id k H) (Bialgebra.comulAlgHom k H) (R : H ⊗[k] H) =
      map (AlgHom.id k H) (includeRight : H →ₐ[k] H ⊗[k] H) (R : H ⊗[k] H) *
      map (AlgHom.id k H) (includeLeft : H →ₐ[k] H ⊗[k] H) (R : H ⊗[k] H)

namespace RMat

variable {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]

/-- The Drinfeld element `u = Σ S(bᵢ) aᵢ` for `R = Σ aᵢ ⊗ bᵢ`. -/
noncomputable def u (r : RMat k H) : H :=
  LinearMap.mul' k H (TensorProduct.map (HopfAlgebra.antipode k) LinearMap.id
    (TensorProduct.comm k H H (r.R : H ⊗[k] H)))

/-- The unit `Q = R₂₁ R`. -/
noncomputable def Q (r : RMat k H) : (H ⊗[k] H)ˣ :=
  Units.map (Algebra.TensorProduct.comm k H H).toMonoidHom r.R * r.R

/-- The Drinfeld map `f ↦ (f ⊗ id)(Q)` (README §0.3). -/
noncomputable def drinfeldMap (r : RMat k H) (f : Module.Dual k H) : H :=
  TensorProduct.lid k H (TensorProduct.map f LinearMap.id (r.Q : H ⊗[k] H))

/-- `(H, R)` is factorizable: the Drinfeld map is bijective. -/
def IsFactorizable (r : RMat k H) : Prop :=
  Function.Bijective r.drinfeldMap

/-- The element `g = u S(u⁻¹)`, with `S⁴ = Ad_g`. -/
noncomputable def g (r : RMat k H) : H :=
  r.u * HopfAlgebra.antipode k (Ring.inverse r.u)

/-- The ribbon laws of the README Conventions: `v` is central, `v² = u S(u)`, `S(v) = v`,
`ε(v) = 1` and `Δ(v) = (v ⊗ v) Q⁻¹`. -/
def IsRibbon (r : RMat k H) (v : H) : Prop :=
  v ∈ Subalgebra.center k H ∧ v * v = r.u * HopfAlgebra.antipode k r.u ∧
    HopfAlgebra.antipode k v = v ∧ Coalgebra.counit (R := k) v = 1 ∧
    Coalgebra.comul (R := k) v = (v ⊗ₜ[k] v) * ((r.Q⁻¹ : (H ⊗[k] H)ˣ) : H ⊗[k] H)

end RMat

/-- The augmentation ideal `H (k[A])⁺` of a group `A` of grouplikes (README §0.1). -/
def augIdeal {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    (A : Subgroup (GroupLike k H)) : Ideal H :=
  Ideal.span {x : H | ∃ a ∈ A, x = (a : H) - 1}

/-- README §1.1: a bicharacter on a finite abelian group is nondegenerate, that is its matrix is
nonsingular, exactly when it is injective as a map to the character group. -/
theorem det_bicharMatrix_ne_zero_iff {k A : Type*} [Field k] [CommGroup A] [Fintype A]
    [DecidableEq A] (b : A →* A →* kˣ) :
    (Matrix.of fun a c : A => ((b a c : kˣ) : k)).det ≠ 0 ↔ Function.Injective b := by
  sorry

/-- README §0.1: the central augmentation quotient has dimension `dim H / |A|`. -/
theorem finrank_quotient_augIdeal_mul_card {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    [FiniteDimensional k H] (A : Subgroup (GroupLike k H))
    (hA : ∀ a ∈ A, (a : H) ∈ Subalgebra.center k H) :
    Module.finrank k (H ⧸ augIdeal A) * Nat.card A = Module.finrank k H := by
  sorry

/-- README §1.2 (Zhou, Lemma 3.1): for factorizable `H` and a finite group `A` of central
grouplikes, the R-matrix induced on the quotient is factorizable exactly when the matrix
`[(Φ⁻¹ a)(c)]` is nonsingular, where `Φ` is the Drinfeld map of `H`. -/
theorem RMat.isFactorizable_quotient_iff {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    [FiniteDimensional k H] (r : RMat k H) (hr : r.IsFactorizable)
    (A : Subgroup (GroupLike k H)) [Fintype A] [DecidableEq A]
    (hA : ∀ a ∈ A, (a : H) ∈ Subalgebra.center k H)
    [(augIdeal A).IsTwoSided] [(augIdeal A).IsHopfIdeal k]
    (rK : RMat k (H ⧸ augIdeal A))
    (hrK : (rK.R : (H ⧸ augIdeal A) ⊗[k] (H ⧸ augIdeal A)) =
      Algebra.TensorProduct.map (Ideal.Quotient.mkₐ k (augIdeal A))
        (Ideal.Quotient.mkₐ k (augIdeal A)) (r.R : H ⊗[k] H)) :
    rK.IsFactorizable ↔
      (Matrix.of fun a c : A =>
        (Equiv.ofBijective r.drinfeldMap hr).symm (a : H) (c : H)).det ≠ 0 := by
  sorry

/-- README §2.3 (Zhou, Proposition 3.4): if `|G(H)| = 2m − 1`, the only central grouplike is `1`
and `(S²)ⁿ = id` for an odd `n`, then `u g⁻ᵐ` is the unique ribbon element. -/
theorem RMat.isRibbon_of_odd_card {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    [FiniteDimensional k H] (r : RMat k H) {m n : ℕ}
    (hcard : Nat.card (GroupLike k H) = 2 * m - 1)
    (hcentre : ∀ a : GroupLike k H, (a : H) ∈ Subalgebra.center k H → a = 1)
    (hn : Odd n) (hS : (HopfAlgebra.antipode k : H →ₗ[k] H) ^ (2 * n) = 1) :
    r.IsRibbon (r.u * Ring.inverse (r.g ^ m)) ∧
      ∀ v, r.IsRibbon v → v = r.u * Ring.inverse (r.g ^ m) := by
  sorry

end TauCetiRoadmap.HopfCentralQuotients
