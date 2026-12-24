module

public import Mathlib.Geometry.Manifold.Immersion
public import Mathlib.Geometry.Manifold.Instances.Real
public import Mathlib.Geometry.Manifold.SmoothEmbedding
public import Mathlib.LinearAlgebra.QuadraticForm.Signature
public import Mathlib.Topology.VectorBundle.Riemannian
public import TauCeti.Geometry.Manifold.Morse.Index
public import TauCeti.Geometry.Symplectic.Lagrangian.Basic
public import TauCeti.Geometry.Symplectic.Lagrangian.Manifold
public import TauCeti.Geometry.Symplectic.Liouville.Completion
public import TauCeti.LinearAlgebra.BilinearForm.Lagrangian.Leray.Reduction

/-!
# Wrapped Fukaya categories and microlocal sheaves, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need.

Stated here:

* Layer 2, Weinstein manifolds (README §2.1): for a Weinstein manifold (`IsWeinstein`), the
  skeleton (`liouvilleSkeleton`, README §1.1) is the union of the stable sets of the zeros of the
  Liouville field (`IsWeinstein.skeleton_eq`); for a continuous metric each stable set is the image
  of an injective immersion of a Euclidean space of dimension the Morse index with isotropic
  tangent images (`IsWeinstein.exists_isotropic_immersion`); and, for every metric, when the
  cocores of the zeros of index `n` are properly embedded the union of the stable sets of lower
  index is closed (`IsWeinstein.isClosed_subcritical`).
* Layer 9, the inertia index of three Lagrangian subspaces (README §9.4, `inertiaIndex`): it is
  the signature of the Leray form when the first and third are transverse
  (`inertiaIndex_eq_signature_lerayForm`), and it is congruent mod `2` to `n` plus the dimensions
  of the three pairwise intersections (`inertiaIndex_modEq`). Applied in `T_p(T*M)`, the parity
  formula is the integrality of the microstalk shift of README §9.5.

Not statable at the pins:

* The conclusion of README §2.1 that the skeleton is mostly Lagrangian, as a predicate (README
  §1.5): the predicate quantifies over an auxiliary second-countable manifold of dimension `< n`
  with a smooth map into the ambient manifold, and over a Lagrangian submanifold of an open
  complement. The pins do not give a subset its induced manifold structure (their submanifold
  notions are embeddings of a separate manifold, or subset predicates without an induced
  structure), so the predicate would be an existential over a type with its charted-space and
  manifold instances, a model of smaller dimension, and a second such structure with an embedding
  into the complement: a long ad hoc encoding, which this file does not write. Its substantive
  part, the closedness of the subcritical union and the isotropic parametrizations, is stated.
* The microstalk statements of README §9.5 (the microstalk of a sheaf at a point of the zero section,
  computed with a positive definite quadratic test function, is its stalk) and everything built on
  microsupport (README §§9.1–9.3, Layer 10): they need the unbounded derived category of sheaves of
  `k`-modules on a manifold with derived direct images and sections with supports, which the pinned
  libraries do not have (README Conventions, item 6, takes it from EnhancedDerivedSheaves E1.3).
  Tau Ceti's `TauCeti/Topology/Sheaves/SupportedCohomology/` has sections with supports and their
  `Ext` groups (`CategoryTheory.Sheaf.supportedSubmodule`, `CategoryTheory.Sheaf.supportedModuleH`)
  for a single sheaf of modules on a topological space, but not `RΓ_Z` on unbounded complexes of
  sheaves; README §9.1 states the agreement for a single sheaf placed in degree `0`.
* The Floer-theoretic layers (README Layers 3–8) are definitions over cited constructions; their
  carriers (Liouville sectors, stops, moduli of holomorphic discs with boundary on noncompact
  Lagrangians, wrapped Floer cohomology) are not at the pins, and the roadmap proves no research
  theorem about them.
-/

public section

open Bundle Filter Module Set Topology
open scoped Manifold ContDiff

namespace TauCetiRoadmap.WrappedFukayaCategoriesDictionary

open TauCeti

/-! ## Layer 1: Liouville geometry at infinity -/

section Skeleton

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M]

/-- The **skeleton** of a vector field `Z`: the points whose forward trajectory under the flow of
`Z` stays in some compact set. For the Liouville field of a Liouville manifold this is the skeleton
`𝔠_X = ⋂_{t > 0} φ_{−t}(X₀)` of any Liouville domain `X₀` with completion `X` (README §1.1; HS26
§2.3). -/
def liouvilleSkeleton (Z : (x : M) → TangentSpace I x) : Set M :=
  {x | ∃ K : Set M, IsCompact K ∧ ∀ t : ℝ, 0 ≤ t → flowOf Z t x ∈ K}

end Skeleton

/-! ## Layer 2: Weinstein structures -/

section Weinstein

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M]
  [IsManifold I ∞ M]

/-- `(M, σ = dα)` with vector field `Z` and function `φ` is a **Weinstein manifold** for the
Riemannian metric of the `RiemannianBundle` instance (README §2.1; HS26 §2.3): `M` is the
completion of a compact Liouville domain of `(σ, α)`, `Z` is the Liouville field (`ι_Z σ = α`),
`φ` is a proper Morse function, bounded below, with finitely many critical points, and `Z` is
gradient-like for `φ`: `dφ(Z) ≥ δ(|Z|² + |dφ|²)` for some `δ > 0`, with `|dφ|` the dual norm. -/
structure IsWeinstein [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    (σ : SmoothTwoForm I M) (α : SmoothForm I M ℝ 1) (Z : (x : M) → TangentSpace I x)
    (φ : M → ℝ) : Prop where
  /-- `M` is the completion of some compact Liouville domain. -/
  isLiouvilleManifold : ∃ W : Set M, IsLiouvilleCompletion σ α W
  /-- `Z` is the Liouville field of `α`. -/
  interior_eq : RoughForm.interior Z σ.val = α.val
  /-- `φ` is a Morse function. -/
  isMorse : IsMorse I φ
  /-- `φ` is proper. -/
  isProperMap : IsProperMap φ
  /-- `φ` is bounded below. -/
  bddBelow : BddBelow (range φ)
  /-- `φ` has finitely many critical points. -/
  finite_critical : {x | mvfderiv I φ x = 0}.Finite
  /-- `Z` is gradient-like for `φ`. -/
  gradientLike : ∃ δ : ℝ, 0 < δ ∧ ∀ x,
    δ * (‖Z x‖ ^ 2 + ‖mvfderiv I φ x‖ ^ 2) ≤ mvfderiv I φ x (Z x)

/-- **The skeleton of a Weinstein manifold is the union of the stable sets of the zeros of its
Liouville field** (README §2.1; HS26 §2.3): a point's forward trajectory stays in a
compact set exactly when it converges to a zero of `Z`. No continuity of the metric is needed. -/
theorem IsWeinstein.skeleton_eq [T2Space M] [I.Boundaryless]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    {σ : SmoothTwoForm I M} {α : SmoothForm I M ℝ 1} {Z : (x : M) → TangentSpace I x}
    {φ : M → ℝ} (h : IsWeinstein σ α Z φ) :
    liouvilleSkeleton Z =
      ⋃ p ∈ {p : M | Z p = 0}, {x : M | Tendsto (fun t ↦ flowOf Z t x) atTop (𝓝 p)} := by
  sorry

/-- **The stable manifolds of a Weinstein manifold are isotropic** (README §2.1): for
a continuous metric, the stable set of a zero `p` of `Z` is the image of an injective immersion of
`ℝ^k`, `k` the Morse index of `φ` at `p`, whose tangent images are isotropic, and `k ≤ n` for
`dim M = 2n`. -/
theorem IsWeinstein.exists_isotropic_immersion [T2Space M] [I.Boundaryless]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M ↦ TangentSpace I x)]
    {σ : SmoothTwoForm I M} {α : SmoothForm I M ℝ 1} {Z : (x : M) → TangentSpace I x}
    {φ : M → ℝ} (h : IsWeinstein σ α Z φ) (hσ : σ.IsNondegenerate) {n : ℕ}
    (hn : finrank ℝ E = 2 * n) {p : M} (hp : Z p = 0) :
    manifoldMorseIndex I φ p ≤ n ∧
      ∃ f : EuclideanSpace ℝ (Fin (manifoldMorseIndex I φ p)) → M,
        Manifold.IsImmersion (𝓡 (manifoldMorseIndex I φ p)) I ∞ f ∧ Function.Injective f ∧
          range f = {x : M | Tendsto (fun t ↦ flowOf Z t x) atTop (𝓝 p)} ∧
          hσ.IsIsotropicMap (𝓡 (manifoldMorseIndex I φ p)) f := by
  sorry

/-- **The subcritical part of the skeleton is closed when the critical cocores are properly
embedded** (README §2.1; GPS24a §1.3): if the unstable set of every zero of `Z` of index `n`
(`dim M = 2n`) is the image of a proper smooth embedding of `ℝⁿ`, then the union of the stable sets
of the zeros of index `< n` is closed. No continuity of the metric is needed: every zero has index
at most `n` for every metric. -/
theorem IsWeinstein.isClosed_subcritical [T2Space M] [I.Boundaryless]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    {σ : SmoothTwoForm I M} {α : SmoothForm I M ℝ 1} {Z : (x : M) → TangentSpace I x}
    {φ : M → ℝ} (h : IsWeinstein σ α Z φ) {n : ℕ} (hn : finrank ℝ E = 2 * n)
    (hcocore : ∀ q : M, Z q = 0 → manifoldMorseIndex I φ q = n →
      ∃ g : EuclideanSpace ℝ (Fin n) → M, IsProperMap g ∧
        Manifold.IsSmoothEmbedding (𝓡 n) I ∞ g ∧
        range g = {x : M | Tendsto (fun t ↦ flowOf Z t x) atBot (𝓝 q)}) :
    IsClosed (⋃ p ∈ {p : M | Z p = 0 ∧ manifoldMorseIndex I φ p < n},
      {x : M | Tendsto (fun t ↦ flowOf Z t x) atTop (𝓝 p)}) := by
  sorry

end Weinstein

/-! ## Layer 9: Microsupport and microstalks -/

section Inertia

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- The quadratic form `q(x₁, x₂, x₃) = σ(x₁, x₂) + σ(x₂, x₃) + σ(x₃, x₁)` on `L₁ × L₂ × L₃`, the
diagonal of the bilinear form `((x₁, x₂, x₃), (y₁, y₂, y₃)) ↦ σ(x₁, y₂) + σ(x₂, y₃) + σ(x₃, y₁)`
(README §9.4; Gui23 (1.4.3)). -/
noncomputable def inertiaForm (σ : SymplecticForm V) (L₁ L₂ L₃ : Submodule ℝ V) :
    QuadraticForm ℝ (L₁ × L₂ × L₃) :=
  LinearMap.BilinMap.toQuadraticMap
    (σ.toBilinForm.compl₁₂ (L₁.subtype ∘ₗ LinearMap.fst ℝ L₁ (L₂ × L₃))
        (L₂.subtype ∘ₗ LinearMap.fst ℝ L₂ L₃ ∘ₗ LinearMap.snd ℝ L₁ (L₂ × L₃)) +
      σ.toBilinForm.compl₁₂
        (L₂.subtype ∘ₗ LinearMap.fst ℝ L₂ L₃ ∘ₗ LinearMap.snd ℝ L₁ (L₂ × L₃))
        (L₃.subtype ∘ₗ LinearMap.snd ℝ L₂ L₃ ∘ₗ LinearMap.snd ℝ L₁ (L₂ × L₃)) +
      σ.toBilinForm.compl₁₂
        (L₃.subtype ∘ₗ LinearMap.snd ℝ L₂ L₃ ∘ₗ LinearMap.snd ℝ L₁ (L₂ × L₃))
        (L₁.subtype ∘ₗ LinearMap.fst ℝ L₁ (L₂ × L₃)))

/-- The **inertia index** `τ(L₁, L₂, L₃)` of three subspaces of a symplectic vector space: the
signature `sigPos q − sigNeg q` of `inertiaForm` (README §9.4; Gui23 (1.4.3); KS90 §A.3). It is
used for Lagrangian `Lᵢ`. -/
noncomputable def inertiaIndex (σ : SymplecticForm V) (L₁ L₂ L₃ : Submodule ℝ V) : ℤ :=
  (sigPos (inertiaForm σ L₁ L₂ L₃) : ℤ) - sigNeg (inertiaForm σ L₁ L₂ L₃)

/-- **The inertia index is the signature of the Leray form** (README §9.4): for Lagrangian
subspaces `L₁, L₂, L₃` of a finite-dimensional real symplectic vector space (each equal to its
symplectic orthogonal, which is `SymplecticForm.IsLagrangian`), with `L₁` and `L₃` transverse,
`τ(L₁, L₂, L₃)` is the signature of Tau Ceti's Leray form of the triple. -/
theorem inertiaIndex_eq_signature_lerayForm [FiniteDimensional ℝ V] (σ : SymplecticForm V)
    {L₁ L₂ L₃ : Submodule ℝ V} (h₁ : σ.orthogonal L₁ = L₁) (h₂ : σ.orthogonal L₂ = L₂)
    (h₃ : σ.orthogonal L₃ = L₃) (h₁₃ : IsCompl L₁ L₃) :
    inertiaIndex σ L₁ L₂ L₃ =
      (sigPos (σ.toBilinForm.lerayForm σ.isRefl σ.nondegenerate h₁ h₂.ge h₃) : ℤ) -
        sigNeg (σ.toBilinForm.lerayForm σ.isRefl σ.nondegenerate h₁ h₂.ge h₃) := by
  sorry

/-- **Parity of the inertia index** (README §9.4; KS90 §A.3): for Lagrangian subspaces of a real
symplectic vector space of dimension `2n`,
`τ(L₁, L₂, L₃) ≡ n + dim(L₁ ∩ L₂) + dim(L₂ ∩ L₃) + dim(L₃ ∩ L₁) (mod 2)`. In `T_p(T*M)` with
`L₁` the fibre, `L₂` the tangent space of a Lagrangian `Λ` and `L₃` that of a graph transverse to
both, it makes the microstalk shift `½(τ + n − dim(L₁ ∩ L₂))` of README §9.5 an integer. -/
theorem inertiaIndex_modEq [FiniteDimensional ℝ V] (σ : SymplecticForm V) {n : ℕ}
    (hn : finrank ℝ V = 2 * n) {L₁ L₂ L₃ : Submodule ℝ V} (h₁ : σ.IsLagrangian L₁)
    (h₂ : σ.IsLagrangian L₂) (h₃ : σ.IsLagrangian L₃) :
    inertiaIndex σ L₁ L₂ L₃ ≡ n + finrank ℝ ↥(L₁ ⊓ L₂) + finrank ℝ ↥(L₂ ⊓ L₃) +
      finrank ℝ ↥(L₃ ⊓ L₁) [ZMOD 2] := by
  sorry

end Inertia

end TauCetiRoadmap.WrappedFukayaCategoriesDictionary
