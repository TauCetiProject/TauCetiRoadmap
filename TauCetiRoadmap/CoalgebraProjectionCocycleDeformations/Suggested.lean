import Mathlib
import TauCeti.RingTheory.Polynomial.GaussianBinomial.Basic

/-!
# Coalgebra projections and cocycle deformations: suggested signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states, against the pinned Mathlib and Tau Ceti and with `sorry`, the statements of the
README that the pins can express, together with the definitions they need: the splitting datum
and the H-bilinear and H-balanced predicates (README §§1.1 and 2.1), the coinvariants and the
linear core of the biproduct decomposition (README §1.2), the normalized 2-cocycle condition and
the first claim of README §2.2, and the root-of-unity value of the Gaussian binomial used in
README §4.1.

Conventions (README, Conventions). `H` is a Mathlib `HopfAlgebra`, whose antipode need not be
bijective, and `A` a Mathlib `Bialgebra`. Scalar maps `A ⊗ A → k` are linear maps out of
Mathlib's tensor product, which for an ordinary bialgebra carries the correct (unbraided) tensor
coalgebra; their convolution product is Mathlib's on `WithConv`.

Headline theorems of the README that are not statable at the pins:
* The bialgebra isomorphism `A ≅ R #_ξ H` of README §1.2, the connected associativity criterion of
  §1.3 and the bijection `Z²_H(A, k) ≃ Z²_H(R, k)` of §2.2: the pins have no Yetter–Drinfeld
  modules (NonsymmetricTannakaReconstruction §5.4), hence no pre-bialgebra with cocycle in
  `YD(H)`, no braided tensor coalgebra `R ⊗ R` and no biproduct `R #_ξ H`; §1.3 also needs the
  coradical filtration (CoalgebraFiltrationsAndChevalley §0.2), which the pins lack.
* The twisted splitting datum and the comparison `(R #_ξ H)^γ ≅ R^v #_(ξ_v) H` of README §3.1
  and the comodule equivalence of §3.2: the pins have no cocycle twist `A^γ` of a bialgebra
  (NonsymmetricTannakaReconstruction §4.2).
* The liftings of README §§4.1–4.3: the pins have no Nichols algebra or quantum linear space
  (CoalgebraFiltrationsAndChevalley §3.1, DiagonalNicholsAlgebrasAndPointedGeneration §4.1), so no
  presented Hopf algebra on which to state the lifting presentation.
-/

namespace TauCetiRoadmap.CoalgebraProjectionCocycleDeformations

open TensorProduct

universe u v w

variable (k : Type u) [Field k]
variable (H : Type v) [Ring H] [HopfAlgebra k H]
variable (A : Type w) [Ring A] [Bialgebra k A]

/-- README §1.1; [ABM, Definition 2.9]. The projection is a coalgebra map, with no
multiplicativity field. -/
structure SplittingDatum (k : Type u) [Field k]
    (H : Type v) [Ring H] [HopfAlgebra k H]
    (A : Type w) [Ring A] [Bialgebra k A] where
  inclusion : H →ₐc[k] A
  projection : A →ₗc[k] H
  retract : ∀ h, projection (inclusion h) = h
  bilinear : ∀ h a h',
    projection (inclusion h * a * inclusion h') = h * projection a * h'

variable {k H A}

/-- README §1.2: the right `π`-coinvariants `{a | (id ⊗ π) Δ a = a ⊗ 1}`. -/
def coinvariants (d : SplittingDatum k H A) : Submodule k A :=
  LinearMap.eqLocus
    (LinearMap.lTensor A (d.projection : A →ₗ[k] H) ∘ₗ Coalgebra.comul)
    ((TensorProduct.mk k A H).flip 1)

/-- README §1.2: the linear map `R ⊗ H → A`, `r ⊗ h ↦ r σ(h)`. -/
noncomputable def mulInclusion (d : SplittingDatum k H A) : coinvariants d ⊗[k] H →ₗ[k] A :=
  TensorProduct.lift
    (((LinearMap.mul k A).compl₂ (d.inclusion : H →ₗ[k] A)) ∘ₗ (coinvariants d).subtype)

/-- README §1.2, the linear core of the generalized projection theorem: `r ⊗ h ↦ r σ(h)` is a
linear isomorphism from the coinvariants tensor `H` onto `A`, with inverse `a ↦ τ(a₁) ⊗ π(a₂)`.
[ABM, §2.2.3]. -/
theorem bijective_coinvariants_mulInclusion (d : SplittingDatum k H A) :
    Function.Bijective (mulInclusion d) := sorry

/-- README §2.1; H-bilinearity of a scalar map on `A ⊗ A`:
`γ(σ(h) a, b σ(h')) = ε(h) γ(a, b) ε(h')`. -/
def IsHBilinear (d : SplittingDatum k H A) (γ : A ⊗[k] A →ₗ[k] k) : Prop :=
  ∀ h a b h', γ ((d.inclusion h * a) ⊗ₜ (b * d.inclusion h')) =
    Coalgebra.counit h * γ (a ⊗ₜ b) * Coalgebra.counit h'

/-- README §2.1; H-balancedness, a separate condition on arbitrary maps:
`γ(a σ(h), b) = γ(a, σ(h) b)`. -/
def IsHBalanced (d : SplittingDatum k H A) (γ : A ⊗[k] A →ₗ[k] k) : Prop :=
  ∀ a h b, γ ((a * d.inclusion h) ⊗ₜ b) = γ (a ⊗ₜ (d.inclusion h * b))

variable (A) in
/-- README, Conventions; [ABM, (21)–(22)]: a normalized convolution-invertible 2-cocycle,
`γ(y₁, z₁) γ(x, y₂ z₂) = γ(x₁, y₁) γ(x₂ y₂, z)` and `γ(x, 1) = γ(1, x) = ε(x)`. The cocycle
identity is the equality `(ε ⊗ γ) * γ (id ⊗ m) = (γ ⊗ ε) * γ (m ⊗ id)` in the convolution algebra
of `A ⊗ A ⊗ A`. -/
structure IsTwoCocycle (γ : A ⊗[k] A →ₗ[k] k) : Prop where
  isUnit : IsUnit (WithConv.toConv γ)
  one_left : ∀ x, γ (1 ⊗ₜ x) = Coalgebra.counit x
  one_right : ∀ x, γ (x ⊗ₜ 1) = Coalgebra.counit x
  cocycle :
    WithConv.toConv ((TensorProduct.lid k k : k ⊗[k] k →ₗ[k] k) ∘ₗ
        TensorProduct.map (Coalgebra.counit : A →ₗ[k] k) γ) *
      WithConv.toConv (γ ∘ₗ LinearMap.lTensor A (LinearMap.mul' k A)) =
    WithConv.toConv ((TensorProduct.lid k k : k ⊗[k] k →ₗ[k] k) ∘ₗ
        TensorProduct.map γ (Coalgebra.counit : A →ₗ[k] k) ∘ₗ
        (TensorProduct.assoc k A A A).symm.toLinearMap) *
      WithConv.toConv (γ ∘ₗ LinearMap.rTensor A (LinearMap.mul' k A) ∘ₗ
        (TensorProduct.assoc k A A A).symm.toLinearMap)

/-- README §2.2, first claim; [ABM, Lemma 4.5(i)]: an H-bilinear 2-cocycle is H-balanced. -/
theorem IsTwoCocycle.isHBalanced_of_isHBilinear (d : SplittingDatum k H A)
    {γ : A ⊗[k] A →ₗ[k] k} (hγ : IsTwoCocycle A γ) (hb : IsHBilinear d γ) :
    IsHBalanced d γ := sorry

/-- README §4.1; [ABM, (31)] in the corrected range `j < r`: at a primitive `r`-th root of unity
the Gaussian binomial `[r + j, j]_q` is `1`. At `j = r` the value is `2`. -/
theorem gaussianBinomial_add_self_eq_one {K : Type*} [Field K] {q : K} {r j : ℕ}
    (hq : IsPrimitiveRoot q r) (hj : j < r) :
    TauCeti.gaussianBinomial q (r + j) j = 1 := sorry

end TauCetiRoadmap.CoalgebraProjectionCocycleDeformations
