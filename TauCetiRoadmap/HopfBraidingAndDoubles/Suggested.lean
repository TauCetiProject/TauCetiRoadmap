import Mathlib
import TauCeti.Algebra.Category.FiniteHopfModuleCat.Monoidal.Basic
import TauCeti.Algebra.Category.HopfModuleCat.Monoidal
import TauCeti.Algebra.Category.LieModuleCat.Basic
import TauCeti.Algebra.Lie.UniversalEnveloping.Module
import TauCeti.Algebra.Lie.UniversalEnveloping.HopfAlgebra
import TauCeti.Algebra.Lie.UniversalEnveloping.TensorProduct
import TauCeti.Algebra.Lie.UniversalEnveloping.Dual

/-!
# Hopf braiding and doubles: native algebraic target signatures

R lives in the unit group of the native tensor-product algebra. The two leg
identities explicitly retain their different parenthesizations. The theorem
`antipode_sq` is the inverse-free form of S²(h)=u h u⁻¹, including that u is a
unit. It is a roadmap goal with `sorry`, not an established theorem.

The finite-module braiding correspondence additionally uses the native
TauCeti.FiniteHopfModuleCat monoidal carrier; the all-module correspondence
needs the monoidal structure supplied by HopfologicalAlgebra 2.1. The double
D(H) and its braided centre equivalence lack the double carrier at the pin:
these are constructed by Layer 3 of the README. No formal double symbol or
placeholder centre-equivalence proposition is introduced here. The ribbon
dictionary of README 2.2 needs explicit rigid and braiding instances: the
native `FiniteHopfModuleCat.rigidCategory` is a definition depending on
antipode bijectivity, and no braiding is yet attached to each R-matrix.
A `RibbonCategory` statement therefore needs those supplied instance data.

README Layer 4 compares native Lie modules with modules over the enveloping
algebra. `exists_equiv_lieRep_hopfModuleCat` and
`exists_equiv_finiteLieRep_finiteHopfModuleCat` state the two equivalences on
the Hopf-module carriers, with the enveloping action pinned to the Lie action
through `UniversalEnvelopingAlgebra.ι`; they are roadmap goals with `sorry`.
Their `k`-linear, strong monoidal and symmetric refinements need the
symmetric monoidal structure of LieHighestWeight 6.3 on the native Lie-module
categories, which has no instance at the pin; those refinements and the
restriction functors of README 4.2 are constructions not stated here.
-/

open scoped TensorProduct

universe u

namespace TauCetiRoadmap.HopfBraidingAndDoubles

open Algebra.TensorProduct in
/-- The ordinary R-matrix axioms, on the existing Hopf/tensor carriers. -/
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

/-- The Drinfeld element u=Σ S(bᵢ)aᵢ for R=Σ aᵢ⊗bᵢ. -/
noncomputable def RMat.u {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    (r : RMat k H) : H :=
  LinearMap.mul' k H (TensorProduct.map (HopfAlgebra.antipode k) LinearMap.id
    (TensorProduct.comm k H H (r.R : H ⊗[k] H)))

/-- The invertible Drinfeld element implements the antipode square (EGNO §8.9). -/
theorem RMat.antipode_sq {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    (r : RMat k H) : IsUnit r.u ∧ ∀ h : H,
      HopfAlgebra.antipode k (HopfAlgebra.antipode k h) * r.u = r.u * h := by
  sorry

open TauCeti CategoryTheory in
/-- The finite R-matrix/braiding dictionary pins flip-after-R on pure tensors.
The native statement uses k and H in the same universe u. -/
theorem exists_equiv_rMat_braidedCategory (k H : Type u) [Field k] [Ring H]
    [HopfAlgebra k H] [Module.Finite k H] :
    ∃ e : RMat k H ≃ BraidedCategory (FiniteHopfModuleCat k H),
      ∀ (r : RMat k H) (M N : FiniteHopfModuleCat k H) (m : M) (n : N),
        BialgebraModule.tensorEquiv k H N M
          (((e r).braiding M N).hom.hom.hom (BialgebraModule.tmul k H m n)) =
        TensorProduct.map ((LinearMap.toSpanSingleton H N n).restrictScalars k)
          ((LinearMap.toSpanSingleton H M m).restrictScalars k)
          (TensorProduct.comm k H H (r.R : H ⊗[k] H)) := by
  sorry

/-- README 4.1: the all-dimensional native Lie-representation carrier. -/
abbrev LieRep (k L : Type u) [Field k] [LieRing L] [LieAlgebra k L] :=
  TauCeti.LieModuleCat.{u} k L

/-- README 4.1: finite over k, with the same native Lie-module morphisms. -/
abbrev FiniteLieRep (k L : Type u) [Field k] [LieRing L] [LieAlgebra k L] :=
  TauCeti.FGLieModuleCat.{u} k L

/-- README 4.1: native Lie modules are modules over the enveloping algebra, on
the Hopf-module carrier whose tensor is over `k` through the coproduct. The
enveloping action of `ι x` on the image of `M` is the Lie action of `x`. -/
theorem exists_equiv_lieRep_hopfModuleCat (k L : Type u) [Field k] [LieRing L]
    [LieAlgebra k L] :
    ∃ e : LieRep k L ≌ TauCeti.HopfModuleCat k (UniversalEnvelopingAlgebra k L),
      ∀ M : LieRep k L, ∃ φ : (e.functor.obj M : Type u) ≃ₗ[k] M,
        ∀ (x : L) (m : e.functor.obj M),
          φ (UniversalEnvelopingAlgebra.ι k x • m) = ⁅x, φ m⁆ := by
  sorry

/-- README 4.1: the restriction of the equivalence to modules finite over `k`.
Finiteness is over `k`, not over `U(L)`; neither `L` nor `U(L)` is assumed
finite-dimensional. -/
theorem exists_equiv_finiteLieRep_finiteHopfModuleCat (k L : Type u) [Field k]
    [LieRing L] [LieAlgebra k L] :
    ∃ e : FiniteLieRep k L ≌
        TauCeti.FiniteHopfModuleCat k (UniversalEnvelopingAlgebra k L),
      ∀ M : FiniteLieRep k L, ∃ φ : (e.functor.obj M : Type u) ≃ₗ[k] M,
        ∀ (x : L) (m : e.functor.obj M),
          φ (UniversalEnvelopingAlgebra.ι k x • m) = ⁅x, φ m⁆ := by
  sorry

end TauCetiRoadmap.HopfBraidingAndDoubles
