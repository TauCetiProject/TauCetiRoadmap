module

public import Mathlib
public import TauCeti.Topology.Homotopy.MappingCylinder

/-!
# Hilbert cube manifolds and the characterisation of the Hilbert cube: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, every theorem with `sorry`, together with
the definitions their statements need, each with a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist. No headline theorem of the README's summary lacks a carrier at the pins.

The Hilbert cube `Q` is `ℕ → unitInterval`, and a Q-manifold is a second countable Hausdorff space
`M` with a `ChartedSpace (ℕ → unitInterval) M` structure. ANRs, ARs, open covers and closeness are
those of the AbsoluteRetractsAndExtensors roadmap (Conventions and §1.1), near-homeomorphisms and
cell-like maps those of the CellLikeMapsAndNearHomeomorphisms roadmap (§§1.1, 3.1, 3.2), and Z-sets
those of the HilbertCubeAndZSets roadmap (Conventions): the definitions below repeat the definitions
of those READMEs so that the statements here can be written. Mapping cylinders are
`TauCeti.MappingCylinder`, and the cone over `X` is the mapping cylinder of the map from `X` to a
point.
-/

@[expose] public section

universe u v

namespace TauCetiRoadmap.HilbertCubeManifolds

open Set Topology TopologicalSpace unitInterval

/-! ## Conventions: the notions of the supplier roadmaps -/

/-- An absolute neighbourhood retract (AbsoluteRetractsAndExtensors, Conventions and §1.1): a
metrizable space `X` such that for every closed embedding `e : X → Z` into a metrizable space there
are an open set `U ⊇ range e` and a continuous `r : U → X` with `r (e x) = x` for all `x`. The empty
space is an ANR. -/
def IsAbsoluteNeighborhoodRetract (X : Type u) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧
    ∀ (Z : Type u) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z), IsClosedEmbedding e →
      ∃ (U : Set Z) (r : C(U, X)), IsOpen U ∧ ∀ x, ∃ h : e x ∈ U, r ⟨e x, h⟩ = x

/-- An absolute retract (AbsoluteRetractsAndExtensors, Conventions and §1.1): a metrizable space
`X` such that for every closed embedding `e : X → Z` into a metrizable space there is a continuous
`r : Z → X` with `r (e x) = x` for all `x`. An absolute retract is nonempty. -/
def IsAbsoluteRetract (X : Type u) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧
    ∀ (Z : Type u) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z), IsClosedEmbedding e →
      ∃ r : C(Z, X), ∀ x, r (e x) = x

/-- An open cover of `Y`, as a set of open sets whose union is `Y` (AbsoluteRetractsAndExtensors,
Conventions). -/
def IsOpenCoverSet {Y : Type*} [TopologicalSpace Y] (𝒰 : Set (Set Y)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ

/-- Two maps into `Y` are `𝒰`-close when at every point their values lie in a common member of `𝒰`
(AbsoluteRetractsAndExtensors, Conventions). -/
def CoverClose {T Y : Type*} (𝒰 : Set (Set Y)) (f g : T → Y) : Prop :=
  ∀ t, ∃ U ∈ 𝒰, f t ∈ U ∧ g t ∈ U

/-- A near-homeomorphism (CellLikeMapsAndNearHomeomorphisms §1.1): a map that is `𝒰`-close to a
homeomorphism for every open cover `𝒰` of its target. -/
def IsNearHomeomorph {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : C(X, Y)) : Prop :=
  ∀ 𝒰 : Set (Set Y), IsOpenCoverSet 𝒰 → ∃ h : X ≃ₜ Y, CoverClose 𝒰 h f

/-- A cell-like compactum (CellLikeMapsAndNearHomeomorphisms §3.1): a nonempty compact metrizable
space every map of which into an ANR is null-homotopic. -/
def IsCellLike (K : Type u) [TopologicalSpace K] : Prop :=
  Nonempty K ∧ CompactSpace K ∧ MetrizableSpace K ∧
    ∀ (P : Type u) [TopologicalSpace P], IsAbsoluteNeighborhoodRetract P →
      ∀ f : C(K, P), f.Nullhomotopic

/-- A cell-like map (CellLikeMapsAndNearHomeomorphisms §3.2): a proper surjection all of whose
fibres are cell-like. -/
structure IsCellLikeMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop where
  isProperMap : IsProperMap f
  surjective : Function.Surjective f
  isCellLike_fiber : ∀ y, IsCellLike (f ⁻¹' {y})

/-- A Z-set (HilbertCubeAndZSets, Conventions): a closed set `A` such that for every open cover `𝒰`
the identity is `𝒰`-close to a map into the complement of `A`. -/
def IsZSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  IsClosed A ∧ ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
    ∃ f : C(X, X), (∀ x, f x ∉ A) ∧ CoverClose 𝒰 f id

/-- A Z-embedding (HilbertCubeAndZSets, Conventions): a closed embedding whose range is a Z-set. -/
def IsZEmbedding {K : Type v} {X : Type u} [TopologicalSpace K] [TopologicalSpace X]
    (e : K → X) : Prop :=
  IsClosedEmbedding e ∧ IsZSet (range e)

/-! ## Layer 1: Hilbert cube manifolds -/

section Manifolds

variable {M : Type u} [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
  [ChartedSpace (ℕ → unitInterval) M]

/-- README 1.1: a Q-manifold is an ANR. -/
theorem isAbsoluteNeighborhoodRetract_of_chartedSpace_hilbertCube :
    IsAbsoluteNeighborhoodRetract M := by
  sorry

/-- README 1.2, the stability theorem: the projection `M × Q → M` is a near-homeomorphism; in
particular `M × Q` is homeomorphic to `M`. -/
theorem isNearHomeomorph_fst_prod_hilbertCube :
    IsNearHomeomorph (ContinuousMap.fst : C(M × (ℕ → unitInterval), M)) := by
  sorry

/-- README 1.3, Z-set unknotting: for every open cover `𝒰` there is an open cover `𝒱` such that a
homeomorphism between Z-sets that is joined to the inclusion by a `𝒱`-homotopy extends to a
homeomorphism of `M` that is `𝒰`-close to the identity. -/
theorem exists_cover_forall_exists_homeomorph_extension {𝒰 : Set (Set M)}
    (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ 𝒱 : Set (Set M), IsOpenCoverSet 𝒱 ∧
      ∀ (A B : Set M) (h : A ≃ₜ B), IsZSet A → IsZSet B →
        (∃ H : ContinuousMap.Homotopy (⟨fun a : A => (a : M), by fun_prop⟩ : C(A, M))
            ⟨fun a : A => (h a : M), by fun_prop⟩, ∀ a, ∃ V ∈ 𝒱, ∀ s, H (s, a) ∈ V) →
        ∃ H : M ≃ₜ M, (∀ a : A, H a = h a) ∧ CoverClose 𝒰 H id := by
  sorry

/-- README 1.3: proper maps into a Q-manifold are approximated by Z-embeddings. -/
theorem exists_isZEmbedding_coverClose {A : Type u} [TopologicalSpace A] [T2Space A]
    [LocallyCompactSpace A] [SecondCountableTopology A] (f : A → M) (hf : IsProperMap f)
    {𝒰 : Set (Set M)} (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ g : A → M, IsZEmbedding g ∧ CoverClose 𝒰 g f := by
  sorry

end Manifolds

/-! ## Layer 2: the disjoint cells property -/

/-- The disjoint cells property (README Conventions and 2.1): two maps of a cube are approximated,
for every open cover, by maps with disjoint ranges. -/
def HasDisjointCells (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (n : ℕ) (f g : C(Fin n → unitInterval, X)) (𝒰 : Set (Set X)), IsOpenCoverSet 𝒰 →
    ∃ f' g' : C(Fin n → unitInterval, X),
      CoverClose 𝒰 f' f ∧ CoverClose 𝒰 g' g ∧ Disjoint (range f') (range g')

/-- README 2.1: the Hilbert cube form of the disjoint cells property. -/
theorem hasDisjointCells_iff_hilbertCube (X : Type u) [TopologicalSpace X] [MetrizableSpace X] :
    HasDisjointCells X ↔
      ∀ (f g : C(ℕ → unitInterval, X)) (𝒰 : Set (Set X)), IsOpenCoverSet 𝒰 →
        ∃ f' g' : C(ℕ → unitInterval, X),
          CoverClose 𝒰 f' f ∧ CoverClose 𝒰 g' g ∧ Disjoint (range f') (range g') := by
  sorry

/-- README 2.1: the product of a metrizable space with the Hilbert cube has the disjoint cells
property. -/
theorem hasDisjointCells_prod_hilbertCube (X : Type u) [TopologicalSpace X] [MetrizableSpace X] :
    HasDisjointCells (X × (ℕ → unitInterval)) := by
  sorry

/-- README 2.2: in a locally compact separable ANR with the disjoint cells property, maps of
compacta are approximated by Z-embeddings. -/
theorem hasDisjointCells_iff_forall_exists_isZEmbedding {X : Type u} [TopologicalSpace X]
    [LocallyCompactSpace X] [SecondCountableTopology X] (hX : IsAbsoluteNeighborhoodRetract X) :
    HasDisjointCells X ↔
      ∀ (K : Type) [TopologicalSpace K] [CompactSpace K] [MetrizableSpace K] (f : C(K, X))
        (𝒰 : Set (Set X)), IsOpenCoverSet 𝒰 → ∃ g : K → X, IsZEmbedding g ∧ CoverClose 𝒰 g f := by
  sorry

/-! ## Layer 3: Toruńczyk's approximation theorem -/

/-- README 3.1, Toruńczyk's approximation theorem: a cell-like map from a Q-manifold onto a locally
compact ANR with the disjoint cells property is a near-homeomorphism. -/
theorem IsCellLikeMap.isNearHomeomorph {M X : Type u} [TopologicalSpace M] [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (ℕ → unitInterval) M] [TopologicalSpace X]
    [LocallyCompactSpace X] [SecondCountableTopology X] {f : C(M, X)} (hf : IsCellLikeMap f)
    (hX : IsAbsoluteNeighborhoodRetract X) (hd : HasDisjointCells X) : IsNearHomeomorph f := by
  sorry

/-! ## Layer 4: products with the Hilbert cube -/

/-- README 4.2, item 2, the manifold mapping cylinder theorem: the mapping cylinder of a cell-like
map from a Q-manifold onto a locally compact separable ANR is homeomorphic to that Q-manifold, and
is therefore a Q-manifold. -/
theorem nonempty_homeomorph_mappingCylinder {M X : Type u} [TopologicalSpace M] [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (ℕ → unitInterval) M] [TopologicalSpace X]
    [LocallyCompactSpace X] [SecondCountableTopology X] (hX : IsAbsoluteNeighborhoodRetract X)
    {f : C(M, X)} (hf : IsCellLikeMap f) : Nonempty (M ≃ₜ TauCeti.MappingCylinder f) := by
  sorry

/-- README 4.2, item 3, Miller's cone theorem: the cone over a compact ANR, the mapping cylinder of
its map to a point, is the image of the Hilbert cube under a cell-like map. -/
theorem exists_isCellLikeMap_mappingCylinder_const {X : Type u} [TopologicalSpace X]
    [CompactSpace X] (hX : IsAbsoluteNeighborhoodRetract X) :
    ∃ f : C(ℕ → unitInterval,
        TauCeti.MappingCylinder (ContinuousMap.const X (PUnit.unit : PUnit.{u + 1}))),
      IsCellLikeMap f := by
  sorry

/-- README 4.2, item 6, West's resolution theorem: every compact ANR is the image of a compact
Q-manifold under a cell-like map. -/
theorem exists_isCellLikeMap_of_compactSpace {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) :
    ∃ (M : Type u) (_ : TopologicalSpace M) (_ : T2Space M) (_ : SecondCountableTopology M)
      (_ : CompactSpace M) (_ : ChartedSpace (ℕ → unitInterval) M) (f : C(M, X)),
      IsCellLikeMap f := by
  sorry

/-- README 4.2, item 7, Edwards's theorem for compact ANRs: the product of a compact ANR with the
Hilbert cube is a Q-manifold. -/
theorem nonempty_chartedSpace_prod_hilbertCube {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) :
    Nonempty (ChartedSpace (ℕ → unitInterval) (X × (ℕ → unitInterval))) := by
  sorry

/-- README 4.2, item 8: the product of a compact AR with the Hilbert cube is the Hilbert cube. -/
theorem nonempty_homeomorph_prod_hilbertCube_of_isAbsoluteRetract {X : Type u} [TopologicalSpace X]
    [CompactSpace X] (hX : IsAbsoluteRetract X) :
    Nonempty (X × (ℕ → unitInterval) ≃ₜ (ℕ → unitInterval)) := by
  sorry

/-! ## Layer 5: the characterisation theorems -/

/-- README 5.1, Toruńczyk's characterisation of compact Q-manifolds. -/
theorem nonempty_chartedSpace_hilbertCube_iff {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) :
    Nonempty (ChartedSpace (ℕ → unitInterval) X) ↔ HasDisjointCells X := by
  sorry

/-- README 5.2, Toruńczyk's characterisation of the Hilbert cube. -/
theorem nonempty_homeomorph_hilbertCube_iff {X : Type u} [TopologicalSpace X] [CompactSpace X] :
    Nonempty (X ≃ₜ (ℕ → unitInterval)) ↔ IsAbsoluteRetract X ∧ HasDisjointCells X := by
  sorry

/-- README 5.2, the characterisation of the Hilbert cube stated in Mathlib's vocabulary alone: a
compact metric space that is a retract of every metrizable space containing it as a closed subset,
and in which any two maps of the Hilbert cube are uniform limits of maps with disjoint ranges, is
homeomorphic to the Hilbert cube. -/
theorem nonempty_homeomorph_nat_unitInterval {X : Type} [MetricSpace X] [CompactSpace X]
    (hretract : ∀ (Z : Type) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z),
      IsClosedEmbedding e → ∃ r : C(Z, X), ∀ x, r (e x) = x)
    (hdisjoint : ∀ ε > 0, ∀ f g : C(ℕ → unitInterval, X), ∃ f' g' : C(ℕ → unitInterval, X),
      (∀ z, dist (f z) (f' z) < ε) ∧ (∀ z, dist (g z) (g' z) < ε) ∧
        Disjoint (range f') (range g')) :
    Nonempty (X ≃ₜ (ℕ → unitInterval)) := by
  sorry

/-! ## Layer 6: applications -/

/-- README 6.1: a countably infinite product of compact ARs with more than one point is the
Hilbert cube. -/
theorem nonempty_homeomorph_pi_hilbertCube {X : ℕ → Type u} [∀ n, TopologicalSpace (X n)]
    [∀ n, CompactSpace (X n)] [∀ n, Nontrivial (X n)] (hX : ∀ n, IsAbsoluteRetract (X n)) :
    Nonempty ((∀ n, X n) ≃ₜ (ℕ → unitInterval)) := by
  sorry

/-- README 6.2, Keller's theorem: an infinite-dimensional compact metrizable convex subset of a
locally convex space is homeomorphic to the Hilbert cube. -/
theorem nonempty_homeomorph_hilbertCube_of_convex {E : Type u} [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [LocallyConvexSpace ℝ E]
    [T2Space E] {K : Set E} (hK : IsCompact K) (hconv : Convex ℝ K) [MetrizableSpace K]
    (hdim : ¬ ∃ S : Submodule ℝ E, FiniteDimensional ℝ S ∧ K ⊆ S) :
    Nonempty (K ≃ₜ (ℕ → unitInterval)) := by
  sorry

/-- README 6.3: the cone over the Hilbert cube, the mapping cylinder of its map to a point, is
homeomorphic to the Hilbert cube. -/
theorem nonempty_homeomorph_mappingCylinder_const_hilbertCube :
    Nonempty (TauCeti.MappingCylinder
      (ContinuousMap.const (ℕ → unitInterval) (PUnit.unit : PUnit.{1})) ≃ₜ (ℕ → unitInterval)) := by
  sorry

/-- README 6.3: the Hilbert cube with a point removed is homeomorphic to `Q × [0, 1)`. -/
theorem nonempty_homeomorph_compl_singleton (p : ℕ → unitInterval) :
    Nonempty (({p}ᶜ : Set (ℕ → unitInterval)) ≃ₜ (ℕ → unitInterval) × Ico (0 : ℝ) 1) := by
  sorry

end TauCetiRoadmap.HilbertCubeManifolds
