import Mathlib
import TauCeti.AlgebraicTopology.Singular.MinimalGenus
import TauCeti.AlgebraicTopology.Cohomology.Kronecker
import TauCeti.Geometry.Manifold.Foliation.EulerClass
import TauCeti.Geometry.Manifold.Irreducible
import TauCeti.LowDimTopology.DehnSurgery.ZeroSurgeryGenus
import TauCeti.Topology.MappingTorus.Basic

/-!
# Sutured manifolds and taut foliations: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, which is definitive. This file
suggests forms for some of its definitions and headline theorems against the pinned Mathlib and
Tau Ceti, each theorem with `sorry`. It is not a checklist of the roadmap's targets: the relative
Thurston norm on `H₂(M, ∂M)`, sutured manifolds, decompositions and hierarchies, finite-depth
foliations, normal surfaces and branched surfaces are specified in the README only, since their
carriers (relative fundamental classes of surfaces with boundary, manifolds with corners along the
sutures) are themselves targets of the roadmap's first layers.

What is stated here is the closed case, on Tau Ceti's carriers. The Thurston norm of a class of
`H₂(M; ℤ)`, for a closed orientable `3`-manifold `M`, is the least `χ₋` of an embedded, possibly
disconnected, oriented closed surface representing it. That norm is GeometricTopologyPartII's
(§11.1, open pull request 3784), and it is prototyped here only to state this roadmap's theorems.
They are: Gabai's theorem that a norm-minimizing surface is a union of leaves of a taut foliation,
Gabai's equality of the singular and embedded norms, and the proofs of the two pinned propositions
`TauCeti.GabaiZeroSurgeryGenusTheorem` and `TauCeti.YazdiEulerClassOneTheorem`.
-/

noncomputable section

open Set Topology CategoryTheory
open scoped Manifold ContDiff

namespace TauCetiRoadmap.SuturedManifoldsAndTautFoliations

open TauCeti

/-! ## Embedded and singular representatives -/

/-- An **embedded representative** of a class `c ∈ H₂(Y; ℤ)` (GeometricTopologyPartII §11.1;
GeometricTopology §5.4.1): finitely many closed connected
oriented topological surfaces, embedded in `Y` with pairwise disjoint images, the sum of whose
image fundamental classes is `c`. Components may be spheres or tori; they contribute nothing to
`χ₋`. The empty family represents `0`. -/
structure EmbeddedRepresentative {Y : Type} [TopologicalSpace Y] (c : secondHomology Y) where
  /-- The number of components. -/
  n : ℕ
  /-- The components. -/
  carrier : Fin n → Type
  [topologicalSpace : ∀ i, TopologicalSpace (carrier i)]
  [t2Space : ∀ i, T2Space (carrier i)]
  [chartedSpace : ∀ i, ChartedSpace (EuclideanSpace ℝ (Fin 2)) (carrier i)]
  [compactSpace : ∀ i, CompactSpace (carrier i)]
  [connectedSpace : ∀ i, ConnectedSpace (carrier i)]
  [finiteCWType : ∀ i, FiniteCWType (carrier i)]
  /-- The orientation of each component. -/
  orientation : ∀ i, HomologicalOrientation (carrier i) (EuclideanSpace ℝ (Fin 2)) 2
  /-- The embedding of each component. -/
  toFun : ∀ i, C(carrier i, Y)
  isEmbedding : ∀ i, IsEmbedding (toFun i)
  pairwise_disjoint : Pairwise fun i j ↦ Disjoint (range (toFun i)) (range (toFun j))
  sum_mapFundamentalClass :
    ∑ i, (orientation i).mapFundamentalClass finrank_euclideanSpace_fin (toFun i) = c

namespace EmbeddedRepresentative

attribute [instance] topologicalSpace t2Space chartedSpace compactSpace connectedSpace
  finiteCWType

variable {Y : Type} [TopologicalSpace Y] {c : secondHomology Y}

/-- `χ₋` of an embedded representative: `Σᵢ max(−χ(Sᵢ), 0)` over its components. -/
def chiMinus (R : EmbeddedRepresentative c) : ℕ :=
  ∑ i, (-eulerChar (R.carrier i)).toNat

end EmbeddedRepresentative

/-- A **singular representative** of `c ∈ H₂(Y; ℤ)` (§7.1): finitely many closed connected
oriented surfaces with arbitrary continuous maps to `Y`, the sum of whose image fundamental classes
is `c`. -/
structure SingularRepresentative {Y : Type} [TopologicalSpace Y] (c : secondHomology Y) where
  /-- The number of components. -/
  n : ℕ
  /-- The components. -/
  carrier : Fin n → Type
  [topologicalSpace : ∀ i, TopologicalSpace (carrier i)]
  [t2Space : ∀ i, T2Space (carrier i)]
  [chartedSpace : ∀ i, ChartedSpace (EuclideanSpace ℝ (Fin 2)) (carrier i)]
  [compactSpace : ∀ i, CompactSpace (carrier i)]
  [connectedSpace : ∀ i, ConnectedSpace (carrier i)]
  [finiteCWType : ∀ i, FiniteCWType (carrier i)]
  /-- The orientation of each component. -/
  orientation : ∀ i, HomologicalOrientation (carrier i) (EuclideanSpace ℝ (Fin 2)) 2
  /-- The map of each component. -/
  toFun : ∀ i, C(carrier i, Y)
  sum_mapFundamentalClass :
    ∑ i, (orientation i).mapFundamentalClass finrank_euclideanSpace_fin (toFun i) = c

namespace SingularRepresentative

attribute [instance] topologicalSpace t2Space chartedSpace compactSpace connectedSpace
  finiteCWType

variable {Y : Type} [TopologicalSpace Y] {c : secondHomology Y}

/-- `χ₋` of a singular representative: `Σᵢ max(−χ(Sᵢ), 0)` over its components. -/
def chiMinus (R : SingularRepresentative c) : ℕ :=
  ∑ i, (-eulerChar (R.carrier i)).toNat

end SingularRepresentative

/-! ## The Thurston norm of a closed `3`-manifold

The Thurston norm, its homogeneity and triangle inequality, its polyhedral unit ball and Thurston's
Euler class inequality are owned by GeometricTopologyPartII §§11.1–11.3 (pull request 3784 of
TauCetiProject/TauCetiRoadmap), which gives them no Lean form. `EmbeddedRepresentative`, its `χ₋`
and `thurstonNorm` are the closed case of that norm on Tau Ceti's carriers, stated here so that
the theorems of this roadmap can be stated; GeometricTopologyPartII's declarations, once written,
take their place. -/

/-- The **Thurston norm** of `c ∈ H₂(Y; ℤ)` (GeometricTopologyPartII §11.1, closed case): the least
`χ₋` of an embedded representative, `⊤` if there is none. On a closed orientable `3`-manifold it is
finite. -/
def thurstonNorm {Y : Type} [TopologicalSpace Y] (c : secondHomology Y) : ℕ∞ :=
  ⨅ R : EmbeddedRepresentative c, (R.chiMinus : ℕ∞)

section Closed

variable {M : Type} [TopologicalSpace M] [T2Space M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
  [ConnectedSpace M] [Orientable (𝓡 3) M]

/-! ## Layer 5: Gabai's construction -/

/-- §5.3, **Gabai's theorem**, closed form (Gabai, *Foliations and the topology of 3-manifolds*,
Theorem 5.5): on a closed orientable irreducible `3`-manifold, a smoothly embedded representative
of a nonzero class that realizes the Thurston norm of its class, whose components all have
negative Euler characteristic and no nonempty union of whose components is null-homologous, is a
union of leaves of a smooth taut codimension-one foliation. Smoothness of the embedding is needed:
a wildly embedded surface is a leaf of no foliation. Smoothness of the foliation uses that no
component is a torus. The norm in `hR` is over topological embeddings, which is at most the norm
over smooth ones, so `R` is norm-minimizing among smooth representatives too. -/
theorem exists_taut_foliation_of_norm_minimizing [IsManifold (𝓡 3) (∞ + 1) M]
    (hM : IsSphereBoundsBall M) {c : secondHomology M} (hc : c ≠ 0)
    (R : EmbeddedRepresentative c) [∀ i, IsManifold (𝓡 2) ∞ (R.carrier i)]
    (hsmooth : ∀ i, Manifold.IsSmoothEmbedding (𝓡 2) (𝓡 3) ∞ (R.toFun i))
    (hR : (R.chiMinus : ℕ∞) = thurstonNorm c) (hneg : ∀ i, eulerChar (R.carrier i) < 0)
    (hsub : ∀ T : Finset (Fin R.n), T.Nonempty →
      ∑ i ∈ T, (R.orientation i).mapFundamentalClass finrank_euclideanSpace_fin (R.toFun i) ≠
        0) :
    ∃ F : Foliation (𝓡 3) ∞ M 2, F.Taut ∧ ∀ i s, F.leaf (R.toFun i s) = range (R.toFun i) := by
  sorry

/-! ## Layer 7: consequences of the construction -/

/-- §7.1, **the singular norm equals the Thurston norm** (Gabai, *Foliations and the topology of
3-manifolds*, Corollary 6.18), in integral form: on a closed orientable `3`-manifold, if `n ≥ 1`
and a singular representative of `n c` has `χ₋ = k`, then `n x(c) ≤ k`. The reverse inequality is
trivial, an embedded representative being a singular one. -/
theorem nsmul_thurstonNorm_le_chiMinus {c : secondHomology M} {n : ℕ} (hn : 1 ≤ n)
    (R : SingularRepresentative (n • c)) :
    (n : ℕ∞) * thurstonNorm c ≤ R.chiMinus := by
  sorry

end Closed

/-- §7.5, **Gabai's theorem on the zero-surgery** (Gabai, *Foliations and the topology of
3-manifolds III*, Corollary 8.3, which is Corollary 5 of its introduction), the pinned
proposition: a generator of `H₂(S³₀(K); ℤ)` has minimal genus the Seifert genus of `K`. Property R
is its consequence (GeometricTopology §5.3's `property_R`). -/
theorem gabaiZeroSurgeryGenusTheorem : GabaiZeroSurgeryGenusTheorem := by
  sorry

/-! ## Layer 9: Yazdi's theorem -/

/-- §9.6, **Yazdi's theorem** (Yazdi, *On Thurston's Euler class one conjecture*, Main Theorem,
with Gabai–Yazdi, *The fully marked surface theorem*, Theorem 1.1), the pinned proposition. -/
theorem yazdiEulerClassOneTheorem : YazdiEulerClassOneTheorem := by
  sorry

end TauCetiRoadmap.SuturedManifoldsAndTautFoliations
