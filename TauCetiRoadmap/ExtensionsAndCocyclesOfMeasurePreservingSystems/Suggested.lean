module

public import Mathlib
public import TauCeti.Dynamics.Ergodic.Action.Factor
public import TauCeti.Dynamics.Ergodic.Action.AEInvariants

/-!
# Extensions and cocycles of measure-preserving systems: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states some of the roadmap's
definitions and headline theorems against the pinned Mathlib and Tau Ceti, each theorem with
`sorry`. The definitions have real bodies. Every other target, with its API and its Checks, is
specified in `README.md` only.

A sub-σ-algebra argument is written before the ambient `MeasurableSpace` instance, as in
Mathlib's conditional expectation, so that the measure is read for the ambient σ-algebra.

Three forms differ from the README for the sake of a self-contained file.

* The Kronecker factor and the maximal compact extension are defined as the σ-algebras generated
  by the sets whose indicators are compact vectors, respectively lie in the closed span of the
  generalized eigenfunctions. README 1.1 and 2.3 prove that these collections of sets are already
  σ-algebras.
* Skew products are formed for strict cocycles, bundled as `StrictCocycle`, with the Haar
  probability measure of the compact group passed as a measure `m` with `IsHaarMeasure` and
  `IsProbabilityMeasure`.
* The Mackey group is stated through the invariant sets of the skew product of the reduced
  cocycle (README 2.2, items 1 and 3 together), which avoids restricting the codomain of a
  cocycle to a subgroup.
-/

@[expose] public section

namespace TauCetiRoadmap.ExtensionsAndCocyclesOfMeasurePreservingSystems

open MeasureTheory TauCeti

/-! ## Layer 0: factor σ-algebras, cocycles and skew products -/

section FactorAlgebra

/-- `𝓐 ≤ 𝓑 mod μ` (README Conventions): every `𝓐`-measurable set is almost everywhere equal to a
`𝓑`-measurable set. -/
def LEModNull {X : Type*} (𝓐 𝓑 : MeasurableSpace X) {mX : MeasurableSpace X} (μ : Measure X) :
    Prop :=
  ∀ s, MeasurableSet[𝓐] s → ∃ t, MeasurableSet[𝓑] t ∧ s =ᵐ[μ] t

/-- `𝓐 = 𝓑 mod μ` (README Conventions). -/
def EqModNull {X : Type*} (𝓐 𝓑 : MeasurableSpace X) {mX : MeasurableSpace X} (μ : Measure X) :
    Prop :=
  LEModNull 𝓐 𝓑 μ ∧ LEModNull 𝓑 𝓐 μ

/-- A factor σ-algebra of an action (README 0.1). -/
structure IsFactorAlgebra {X : Type*} (Γ : Type*) [SMul Γ X] (𝓐 : MeasurableSpace X)
    {mX : MeasurableSpace X} (μ : Measure X) : Prop where
  /-- A factor σ-algebra consists of measurable sets. -/
  le : 𝓐 ≤ mX
  /-- A factor σ-algebra is invariant modulo null sets. -/
  preimage_smul : ∀ (g : Γ) (s : Set X), MeasurableSet[𝓐] s →
    ∃ t, MeasurableSet[𝓐] t ∧ (g • ·) ⁻¹' s =ᵐ[μ] t

/-- The invariant σ-algebra is a factor σ-algebra (README 0.1). -/
theorem isFactorAlgebra_aeSMulInvariants {X : Type*} [MeasurableSpace X] (Γ : Type*) [SMul Γ X]
    (μ : Measure X) : IsFactorAlgebra Γ (aeSMulInvariants Γ μ) μ :=
  sorry

/-- **Realization of a factor σ-algebra** (README 0.1). -/
theorem exists_factorMap_comap_eq {X : Type*} {𝓐 : MeasurableSpace X} [MeasurableSpace X]
    {Γ : Type*} [Group Γ] [Countable Γ] [MulAction Γ X]
    [StandardBorelSpace X] [MeasurableConstSMul Γ X] (μ : Measure X) [IsProbabilityMeasure μ]
    [SMulInvariantMeasure Γ X μ] (h : IsFactorAlgebra Γ 𝓐 μ) :
    ∃ (Y : Type) (_ : MeasurableSpace Y) (_ : StandardBorelSpace Y) (_ : MulAction Γ Y)
      (_ : MeasurableConstSMul Γ Y) (ν : Measure Y) (π : X → Y),
      IsProbabilityMeasure ν ∧ IsFactorMapSMul Γ π μ ν ∧
        EqModNull (MeasurableSpace.comap π inferInstance) 𝓐 μ :=
  sorry

end FactorAlgebra

section Cocycle

variable {Γ : Type*} [Group Γ] {X : Type*} [MeasurableSpace X] [MulAction Γ X]
  {K : Type*} [Group K] [MeasurableSpace K]

/-- A measurable cocycle with values in `K` (README 0.3), with the convention
`α (g * h) x = α g (h • x) * α h x`. -/
structure IsCocycle (Γ : Type*) [Group Γ] [MulAction Γ X] (μ : Measure X) (α : Γ → X → K) :
    Prop where
  /-- Each `α g` is measurable. -/
  measurable : ∀ g, Measurable (α g)
  /-- The cocycle identity, almost everywhere. -/
  map_mul : ∀ g h, ∀ᵐ x ∂μ, α (g * h) x = α g (h • x) * α h x

/-- Two cocycles are cohomologous (README 0.3). -/
def IsCohomologous (Γ : Type*) [Group Γ] [MulAction Γ X] (μ : Measure X) (α β : Γ → X → K) :
    Prop :=
  ∃ φ : X → K, Measurable φ ∧ ∀ g, ∀ᵐ x ∂μ, β g x = φ (g • x) * α g x * (φ x)⁻¹

/-- A coboundary (README 0.3). -/
def IsCoboundary (Γ : Type*) [Group Γ] [MulAction Γ X] (μ : Measure X) (α : Γ → X → K) : Prop :=
  ∃ φ : X → K, Measurable φ ∧ ∀ g, ∀ᵐ x ∂μ, α g x = φ (g • x) * (φ x)⁻¹

/-- A quasi-coboundary (README 0.3): a cocycle cohomologous to a homomorphism. -/
def IsQuasiCoboundary (Γ : Type*) [Group Γ] [MulAction Γ X] (μ : Measure X) (α : Γ → X → K) :
    Prop :=
  ∃ c : Γ →* K, IsCohomologous Γ μ (fun g _ => c g) α

variable (Γ X K) in
/-- A strict cocycle (README 0.3): the cocycle identity holds at every point. -/
structure StrictCocycle where
  /-- The underlying map. -/
  toFun : Γ → X → K
  /-- The cocycle identity at every point. -/
  map_mul' : ∀ g h x, toFun (g * h) x = toFun g (h • x) * toFun h x

instance : CoeFun (StrictCocycle Γ X K) fun _ => Γ → X → K := ⟨StrictCocycle.toFun⟩

omit [MeasurableSpace X] [MeasurableSpace K] in
theorem StrictCocycle.map_mul (α : StrictCocycle Γ X K) (g h : Γ) (x : X) :
    α (g * h) x = α g (h • x) * α h x :=
  α.map_mul' g h x

omit [MeasurableSpace X] [MeasurableSpace K] in
theorem StrictCocycle.map_one (α : StrictCocycle Γ X K) (x : X) : α 1 x = 1 := by
  have h := α.map_mul 1 1 x
  simpa using h

/-- **Strictification** (README 0.3). -/
theorem IsCocycle.exists_strict [Countable Γ] [MeasurableConstSMul Γ X] {μ : Measure X}
    [SMulInvariantMeasure Γ X μ] {α : Γ → X → K} (h : IsCocycle Γ μ α) :
    ∃ β : StrictCocycle Γ X K, (∀ g, Measurable (β g)) ∧ ∀ g, β g =ᵐ[μ] α g :=
  sorry

/-- The skew product `X ×_α K` (README 0.4), as a type synonym of `X × K`. -/
def SkewProduct (_α : StrictCocycle Γ X K) : Type _ := X × K

instance (α : StrictCocycle Γ X K) : MeasurableSpace (SkewProduct α) :=
  inferInstanceAs (MeasurableSpace (X × K))

/-- The points of a skew product are pairs. -/
def SkewProduct.toProd {α : StrictCocycle Γ X K} (p : SkewProduct α) : X × K := p

/-- The skew product action `g • (x, k) = (g • x, α g x * k)` (README 0.4). -/
instance (α : StrictCocycle Γ X K) : MulAction Γ (SkewProduct α) where
  smul g p := ((g • p.toProd.1, α g p.toProd.1 * p.toProd.2) : X × K)
  one_smul p := by
    change ((1 : Γ) • p.toProd.1, α 1 p.toProd.1 * p.toProd.2) = p.toProd
    rw [α.map_one, one_mul, one_smul]
  mul_smul g h p := by
    change ((g * h) • p.toProd.1, α (g * h) p.toProd.1 * p.toProd.2) =
      (g • h • p.toProd.1, α g (h • p.toProd.1) * (α h p.toProd.1 * p.toProd.2))
    rw [α.map_mul, mul_assoc, mul_smul]

/-- The measure `μ.prod m` on the skew product (README 0.4); `m` is the Haar probability measure
of `K`. -/
noncomputable def skewMeasure (α : StrictCocycle Γ X K) (μ : Measure X) (m : Measure K) :
    Measure (SkewProduct α) :=
  (μ.prod m : Measure (X × K))

end Cocycle

/-! ## Layer 1: the Kronecker factor -/

section Kronecker

variable {X : Type*} [MeasurableSpace X]

/-- A compact vector (README 1.1): a square-integrable function whose orbit in `L²` is totally
bounded. -/
def IsCompactVector (Γ : Type*) [SMul Γ X] (μ : Measure X) (f : X → ℂ) : Prop :=
  MemLp f 2 μ ∧ TotallyBounded {F : Lp ℂ 2 μ | ∃ g : Γ, ⇑F =ᵐ[μ] fun x => f (g • x)}

/-- The Kronecker factor (README 1.1). -/
@[instance_reducible]
def kroneckerFactor (Γ : Type*) [SMul Γ X] (μ : Measure X) : MeasurableSpace X :=
  MeasurableSpace.generateFrom
    {s | MeasurableSet s ∧ IsCompactVector Γ μ (s.indicator fun _ => 1)}

/-- The sets with compact indicator already form a σ-algebra (README 1.1). -/
theorem measurableSet_kroneckerFactor_iff {Γ : Type*} [Group Γ] [MulAction Γ X]
    [MeasurableConstSMul Γ X] (μ : Measure X) [IsProbabilityMeasure μ]
    [SMulInvariantMeasure Γ X μ] (s : Set X) :
    MeasurableSet[kroneckerFactor Γ μ] s ↔
      MeasurableSet s ∧ IsCompactVector Γ μ (s.indicator fun _ => 1) :=
  sorry

/-- The Kronecker factor is a factor σ-algebra (README 1.1). -/
theorem isFactorAlgebra_kroneckerFactor {Γ : Type*} [Group Γ] [MulAction Γ X]
    [MeasurableConstSMul Γ X] (μ : Measure X) [IsProbabilityMeasure μ]
    [SMulInvariantMeasure Γ X μ] :
    IsFactorAlgebra Γ (kroneckerFactor Γ μ) μ :=
  sorry

/-- **The Kronecker factor of an ergodic action of a commutative group is a rotation**
(README 1.3). -/
theorem exists_abelian_rotation_of_compact {Γ : Type*} [CommGroup Γ] [Countable Γ]
    [MulAction Γ X] [StandardBorelSpace X] [MeasurableConstSMul Γ X] (μ : Measure X)
    [IsProbabilityMeasure μ] [ErgodicSMul Γ X μ] :
    ∃ (Z : Type) (_ : CommGroup Z) (_ : TopologicalSpace Z) (_ : IsTopologicalGroup Z)
      (_ : CompactSpace Z) (_ : T2Space Z) (_ : SecondCountableTopology Z)
      (_ : MeasurableSpace Z) (_ : BorelSpace Z) (m : Measure Z) (c : Γ →* Z) (π : X → Z),
      m.IsHaarMeasure ∧ IsProbabilityMeasure m ∧ DenseRange c ∧ MeasurePreserving π μ m ∧
        (∀ g : Γ, ∀ᵐ x ∂μ, π (g • x) = c g * π x) ∧
        EqModNull (MeasurableSpace.comap π inferInstance) (kroneckerFactor Γ μ) μ :=
  sorry

/-- **Invariant sets of a product** (README 1.4). -/
theorem aeSMulInvariants_prod_le {Γ : Type*} [Group Γ] [Countable Γ] [MulAction Γ X]
    [MeasurableConstSMul Γ X] (μ : Measure X) [IsProbabilityMeasure μ]
    [SMulInvariantMeasure Γ X μ] {Y : Type*} [MeasurableSpace Y] [MulAction Γ Y]
    [MeasurableConstSMul Γ Y] (ν : Measure Y) [IsProbabilityMeasure ν]
    [SMulInvariantMeasure Γ Y ν] :
    LEModNull (aeSMulInvariants Γ (μ.prod ν))
      ((kroneckerFactor Γ μ).prod (kroneckerFactor Γ ν)) (μ.prod ν) :=
  sorry

end Kronecker

/-! ## Layer 2: compact extensions -/

section Compact

/-- A closed `Γ`-invariant `𝓨`-module of finite rank in `L²(μ)` (README 2.1). -/
structure IsInvariantFiniteRankModule {X : Type*} (Γ : Type*) [SMul Γ X] (𝓨 : MeasurableSpace X)
    {mX : MeasurableSpace X} (μ : Measure X) (M : Submodule ℂ (Lp ℂ 2 μ)) : Prop where
  /-- The module is closed. -/
  isClosed : IsClosed (M : Set (Lp ℂ 2 μ))
  /-- The module is invariant under the action. -/
  smul_mem : ∀ (g : Γ), ∀ F ∈ M, ∀ F' : Lp ℂ 2 μ, (⇑F' =ᵐ[μ] fun x => F (g • x)) → F' ∈ M
  /-- The module is stable under multiplication by bounded `𝓨`-measurable functions. -/
  mul_mem : ∀ a : X → ℂ, Measurable[𝓨] a → (∃ C : ℝ, ∀ x, ‖a x‖ ≤ C) →
    ∀ F ∈ M, ∀ F' : Lp ℂ 2 μ, (⇑F' =ᵐ[μ] fun x => a x * F x) → F' ∈ M
  /-- The module has finite rank. -/
  finite_rank : ∃ (r : ℕ) (f : Fin r → Lp ℂ 2 μ), (∀ i, f i ∈ M) ∧
    (M : Set (Lp ℂ 2 μ)) ⊆ closure {F | ∃ a : Fin r → X → ℂ, (∀ i, Measurable[𝓨] (a i)) ∧
      (∃ C : ℝ, ∀ i x, ‖a i x‖ ≤ C) ∧ ⇑F =ᵐ[μ] fun x => ∑ i, a i x * f i x}

/-- The closed span of the generalized eigenfunctions over `𝓨` (README 2.1). -/
noncomputable def generalizedEigenspace {X : Type*} (Γ : Type*) [SMul Γ X]
    (𝓨 : MeasurableSpace X) {mX : MeasurableSpace X} (μ : Measure X) :
    Submodule ℂ (Lp ℂ 2 μ) :=
  (⨆ M ∈ {M | IsInvariantFiniteRankModule Γ 𝓨 μ M}, M).topologicalClosure

/-- `X` is a compact extension of the factor σ-algebra `𝓨` (README 2.1). -/
def IsCompactOver {X : Type*} (Γ : Type*) [SMul Γ X] (𝓨 : MeasurableSpace X)
    {mX : MeasurableSpace X} (μ : Measure X) : Prop :=
  generalizedEigenspace Γ 𝓨 μ = ⊤

/-- The maximal compact extension of `𝓨` in `X` (README 2.4). -/
@[instance_reducible]
def relKroneckerFactor {X : Type*} (Γ : Type*) [SMul Γ X] (𝓨 : MeasurableSpace X)
    {mX : MeasurableSpace X} (μ : Measure X) : MeasurableSpace X :=
  MeasurableSpace.generateFrom
    {s | MeasurableSet[mX] s ∧
      ∃ F ∈ generalizedEigenspace Γ 𝓨 μ, ⇑F =ᵐ[μ] s.indicator fun _ => 1}

/-- Over the trivial σ-algebra the maximal compact extension is the Kronecker factor
(README 2.4). -/
theorem relKroneckerFactor_bot {X : Type*} [MeasurableSpace X] {Γ : Type*} [Group Γ]
    [MulAction Γ X] [MeasurableConstSMul Γ X]
    (μ : Measure X) [IsProbabilityMeasure μ] [SMulInvariantMeasure Γ X μ] :
    EqModNull (relKroneckerFactor Γ ⊥ μ) (kroneckerFactor Γ μ) μ :=
  sorry

/-- The maximal compact extension is a factor σ-algebra containing the base (README 2.4). -/
theorem isFactorAlgebra_relKroneckerFactor {X : Type*} {𝓨 : MeasurableSpace X}
    [MeasurableSpace X] {Γ : Type*} [Group Γ] [Countable Γ] [MulAction Γ X]
    [StandardBorelSpace X] [MeasurableConstSMul Γ X] (μ : Measure X) [IsProbabilityMeasure μ]
    [ErgodicSMul Γ X μ] (h𝓨 : IsFactorAlgebra Γ 𝓨 μ) :
    IsFactorAlgebra Γ (relKroneckerFactor Γ 𝓨 μ) μ ∧ LEModNull 𝓨 (relKroneckerFactor Γ 𝓨 μ) μ :=
  sorry

end Compact

/-! ## Layers 2 and 3: the Mackey group, abelian extensions and coboundaries -/

section GroupExtension

variable {Γ : Type*} [Group Γ] [Countable Γ] {Y : Type*} [MeasurableSpace Y]
  [StandardBorelSpace Y] [MulAction Γ Y] [MeasurableConstSMul Γ Y]

/-- **Mackey's theorem** (README 2.2, items 1 and 3): a cocycle over an ergodic system with
values in a compact group is cohomologous to a cocycle with values in a closed subgroup `M`
such that the invariant sets of the skew product are the sets `Y × B` with `B` a union of right
cosets of `M`. -/
theorem exists_mackeyGroup {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K]
    [CompactSpace K] [T2Space K] [SecondCountableTopology K] [MeasurableSpace K] [BorelSpace K]
    (ν : Measure Y) [IsProbabilityMeasure ν] [ErgodicSMul Γ Y ν]
    (m : Measure K) [m.IsHaarMeasure] [IsProbabilityMeasure m]
    (α : StrictCocycle Γ Y K) (hα : ∀ g, Measurable (α g)) :
    ∃ (M : Subgroup K) (β : StrictCocycle Γ Y K), IsClosed (M : Set K) ∧
      (∀ g, Measurable (β g)) ∧ IsCohomologous Γ ν α β ∧ (∀ g y, β g y ∈ M) ∧
      ∀ s : Set (SkewProduct β), MeasurableSet s →
        (∀ g : Γ, (g • ·) ⁻¹' s =ᵐ[skewMeasure β ν m] s) →
        ∃ B : Set K, MeasurableSet B ∧ (∀ u ∈ M, ∀ k, u * k ∈ B ↔ k ∈ B) ∧
          s =ᵐ[skewMeasure β ν m] {p : SkewProduct β | p.toProd.2 ∈ B} :=
  sorry

variable {K : Type*} [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K]
  [CompactSpace K] [T2Space K] [SecondCountableTopology K] [MeasurableSpace K] [BorelSpace K]

/-- **Ergodicity of an extension by a compact abelian group** (README 3.1). -/
theorem ergodicSMul_skewProduct_iff_forall_character (ν : Measure Y) [IsProbabilityMeasure ν]
    [ErgodicSMul Γ Y ν] (m : Measure K) [m.IsHaarMeasure]
    [IsProbabilityMeasure m] (α : StrictCocycle Γ Y K) (hα : ∀ g, Measurable (α g)) :
    ErgodicSMul Γ (SkewProduct α) (skewMeasure α ν m) ↔
      ∀ χ : ContinuousMonoidHom K Circle, IsCoboundary Γ ν (fun g y => χ (α g y)) → χ = 1 :=
  sorry

/-- **The Moore–Schmidt theorem** (README 3.2): a cocycle with values in a compact metrizable
abelian group is a coboundary if and only if its composite with every character is. No
ergodicity is assumed. -/
theorem isCoboundary_iff_forall_character (ν : Measure Y) [IsProbabilityMeasure ν]
    [SMulInvariantMeasure Γ Y ν] {α : Γ → Y → K} (hα : IsCocycle Γ ν α) :
    IsCoboundary Γ ν α ↔
      ∀ χ : ContinuousMonoidHom K Circle, IsCoboundary Γ ν (fun g y => χ (α g y)) :=
  sorry

end GroupExtension

/-! ## Layer 4: the distal tower -/

section Distal

/-- The distal tower over a factor σ-algebra (README 4.1). -/
@[instance_reducible]
noncomputable def distalTower {X : Type*} (Γ : Type*) [SMul Γ X] (𝓨 : MeasurableSpace X)
    {mX : MeasurableSpace X} (μ : Measure X) (ξ : Ordinal) : MeasurableSpace X :=
  Ordinal.limitRecOn ξ 𝓨 (fun _ ih => relKroneckerFactor Γ ih μ)
    (fun o _ ih => ⨆ (a : Ordinal) (h : a < o), ih a h)

/-- **The distal tower stabilizes at a countable ordinal** (README 4.1). -/
theorem exists_distalTower_succ_eq {X : Type*} {𝓨 : MeasurableSpace X} [MeasurableSpace X]
    {Γ : Type*} [Group Γ] [Countable Γ] [MulAction Γ X]
    [StandardBorelSpace X] [MeasurableConstSMul Γ X] (μ : Measure X) [IsProbabilityMeasure μ]
    [ErgodicSMul Γ X μ] (h𝓨 : IsFactorAlgebra Γ 𝓨 μ) :
    ∃ η : Ordinal, η.card ≤ Cardinal.aleph0 ∧
      EqModNull (distalTower Γ 𝓨 μ (η + 1)) (distalTower Γ 𝓨 μ η) μ :=
  sorry

end Distal

end TauCetiRoadmap.ExtensionsAndCocyclesOfMeasurePreservingSystems
