module

public import Mathlib

/-!
# Hilbert space manifolds and the characterisation of Hilbert space: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
principal definitions and headline theorems against the pinned Mathlib, every theorem with `sorry`;
every definition has a real body. The README's remaining targets, API lists, routes and Checks are
not restated, and the forms below are suggestions, not an exhaustive checklist. Every headline
theorem of the README is statable at the pin and is stated here.

Hilbert space is `lp (fun _ : ℕ => ℝ) 2`, abbreviated `L2` in this file. An `ℓ²`-manifold is a
separable metrizable space `M` with a `ChartedSpace L2 M` structure. ANRs, ARs and control by open
covers are those of the AbsoluteRetractsAndExtensors roadmap, near-homeomorphisms and cell-like
maps those of the CellLikeMapsAndNearHomeomorphisms roadmap, and Z-sets those of the
HilbertCubeAndZSets roadmap. The few of their predicates that the statements below need are
restated here on Mathlib's carriers, so that the file imports Mathlib alone.
-/

@[expose] public section

universe u v

namespace TauCetiRoadmap.HilbertSpaceManifolds

open Set Topology TopologicalSpace unitInterval

/-- The separable Hilbert space `ℓ²` (README Conventions). -/
abbrev L2 : Type := lp (fun _ : ℕ => ℝ) 2

/-! ## Conventions: the predicates of the supplier roadmaps -/

/-- A metric absolute neighbourhood retract (README Conventions, after AbsoluteRetractsAndExtensors,
Conventions): a metrizable space such that for every closed embedding `e` into a metrizable space
there are an open set `U` containing the image and a continuous retraction `r : U → X` with
`r (e x) = x`. The retraction is a map on `U`, so the empty space is an ANR. -/
def IsAbsoluteNeighborhoodRetract (X : Type u) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧
    ∀ (Z : Type u) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z), IsClosedEmbedding e →
      ∃ (U : Set Z) (_ : IsOpen U) (hU : range e ⊆ U) (r : C(U, X)),
        ∀ x, r ⟨e x, hU (mem_range_self x)⟩ = x

/-- An absolute retract (README Conventions, after AbsoluteRetractsAndExtensors §1.1): a
metrizable space that is a retract of every metrizable space in which it is embedded as a closed
subset. -/
def IsAbsoluteRetract (X : Type u) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧
    ∀ (Z : Type u) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z), IsClosedEmbedding e →
      ∃ r : C(Z, X), ∀ x, r (e x) = x

/-- An open cover, as a set of open sets whose union is the whole space (README Conventions,
after AbsoluteRetractsAndExtensors §2.1). -/
def IsOpenCoverSet {Y : Type*} [TopologicalSpace Y] (𝒰 : Set (Set Y)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ

/-- Two functions are `𝒰`-close when each pair of values lies in a common member of `𝒰` (README
Conventions, after AbsoluteRetractsAndExtensors §2.1). -/
def CoverClose {T : Type*} {Y : Type*} (𝒰 : Set (Set Y)) (f g : T → Y) : Prop :=
  ∀ t, ∃ U ∈ 𝒰, f t ∈ U ∧ g t ∈ U

/-- A near-homeomorphism (README Conventions, after CellLikeMapsAndNearHomeomorphisms §1.1): a map
that is `𝒰`-close to a homeomorphism for every open cover `𝒰` of the target. -/
def IsNearHomeomorph {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : C(X, Y)) : Prop :=
  ∀ 𝒰 : Set (Set Y), IsOpenCoverSet 𝒰 → ∃ h : X ≃ₜ Y, CoverClose 𝒰 h f

/-- A cell-like space (README Conventions, after CellLikeMapsAndNearHomeomorphisms §3.1): a
nonempty compact metrizable space every map from which to an ANR is null-homotopic. -/
def IsCellLike (K : Type u) [TopologicalSpace K] : Prop :=
  Nonempty K ∧ CompactSpace K ∧ MetrizableSpace K ∧
    ∀ (P : Type u) [TopologicalSpace P], IsAbsoluteNeighborhoodRetract P →
      ∀ f : C(K, P), f.Nullhomotopic

/-- A cell-like map (README Conventions, after CellLikeMapsAndNearHomeomorphisms §3.2): a proper
surjection whose fibres are cell-like. -/
def IsCellLikeMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  IsProperMap f ∧ Function.Surjective f ∧ ∀ y, IsCellLike (f ⁻¹' {y})

/-- A Z-set (README Conventions, after HilbertCubeAndZSets, Conventions and §2.1): a closed set
`A` such that the identity is `𝒰`-close, for every open cover `𝒰`, to a map into the complement
of `A`. -/
def IsZSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  IsClosed A ∧ ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
    ∃ f : C(X, X), (∀ x, f x ∉ A) ∧ CoverClose 𝒰 f id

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

/-- README 1.3: maps of Polish spaces into an `ℓ²`-manifold are approximated by Z-embeddings,
closed embeddings whose range is a Z-set. -/
theorem exists_isZEmbedding_coverClose {A : Type u} [TopologicalSpace A] [PolishSpace A]
    (f : C(A, M)) {𝒰 : Set (Set M)} (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ g : A → M, IsClosedEmbedding g ∧ IsZSet (range g) ∧ CoverClose 𝒰 g f := by
  sorry

/-- README 1.3, Z-set unknotting: for every open cover `𝒰` there is an open cover `𝒱` such that a
homeomorphism between Z-sets joined to the inclusion by a homotopy whose tracks lie in members of
`𝒱` extends to a homeomorphism of the manifold that is `𝒰`-close to the identity. -/
theorem exists_cover_forall_exists_homeomorph_extension {𝒰 : Set (Set M)}
    (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ 𝒱 : Set (Set M), IsOpenCoverSet 𝒱 ∧
      ∀ (A B : Set M) (h : A ≃ₜ B), IsZSet A → IsZSet B →
        (∃ H : ContinuousMap.Homotopy (⟨fun a : A => (a : M), by fun_prop⟩ : C(A, M))
            ⟨fun a : A => (h a : M), by fun_prop⟩, ∀ a : A, ∃ V ∈ 𝒱, ∀ s : I, H (s, a) ∈ V) →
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

/-- The discrete approximation property (README Conventions and 4.1): every sequence of maps of
the Hilbert cube is approximated, for every open cover, by maps whose ranges form a discrete
family, that is, every point has a neighbourhood meeting the range of at most one index
(MetrizationTheorems §1.1). -/
def HasDiscreteApproximation (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (f : ℕ → C(ℕ → unitInterval, X)) (𝒰 : Set (Set X)), IsOpenCoverSet 𝒰 →
    ∃ g : ℕ → C(ℕ → unitInterval, X), (∀ n, CoverClose 𝒰 (g n) (f n)) ∧
      ∀ x, ∃ V ∈ 𝓝 x, ∀ m n, (V ∩ range (g m)).Nonempty → (V ∩ range (g n)).Nonempty → m = n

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
