module

public import Mathlib
public import TauCetiRoadmap.AbsoluteRetractsAndExtensors.Suggested
public import TauCetiRoadmap.CellLikeMapsAndNearHomeomorphisms.Suggested
public import TauCetiRoadmap.HilbertCubeAndZSets.Suggested

/-!
# Hilbert cube manifolds and the characterisation of the Hilbert cube: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
principal definitions and headline theorems against the pinned Mathlib, every theorem with `sorry`;
every definition has a real body. The README's remaining targets, API lists, routes and Checks are
not restated, and the forms below are suggestions, not an exhaustive checklist.

A Q-manifold is a second countable Hausdorff space `M` with a `ChartedSpace HilbertCube M`
structure. ANRs and control by open covers are those of the AbsoluteRetractsAndExtensors roadmap,
near-homeomorphisms and cell-like maps those of the CellLikeMapsAndNearHomeomorphisms roadmap, and
the Hilbert cube and Z-sets those of the HilbertCubeAndZSets roadmap, imported from their
`Suggested.lean` files.
-/

@[expose] public section

universe u

namespace TauCetiRoadmap.HilbertCubeManifolds

open Set Topology TopologicalSpace unitInterval
open TauCetiRoadmap.AbsoluteRetractsAndExtensors
open TauCetiRoadmap.CellLikeMapsAndNearHomeomorphisms
open TauCetiRoadmap.HilbertCubeAndZSets

/-! ## Layer 1: Hilbert cube manifolds -/

section Manifolds

variable {M : Type u} [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
  [ChartedSpace HilbertCube M]

/-- README 1.1: a Q-manifold is an ANR. -/
theorem isAbsoluteNeighborhoodRetract_of_chartedSpace_hilbertCube :
    IsAbsoluteNeighborhoodRetract M := by
  sorry

/-- README 1.2, the stability theorem: the projection `M × Q → M` is a near-homeomorphism. -/
theorem isNearHomeomorph_fst_prod_hilbertCube :
    IsNearHomeomorph (ContinuousMap.fst : C(M × HilbertCube, M)) := by
  sorry

/-- README 1.2: `M × Q` is homeomorphic to `M`. -/
theorem nonempty_homeomorph_prod_hilbertCube : Nonempty (M × HilbertCube ≃ₜ M) := by
  sorry

/-- README 1.3, Z-set unknotting: a homeomorphism between Z-sets joined to the inclusion by a
sufficiently small homotopy extends to a homeomorphism close to the identity. -/
theorem exists_cover_forall_exists_homeomorph_extension {𝒰 : Set (Set M)}
    (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ 𝒱 : Set (Set M), IsOpenCoverSet 𝒱 ∧
      ∀ (A B : Set M) (h : A ≃ₜ B), IsZSet A → IsZSet B →
        CoverHomotopic 𝒱 (⟨fun a : A => (a : M), by fun_prop⟩ : C(A, M))
          ⟨fun a : A => (h a : M), by fun_prop⟩ →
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
      ∀ (f g : C(HilbertCube, X)) (𝒰 : Set (Set X)), IsOpenCoverSet 𝒰 →
        ∃ f' g' : C(HilbertCube, X),
          CoverClose 𝒰 f' f ∧ CoverClose 𝒰 g' g ∧ Disjoint (range f') (range g') := by
  sorry

/-- README 2.1: the product of a metrizable space with the Hilbert cube has the disjoint cells
property. -/
theorem hasDisjointCells_prod_hilbertCube (X : Type u) [TopologicalSpace X] [MetrizableSpace X] :
    HasDisjointCells (X × HilbertCube) := by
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
    [SecondCountableTopology M] [ChartedSpace HilbertCube M] [TopologicalSpace X]
    [LocallyCompactSpace X] [SecondCountableTopology X] (hX : IsAbsoluteNeighborhoodRetract X)
    (hd : HasDisjointCells X) (f : C(M, X)) (hf : IsCellLikeMap f) : IsNearHomeomorph f := by
  sorry

/-! ## Layer 4: products with the Hilbert cube -/

/-- README 4.2, item 6, West's resolution theorem: every compact ANR is the image of a compact
Q-manifold under a cell-like map. -/
theorem exists_isCellLikeMap_of_compactSpace {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) :
    ∃ (M : Type u) (_ : TopologicalSpace M) (_ : T2Space M) (_ : SecondCountableTopology M)
      (_ : CompactSpace M) (_ : ChartedSpace HilbertCube M) (f : C(M, X)), IsCellLikeMap f := by
  sorry

/-- README 4.2, item 7, Edwards's theorem for compact ANRs: the product of a compact ANR with the
Hilbert cube is a Q-manifold. -/
theorem nonempty_chartedSpace_prod_hilbertCube {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) :
    Nonempty (ChartedSpace HilbertCube (X × HilbertCube)) := by
  sorry

/-- README 4.2, item 8: the product of a compact AR with the Hilbert cube is the Hilbert cube. -/
theorem nonempty_homeomorph_prod_hilbertCube_of_isAbsoluteRetract {X : Type u} [TopologicalSpace X]
    [CompactSpace X] (hX : IsAbsoluteRetract X) : Nonempty (X × HilbertCube ≃ₜ HilbertCube) := by
  sorry

/-! ## Layer 5: the characterisation theorems -/

/-- README 5.1, Toruńczyk's characterisation of compact Q-manifolds. -/
theorem nonempty_chartedSpace_hilbertCube_iff {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) :
    Nonempty (ChartedSpace HilbertCube X) ↔ HasDisjointCells X := by
  sorry

/-- README 5.2, Toruńczyk's characterisation of the Hilbert cube. -/
theorem nonempty_homeomorph_hilbertCube_iff {X : Type u} [TopologicalSpace X] [CompactSpace X] :
    Nonempty (X ≃ₜ HilbertCube) ↔ IsAbsoluteRetract X ∧ HasDisjointCells X := by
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
    Nonempty ((∀ n, X n) ≃ₜ HilbertCube) := by
  sorry

/-- README 6.2, Keller's theorem: an infinite-dimensional compact metrizable convex subset of a
locally convex space is homeomorphic to the Hilbert cube. -/
theorem nonempty_homeomorph_hilbertCube_of_convex {E : Type u} [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [LocallyConvexSpace ℝ E]
    [T2Space E] {K : Set E} (hK : IsCompact K) (hconv : Convex ℝ K) [MetrizableSpace K]
    (hdim : ¬ ∃ S : Submodule ℝ E, FiniteDimensional ℝ S ∧ K ⊆ S) :
    Nonempty (K ≃ₜ HilbertCube) := by
  sorry

end TauCetiRoadmap.HilbertCubeManifolds
