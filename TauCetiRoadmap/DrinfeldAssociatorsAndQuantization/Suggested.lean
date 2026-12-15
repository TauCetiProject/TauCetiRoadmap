import Mathlib.Algebra.Lie.Basic
import Mathlib.LinearAlgebra.TensorProduct.Associator

/-!
# Associators and quantization: genuine Lie-bialgebra data

The README is the specification. Below are the algebraic axioms of README
3.1 on native Lie-algebra/tensor-product carriers, with actual linear maps.
Rational associator existence needs completed infinitesimal braid algebras
and their pro-unipotent action. EK equivalence needs continuous LBA₀ and
quantum-enveloping carriers, not this ordinary algebraic record alone.
Drinfeld–Kohno needs formal Drinfeld–Jimbo/R and KZ monodromy interfaces.
Those missing completed/analytic interfaces are not arbitrary Prop fields.
-/

namespace TauCetiRoadmap.DrinfeldAssociatorsAndQuantization

noncomputable section

open scoped TensorProduct

variable (k L : Type*) [CommRing k] [LieRing L] [LieAlgebra k L]

/-- The actual adjoint action on the underlying module. -/
def adjoint (x : L) : L →ₗ[k] L where
  toFun y := ⁅x, y⁆
  map_add' y z := lie_add x y z
  map_smul' a y := lie_smul a x y

/-- Diagonal adjoint action on both tensor factors. -/
noncomputable def tensorAdjoint (x : L) : L ⊗[k] L →ₗ[k] L ⊗[k] L :=
  TensorProduct.map (adjoint k L x) LinearMap.id +
    TensorProduct.map LinearMap.id (adjoint k L x)

/-- Cyclic permutation a⊗(b⊗c) ↦ c⊗(a⊗b), with explicit reassociation. -/
def cyclicPermutation : L ⊗[k] (L ⊗[k] L) →ₗ[k] L ⊗[k] (L ⊗[k] L) :=
  (TensorProduct.comm k (L ⊗[k] L) L).toLinearMap ∘ₗ
    (TensorProduct.assoc k L L L).symm.toLinearMap

/-- README 3.1: a cobracket, skew symmetry, co-Jacobi and the adjoint cocycle law. -/
structure LieBialgebraData where
  cobracket : L →ₗ[k] L ⊗[k] L
  skew : ∀ x, TensorProduct.comm k L L (cobracket x) = -cobracket x
  coJacobi : ∀ x,
    let t := TensorProduct.map (LinearMap.id : L →ₗ[k] L) cobracket (cobracket x)
    t + cyclicPermutation k L t +
      cyclicPermutation k L (cyclicPermutation k L t) = 0
  cocycle : ∀ x y, cobracket ⁅x, y⁆ =
    tensorAdjoint k L x (cobracket y) - tensorAdjoint k L y (cobracket x)

end

end TauCetiRoadmap.DrinfeldAssociatorsAndQuantization
