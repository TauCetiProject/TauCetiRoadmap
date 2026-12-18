module

public import Mathlib
public import TauCetiRoadmap.AbsoluteRetractsAndExtensors.Suggested
public import TauCetiRoadmap.CellLikeMapsAndNearHomeomorphisms.Suggested
public import TauCetiRoadmap.HilbertCubeAndZSets.Suggested

/-!
# Hilbert space manifolds and the characterisation of Hilbert space: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
principal definitions and headline theorems against the pinned Mathlib, every theorem with `sorry`;
every definition has a real body. The README's remaining targets, API lists, routes and Checks are
not restated, and the forms below are suggestions, not an exhaustive checklist.

Hilbert space is `lp (fun _ : ℕ => ℝ) 2`, abbreviated `L2` in this file. An `ℓ²`-manifold is a
separable metrizable space `M` with a `ChartedSpace L2 M` structure. ANRs and control by open
covers are those of the AbsoluteRetractsAndExtensors roadmap, near-homeomorphisms and fine homotopy
equivalences those of the CellLikeMapsAndNearHomeomorphisms roadmap, and the Hilbert cube and
Z-sets those of the HilbertCubeAndZSets roadmap, imported from their `Suggested.lean` files.
-/

@[expose] public section

universe u

namespace TauCetiRoadmap.HilbertSpaceManifolds

open Set Topology TopologicalSpace unitInterval
open TauCetiRoadmap.AbsoluteRetractsAndExtensors
open TauCetiRoadmap.CellLikeMapsAndNearHomeomorphisms
open TauCetiRoadmap.HilbertCubeAndZSets

/-- The separable Hilbert space `ℓ²` (README Conventions). -/
abbrev L2 : Type := lp (fun _ : ℕ => ℝ) 2

/-! ## Layer 1: Hilbert space manifolds -/

section Manifolds

variable {M : Type u} [TopologicalSpace M] [MetrizableSpace M] [SeparableSpace M]
  [ChartedSpace L2 M]

/-- README 1.1: an `ℓ²`-manifold is an ANR. -/
theorem isAbsoluteNeighborhoodRetract_of_chartedSpace_l2 : IsAbsoluteNeighborhoodRetract M := by
  sorry

/-- README 1.1: an `ℓ²`-manifold is Polish. -/
theorem polishSpace_of_chartedSpace_l2 : PolishSpace M := by
  sorry

/-- README 1.2, the stability theorem: the projection `M × ℓ² → M` is a near-homeomorphism. -/
theorem isNearHomeomorph_fst_prod_l2 : IsNearHomeomorph (ContinuousMap.fst : C(M × L2, M)) := by
  sorry

/-- README 1.3: compact subsets of an `ℓ²`-manifold are Z-sets. -/
theorem _root_.IsCompact.isZSet_of_chartedSpace_l2 {K : Set M} (hK : IsCompact K) : IsZSet K := by
  sorry

/-- README 1.3: maps of Polish spaces into an `ℓ²`-manifold are approximated by Z-embeddings. -/
theorem exists_isZEmbedding_coverClose {A : Type u} [TopologicalSpace A] [PolishSpace A]
    (f : C(A, M)) {𝒰 : Set (Set M)} (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ g : A → M, IsZEmbedding g ∧ CoverClose 𝒰 g f := by
  sorry

/-- README 1.3, Z-set unknotting. -/
theorem exists_cover_forall_exists_homeomorph_extension {𝒰 : Set (Set M)}
    (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ 𝒱 : Set (Set M), IsOpenCoverSet 𝒱 ∧
      ∀ (A B : Set M) (h : A ≃ₜ B), IsZSet A → IsZSet B →
        CoverHomotopic 𝒱 (⟨fun a : A => (a : M), by fun_prop⟩ : C(A, M))
          ⟨fun a : A => (h a : M), by fun_prop⟩ →
        ∃ H : M ≃ₜ M, (∀ a : A, H a = h a) ∧ CoverClose 𝒰 H id := by
  sorry

/-- README 1.3, negligibility: the complement of a Z-set is homeomorphic to the manifold. -/
theorem nonempty_homeomorph_compl_of_isZSet {A : Set M} (hA : IsZSet A) :
    Nonempty ((Aᶜ : Set M) ≃ₜ M) := by
  sorry

/-! ## Layer 2: open embedding and classification -/

/-- README 2.1, the open embedding theorem. -/
theorem exists_isOpen_nonempty_homeomorph : ∃ U : Set L2, IsOpen U ∧ Nonempty (M ≃ₜ U) := by
  sorry

/-- README 2.2, the classification theorem: homotopy equivalent `ℓ²`-manifolds are
homeomorphic. -/
theorem nonempty_homeomorph_of_homotopyEquiv {N : Type u} [TopologicalSpace N] [MetrizableSpace N]
    [SeparableSpace N] [ChartedSpace L2 N] (e : ContinuousMap.HomotopyEquiv M N) :
    Nonempty (M ≃ₜ N) := by
  sorry

/-- README 2.2: a contractible `ℓ²`-manifold is homeomorphic to `ℓ²`. -/
theorem nonempty_homeomorph_l2_of_contractibleSpace [ContractibleSpace M] :
    Nonempty (M ≃ₜ L2) := by
  sorry

end Manifolds

/-! ## Layer 3: products with Hilbert space -/

/-- README 3.1, Toruńczyk's factor theorem: the product of a Polish ANR with `ℓ²` is an
`ℓ²`-manifold. -/
theorem nonempty_chartedSpace_prod_l2 {X : Type u} [TopologicalSpace X] [PolishSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) : Nonempty (ChartedSpace L2 (X × L2)) := by
  sorry

/-- README 3.1: the product of a Polish AR with `ℓ²` is homeomorphic to `ℓ²`. -/
theorem nonempty_homeomorph_prod_l2 {X : Type u} [TopologicalSpace X] [PolishSpace X]
    (hX : IsAbsoluteRetract X) : Nonempty (X × L2 ≃ₜ L2) := by
  sorry

/-! ## Layer 4: the characterisation theorems -/

/-- A discrete family of sets (README Conventions): every point has a neighbourhood meeting the
member of at most one index. -/
def IsDiscreteFamily {X : Type u} [TopologicalSpace X] (A : ℕ → Set X) : Prop :=
  ∀ x, ∃ V ∈ 𝓝 x, ∀ m n, (V ∩ A m).Nonempty → (V ∩ A n).Nonempty → m = n

/-- The discrete approximation property (README Conventions and 4.1). -/
def HasDiscreteApproximation (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (f : ℕ → C(HilbertCube, X)) (𝒰 : Set (Set X)), IsOpenCoverSet 𝒰 →
    ∃ g : ℕ → C(HilbertCube, X),
      (∀ n, CoverClose 𝒰 (g n) (f n)) ∧ IsDiscreteFamily fun n => range (g n)

/-- README 4.1: `ℓ²` has the discrete approximation property. -/
theorem hasDiscreteApproximation_l2 : HasDiscreteApproximation L2 := by
  sorry

/-- README 4.1: in an ANR with the discrete approximation property, compact sets are Z-sets. -/
theorem HasDiscreteApproximation.isZSet_of_isCompact {X : Type u} [TopologicalSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) (hd : HasDiscreteApproximation X) {K : Set X}
    (hK : IsCompact K) : IsZSet K := by
  sorry

/-- README 4.2, fine domination: the image of an `ℓ²`-manifold under a proper cell-like map onto a
Polish ANR is an `ℓ²`-manifold. -/
theorem IsCellLikeMap.nonempty_chartedSpace_l2 {M X : Type u} [TopologicalSpace M]
    [MetrizableSpace M] [SeparableSpace M] [ChartedSpace L2 M] [TopologicalSpace X] [PolishSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) (f : C(M, X)) (hf : IsCellLikeMap f) :
    Nonempty (ChartedSpace L2 X) := by
  sorry

/-- README 4.2, Toruńczyk's characterisation of `ℓ²`-manifolds. -/
theorem nonempty_chartedSpace_l2_iff {X : Type u} [TopologicalSpace X] [PolishSpace X]
    (hX : IsAbsoluteNeighborhoodRetract X) :
    Nonempty (ChartedSpace L2 X) ↔ HasDiscreteApproximation X := by
  sorry

/-- README 4.3, Toruńczyk's characterisation of Hilbert space. -/
theorem nonempty_homeomorph_l2_iff {X : Type u} [TopologicalSpace X] :
    Nonempty (X ≃ₜ L2) ↔
      PolishSpace X ∧ IsAbsoluteRetract X ∧ HasDiscreteApproximation X := by
  sorry

/-- README 4.3, the characterisation of Hilbert space stated in Mathlib's vocabulary alone: a
Polish space that is a retract of every metrizable space containing it as a closed subset, and in
which every sequence of maps of the Hilbert cube is approximated, for every open cover, by maps
with a discrete family of ranges, is homeomorphic to `ℓ²`. -/
theorem nonempty_homeomorph_lp_two {X : Type} [TopologicalSpace X] [PolishSpace X]
    (hretract : ∀ (Z : Type) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z),
      IsClosedEmbedding e → ∃ r : C(Z, X), ∀ x, r (e x) = x)
    (hdiscrete : ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∀ f : ℕ → C(ℕ → unitInterval, X), ∃ g : ℕ → C(ℕ → unitInterval, X),
        (∀ n z, ∃ U ∈ 𝒰, f n z ∈ U ∧ g n z ∈ U) ∧
          ∀ x : X, ∃ V ∈ 𝓝 x, ∀ m n,
            (V ∩ range (g m)).Nonempty → (V ∩ range (g n)).Nonempty → m = n) :
    Nonempty (X ≃ₜ lp (fun _ : ℕ => ℝ) 2) := by
  sorry

/-! ## Layer 5: applications -/

/-- README 5.1, the Anderson–Kadec theorem: a separable infinite-dimensional Fréchet space is
homeomorphic to `ℓ²`. -/
theorem nonempty_homeomorph_l2_of_locallyConvexSpace {E : Type u} [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [LocallyConvexSpace ℝ E]
    [PolishSpace E] (hdim : ¬ FiniteDimensional ℝ E) : Nonempty (E ≃ₜ L2) := by
  sorry

/-- README 5.2: a countable product of Polish ARs, infinitely many of them noncompact, is
homeomorphic to `ℓ²`. -/
theorem nonempty_homeomorph_pi_l2 {X : ℕ → Type u} [∀ n, TopologicalSpace (X n)]
    [∀ n, PolishSpace (X n)] (hX : ∀ n, IsAbsoluteRetract (X n))
    (hnc : ∀ N, ∃ n ≥ N, ¬ CompactSpace (X n)) : Nonempty ((∀ n, X n) ≃ₜ L2) := by
  sorry

/-- README 5.3, the Dobrowolski–Toruńczyk theorem: a Polish ANR group that is not locally compact
is an `ℓ²`-manifold. -/
theorem nonempty_chartedSpace_l2_of_isTopologicalGroup {G : Type u} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [PolishSpace G] (hG : IsAbsoluteNeighborhoodRetract G)
    (hlc : ¬ LocallyCompactSpace G) : Nonempty (ChartedSpace L2 G) := by
  sorry

/-- README 5.3, the group theorem for absolute retracts stated in Mathlib's vocabulary alone: a
Polish group that is a retract of every metrizable space containing it as a closed subset and is
not locally compact is homeomorphic to `ℓ²`. -/
theorem nonempty_homeomorph_lp_two_of_isTopologicalGroup {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [PolishSpace G]
    (hretract : ∀ (Z : Type) [TopologicalSpace Z] [MetrizableSpace Z] (e : G → Z),
      IsClosedEmbedding e → ∃ r : C(Z, G), ∀ x, r (e x) = x)
    (hlc : ¬ LocallyCompactSpace G) : Nonempty (G ≃ₜ lp (fun _ : ℕ => ℝ) 2) := by
  sorry

end TauCetiRoadmap.HilbertSpaceManifolds
