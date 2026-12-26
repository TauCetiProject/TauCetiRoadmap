import Mathlib
import TauCeti.Algebra.Lie.Current.Vacuum.VertexAlgebra
import TauCeti.Algebra.Lie.Current.Sugawara.Basic
import TauCeti.Algebra.Vertex.TensorProduct.Hom

/-!
# Conformal embeddings of affine vertex operator algebras: target signatures

The roadmap is `README.md`; this file is not the roadmap. It records suggested forms of the
targets that can be stated against the pinned Mathlib and Tau Ceti, and is not an exhaustive
checklist.

* `existsUnique_tensorProduct_lift` is the universal property of the tensor product in §1.1, for
  formal vertex algebras without a conformal vector, over a commutative ring, with `V ⊗[R] W` and
  the target torsion-free.
* `existsUnique_vacuumHom` is the map of universal affine vertex algebras in §2.2 for one source
  factor. For several factors combine it with `existsUnique_tensorProduct_lift`.
* `sum_lie_ad_lie_ad_eq_two_smul` is the Casimir calculation of §3.3 on the orthogonal complement
  of the adjoint inclusion, in the normalization of the Killing form.

The remaining headline targets need objects that the pins do not have:

* the embedding of simple quotients (§2.4), the weight-one criterion (§3.1) and the adjoint and
  block conformal embeddings (§§3.3–3.4) need the simple affine vertex operator algebra `L_k(𝔤)`
  with its conformal vector;
* the extension algebra (§4.1), the equivalence with local modules (§4.2), the branching matrix
  (§4.3) and the restrictions of Layer 5 need the braided tensor category of ordinary modules of a
  vertex operator algebra and its local modules over a commutative algebra.
-/

noncomputable section

open scoped TensorProduct VertexOperator
open LieAlgebra VertexOperator

namespace TauCetiRoadmap.AffineConformalEmbeddings

open TauCeti TauCeti.CurrentAlgebra

section TensorProduct

variable {R V W Z : Type*} [CommRing R] [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
  [AddCommGroup Z] [Module R Z] [HasUniqueDiv (V ⊗[R] W)]
  {A : FormalVertexAxioms R V} {B : FormalVertexAxioms R W} {C : FormalVertexAxioms R Z}

/-- §1.1: two maps with commuting images extend uniquely to the tensor product, when the target is
torsion-free as an abelian group, as `V ⊗[R] W` is. Torsion-freeness of the target makes its
creation series `c₍₋ₖ₋₁₎|0⟩` determined by its translation through `k! • c₍₋ₖ₋₁₎|0⟩ = Tᵏ c`. -/
theorem existsUnique_tensorProduct_lift [HasUniqueDiv Z] (f : A.Hom C) (g : B.Hom C)
    (hfg : ∀ (a : V) (b : W) (m n : ℤ), Commute ((C.field (f a))[[m]]) ((C.field (g b))[[n]])) :
    ∃! h : (A.tensorProduct B).Hom C,
      (∀ a, h (a ⊗ₜ[R] B.vacuum) = f a) ∧ ∀ b, h (A.vacuum ⊗ₜ[R] b) = g b := by
  sorry

end TensorProduct

section VacuumMap

variable {K H L : Type*} [Field K] [CharZero K] [LieRing H] [LieAlgebra K H] [LieRing L]
  [LieAlgebra K L]
  (Φ : LinearMap.BilinForm K L) (hΦ : Φ.lieInvariant L) (hΦs : Φ.IsSymm)
  (Ψ : LinearMap.BilinForm K H) (hΨ : Ψ.lieInvariant H) (hΨs : Ψ.IsSymm)

/-- The weight-one state `x₋₁|0⟩` of the affine vacuum vertex algebra. -/
def currentState (a : K) (x : L) : VacuumModule Φ hΦ hΦs a :=
  envelopingAction Φ hΦ hΦs a (HahnSeries.single (-1) 1 ⊗ₜ x) (vacuum Φ hΦ hΦs a)

/-- §2.2: a Lie algebra map that multiplies the invariant form by `d` induces a unique map from the
universal affine vertex algebra at level `d * k` to the one at level `k`. The vacuum module with
form `Φ` and central value `a` has `x₍₁₎ y₍₋₁₎|0⟩ = -a Φ(x, y) |0⟩`
(`TauCeti.CurrentAlgebra.ncoeff_one_currentField_ncoeff_currentField_vacuum`), so the README's
level `k` for the basic form `(-,-)` is the central value `k` for `Φ = -(-,-)`. The hypothesis `hj`
is unchanged when both forms change sign, so the statement covers either convention. -/
theorem existsUnique_vacuumHom (j : H →ₗ⁅K⁆ L) (d k : K)
    (hj : ∀ x y, Φ (j x) (j y) = d * Ψ x y) :
    ∃! f : (vacuumFormalVertexAxioms Ψ hΨ hΨs (d * k)).Hom (vacuumFormalVertexAxioms Φ hΦ hΦs k),
      ∀ x, f (currentState Ψ hΨ hΨs (d * k) x) = currentState Φ hΦ hΦs k (j x) := by
  sorry

end VacuumMap

section Adjoint

variable {K L ι : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
  [FiniteDimensional K L] [LieAlgebra.IsKilling K L] [Fintype ι] [DecidableEq ι]

/-- §3.3: a skew endomorphism of `L` orthogonal to the adjoint operators is an eigenvector, with
eigenvalue `2`, of the Casimir operator of the Killing form. On the adjoint operators themselves the
eigenvalue is `1`. -/
theorem sum_lie_ad_lie_ad_eq_two_smul (b : Module.Basis ι K L) (X : Module.End K L)
    (hskew : ∀ u v, killingForm K L (X u) v = -killingForm K L u (X v))
    (hX : ∀ u, LinearMap.trace K L (X * ad K L u) = 0) :
    ∑ i, ⁅ad K L (b i), ⁅ad K L (killingDualBasis b i), X⁆⁆ = (2 : K) • X := by
  sorry

end Adjoint

end TauCetiRoadmap.AffineConformalEmbeddings
