module

public import Mathlib
public import TauCeti.Topology.Homotopy.MappingCylinder

/-!
# Cell-like maps and near-homeomorphisms: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
principal definitions and headline theorems against the pinned Mathlib and Tau Ceti, every theorem
with `sorry`; every definition has a real body. The README's remaining targets, API lists, routes
and Checks are not restated, and the forms below are suggestions, not an exhaustive checklist.

ANRs, absolute retracts, open covers and the closeness and homotopies controlled by open covers
are the notions of the AbsoluteRetractsAndExtensors roadmap (its Conventions, §1.1 and §2.1). They
are not declarations of the pinned libraries; the namespace `AbsoluteRetracts` below defines them
as those Conventions do, so that the statements here can be written.
-/

@[expose] public section

universe u v

namespace TauCetiRoadmap.CellLikeMapsAndNearHomeomorphisms

open Set Topology TopologicalSpace unitInterval

/-! ## Conventions: the notions of AbsoluteRetractsAndExtensors -/

namespace AbsoluteRetracts

/-- A metric absolute neighbourhood retract (AbsoluteRetractsAndExtensors, Conventions): a
metrizable space `X` such that for every closed embedding `e` of `X` into a metrizable space `Z`
there are an open `U ⊇ range e` and a continuous `r : U → X` with `r (e x) = x`. The empty space
is one. -/
def IsAbsoluteNeighborhoodRetract (X : Type u) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧
    ∀ (Z : Type u) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z), IsClosedEmbedding e →
      ∃ (U : Set Z) (hU : range e ⊆ U) (r : C(U, X)),
        IsOpen U ∧ ∀ x, r ⟨e x, hU (mem_range_self x)⟩ = x

/-- An absolute retract (AbsoluteRetractsAndExtensors §1.1): a metrizable space that is a retract
of every metrizable space in which it is embedded as a closed subset. -/
def IsAbsoluteRetract (X : Type u) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧
    ∀ (Z : Type u) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z), IsClosedEmbedding e →
      ∃ r : C(Z, X), ∀ x, r (e x) = x

/-- An open cover, as a set of open sets with union the whole space
(AbsoluteRetractsAndExtensors §2.1). -/
def IsOpenCoverSet {Y : Type v} [TopologicalSpace Y] (𝒰 : Set (Set Y)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ

/-- Two functions are `𝒰`-close when each pair of values lies in a common member of `𝒰`
(AbsoluteRetractsAndExtensors §2.1). -/
def CoverClose {T : Type u} {Y : Type v} (𝒰 : Set (Set Y)) (f g : T → Y) : Prop :=
  ∀ t, ∃ U ∈ 𝒰, f t ∈ U ∧ g t ∈ U

/-- Two maps are `𝒰`-homotopic when some homotopy joins them each of whose tracks lies in a
member of `𝒰` (AbsoluteRetractsAndExtensors §2.1). -/
def CoverHomotopic {T : Type u} {Y : Type v} [TopologicalSpace T] [TopologicalSpace Y]
    (𝒰 : Set (Set Y)) (f g : C(T, Y)) : Prop :=
  ∃ H : ContinuousMap.Homotopy f g, ∀ t, ∃ U ∈ 𝒰, ∀ s : I, H (s, t) ∈ U

end AbsoluteRetracts

open AbsoluteRetracts

/-! ## Layer 1: near-homeomorphisms and Bing's shrinking criterion -/

section NearHomeomorph

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A near-homeomorphism (README 1.1): a map that is `𝒰`-close to a homeomorphism for every open
cover `𝒰` of the target. -/
def IsNearHomeomorph (f : C(X, Y)) : Prop :=
  ∀ 𝒰 : Set (Set Y), IsOpenCoverSet 𝒰 → ∃ h : X ≃ₜ Y, CoverClose 𝒰 h f

/-- README 1.1: for compact metric spaces, near-homeomorphisms are the uniform limits of
homeomorphisms. -/
theorem isNearHomeomorph_iff_forall_dist_lt {X : Type u} {Y : Type v} [MetricSpace X]
    [CompactSpace X] [MetricSpace Y] [CompactSpace Y] (f : C(X, Y)) :
    IsNearHomeomorph f ↔ ∀ ε > 0, ∃ h : X ≃ₜ Y, ∀ x, dist (h x) (f x) < ε := by
  sorry

/-- README 1.3, Bing's shrinking criterion: a map with dense range between completely metrizable
spaces is a near-homeomorphism if and only if its fibres can be shrunk with control. -/
theorem isNearHomeomorph_iff_bing [IsCompletelyMetrizableSpace X] [IsCompletelyMetrizableSpace Y]
    (f : C(X, Y)) (hf : DenseRange f) :
    IsNearHomeomorph f ↔
      ∀ (𝒰 : Set (Set Y)) (𝒱 : Set (Set X)), IsOpenCoverSet 𝒰 → IsOpenCoverSet 𝒱 →
        ∃ (h : X ≃ₜ X) (𝒲 : Set (Set Y)), IsOpenCoverSet 𝒲 ∧ CoverClose 𝒰 (f ∘ h) f ∧
          ∀ W ∈ 𝒲, ∃ V ∈ 𝒱, (f ∘ h) ⁻¹' W ⊆ V := by
  sorry

/-- README 1.3, the form for closed maps: fibres in place of preimages of a cover. -/
theorem isNearHomeomorph_iff_bing_of_isClosedMap [IsCompletelyMetrizableSpace X]
    [IsCompletelyMetrizableSpace Y] (f : C(X, Y)) (hf : DenseRange f) (hcl : IsClosedMap f) :
    IsNearHomeomorph f ↔
      ∀ (𝒰 : Set (Set Y)) (𝒱 : Set (Set X)), IsOpenCoverSet 𝒰 → IsOpenCoverSet 𝒱 →
        ∃ h : X ≃ₜ X, CoverClose 𝒰 (f ∘ h) f ∧ ∀ y, ∃ V ∈ 𝒱, (f ∘ h) ⁻¹' {y} ⊆ V := by
  sorry

/-- README 1.3, the compact metric form. -/
theorem isNearHomeomorph_iff_bing_of_compact {X : Type u} {Y : Type v} [MetricSpace X]
    [CompactSpace X] [MetricSpace Y] [CompactSpace Y] (f : C(X, Y)) (hf : Function.Surjective f) :
    IsNearHomeomorph f ↔
      ∀ ε > 0, ∃ h : X ≃ₜ X, (∀ x, dist (f (h x)) (f x) < ε) ∧
        ∀ y, Metric.diam ((f ∘ h) ⁻¹' {y}) < ε := by
  sorry

end NearHomeomorph

/-- README 1.2, the inductive convergence criterion on a compact metric space: there are bounds,
depending only on the earlier terms, under which the left products of a sequence of homeomorphisms
converge uniformly to a homeomorphism. -/
theorem exists_bound_tendsto_leftProducts {X : Type u} [MetricSpace X] [CompactSpace X] :
    ∃ ε : List (X ≃ₜ X) → ℝ, (∀ l, 0 < ε l) ∧
      ∀ h : ℕ → (X ≃ₜ X), (∀ n x, dist (h n x) x < ε ((List.range n).map h)) →
        ∃ f : X ≃ₜ X, TendstoUniformly
          (fun n x => (((List.range (n + 1)).map h).foldl (fun g k => g.trans k)
            (Homeomorph.refl X)) x)
          f Filter.atTop := by
  sorry

/-- README 1.2, the inductive convergence criterion on a completely metrizable space: for every
open cover `𝒲` there are open covers, depending only on the earlier terms, such that if each
homeomorphism of a sequence is close to the identity for the cover attached to the earlier terms,
then the left products converge pointwise to a homeomorphism `f` that is `𝒲`-close to the
identity, and their inverses converge pointwise to the inverse of `f`. -/
theorem exists_cover_tendsto_leftProducts {X : Type u} [TopologicalSpace X]
    [IsCompletelyMetrizableSpace X] {𝒲 : Set (Set X)} (h𝒲 : IsOpenCoverSet 𝒲) :
    ∃ 𝒞 : List (X ≃ₜ X) → Set (Set X), (∀ l, IsOpenCoverSet (𝒞 l)) ∧
      ∀ h : ℕ → (X ≃ₜ X), (∀ n, CoverClose (𝒞 ((List.range n).map h)) (h n) id) →
        ∃ f : X ≃ₜ X, CoverClose 𝒲 f id ∧ ∀ x,
          Filter.Tendsto (fun n => (((List.range (n + 1)).map h).foldl (fun g k => g.trans k)
            (Homeomorph.refl X)) x) Filter.atTop (𝓝 (f x)) ∧
          Filter.Tendsto (fun n => (((List.range (n + 1)).map h).foldl (fun g k => g.trans k)
            (Homeomorph.refl X)).symm x) Filter.atTop (𝓝 (f.symm x)) := by
  sorry

/-- The inverse limit of a sequence of spaces (README Conventions). -/
def InverseLimit (X : ℕ → Type u) (p : ∀ n, X (n + 1) → X n) : Type u :=
  {x : ∀ n, X n // ∀ n, p n (x (n + 1)) = x n}

instance (X : ℕ → Type u) [∀ n, TopologicalSpace (X n)] (p : ∀ n, X (n + 1) → X n) :
    TopologicalSpace (InverseLimit X p) :=
  inferInstanceAs (TopologicalSpace {x : ∀ n, X n // ∀ n, p n (x (n + 1)) = x n})

/-- README 1.4, Brown's theorem: the projections of an inverse limit of compact metrizable spaces
along near-homeomorphisms are near-homeomorphisms. -/
theorem isNearHomeomorph_inverseLimit_proj {X : ℕ → Type u} [∀ n, TopologicalSpace (X n)]
    [∀ n, CompactSpace (X n)] [∀ n, MetrizableSpace (X n)] (p : ∀ n, C(X (n + 1), X n))
    (hp : ∀ n, IsNearHomeomorph (p n)) (n : ℕ) :
    IsNearHomeomorph
      (⟨fun x : InverseLimit X (fun n => p n) => x.1 n,
        (continuous_apply n).comp continuous_subtypeVal⟩ : C(InverseLimit X (fun n => p n), X n)) := by
  sorry

/-! ## Layer 2: perfect maps -/

/-- README 2.1, the Hanai–Morita–Stone theorem: a perfect image of a metrizable space is
metrizable. -/
theorem metrizableSpace_of_isProperMap_surjective {X : Type u} {Y : Type v} [TopologicalSpace X]
    [MetrizableSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsProperMap f)
    (hs : Function.Surjective f) : MetrizableSpace Y := by
  sorry

/-- README 2.1: a perfect image of a completely metrizable space is completely metrizable. -/
theorem isCompletelyMetrizableSpace_of_isProperMap_surjective {X : Type u} {Y : Type v}
    [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsProperMap f) (hs : Function.Surjective f) : IsCompletelyMetrizableSpace Y := by
  sorry

/-! ## Layer 3: cell-like compacta and cell-like maps -/

/-- A cell-like space (README 3.1): a nonempty compact metrizable space every map from which to
an ANR is null-homotopic. -/
def IsCellLikeSpace (K : Type u) [TopologicalSpace K] : Prop :=
  Nonempty K ∧ CompactSpace K ∧ MetrizableSpace K ∧
    ∀ (P : Type u) [TopologicalSpace P], IsAbsoluteNeighborhoodRetract P →
      ∀ f : C(K, P), f.Nullhomotopic

/-- README 3.1: the characterisation by neighbourhoods in an ANR. -/
theorem isCellLikeSpace_iff_forall_nullhomotopic_inclusion {M : Type u} [TopologicalSpace M]
    (hM : IsAbsoluteNeighborhoodRetract M) {K : Set M} (hK : IsCompact K) (hne : K.Nonempty) :
    IsCellLikeSpace K ↔
      ∀ (U : Set M) (hU : IsOpen U) (hKU : K ⊆ U),
        (⟨Set.inclusion hKU, continuous_inclusion hKU⟩ : C(K, U)).Nullhomotopic := by
  sorry

/-- README 3.1: a cell-like space that is an ANR is an AR. -/
theorem IsCellLikeSpace.isAbsoluteRetract {K : Type u} [TopologicalSpace K]
    (hK : IsCellLikeSpace K) (h : IsAbsoluteNeighborhoodRetract K) : IsAbsoluteRetract K := by
  sorry

/-- A cell-like map (README 3.2): a proper surjection with cell-like fibres. -/
structure IsCellLikeMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop where
  isProperMap : IsProperMap f
  surjective : Function.Surjective f
  isCellLikeSpace_fiber : ∀ y, IsCellLikeSpace (f ⁻¹' {y})

/-! ## Layer 4: fine homotopy equivalences -/

/-- A fine homotopy equivalence (README 4.1). -/
def IsFineHomotopyEquiv {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : C(X, Y)) : Prop :=
  ∀ 𝒰 : Set (Set Y), IsOpenCoverSet 𝒰 → ∃ g : C(Y, X),
    CoverHomotopic 𝒰 (f.comp g) (ContinuousMap.id Y) ∧
      CoverHomotopic ((fun U => f ⁻¹' U) '' 𝒰) (g.comp f) (ContinuousMap.id X)

/-- README 4.1: the target of a fine homotopy equivalence from an ANR is an ANR. -/
theorem IsFineHomotopyEquiv.isAbsoluteNeighborhoodRetract {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [MetrizableSpace Y] {f : C(X, Y)} (hf : IsFineHomotopyEquiv f)
    (hX : IsAbsoluteNeighborhoodRetract X) : IsAbsoluteNeighborhoodRetract Y := by
  sorry

/-- README 4.2: a proper surjection between ANRs is cell-like if and only if it is a fine
homotopy equivalence. -/
theorem isCellLikeMap_iff_isFineHomotopyEquiv {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsAbsoluteNeighborhoodRetract X)
    (hY : IsAbsoluteNeighborhoodRetract Y) (f : C(X, Y)) (hf : IsProperMap f)
    (hs : Function.Surjective f) : IsCellLikeMap f ↔ IsFineHomotopyEquiv f := by
  sorry

/-- README 4.2: a cell-like map between ANRs restricts to a homotopy equivalence over every open
subset of the target. -/
theorem IsCellLikeMap.nonempty_homotopyEquiv_preimage {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsAbsoluteNeighborhoodRetract X)
    (hY : IsAbsoluteNeighborhoodRetract Y) {f : C(X, Y)} (hf : IsCellLikeMap f) (V : Opens Y) :
    ∃ e : ContinuousMap.HomotopyEquiv (f ⁻¹' (V : Set Y)) V,
      ∀ x, (e x : Y) = f x := by
  sorry

/-- README 4.2, the converse: a proper surjection between ANRs whose restriction over every open
subset of the target is a homotopy equivalence is cell-like. -/
theorem isCellLikeMap_of_forall_homotopyEquiv_preimage {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsAbsoluteNeighborhoodRetract X)
    (hY : IsAbsoluteNeighborhoodRetract Y) (f : C(X, Y)) (hf : IsProperMap f)
    (hs : Function.Surjective f)
    (h : ∀ V : Opens Y, ∃ e : ContinuousMap.HomotopyEquiv (f ⁻¹' (V : Set Y)) V,
      ∀ x, (e x : Y) = f x) :
    IsCellLikeMap f := by
  sorry

/-- README 4.3: the collapse of the mapping cylinder of a map of compact metrizable spaces is
cell-like. -/
theorem isCellLikeMap_mappingCylinder_proj {X Y : Type u} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y] (f : C(X, Y)) :
    IsCellLikeMap (TauCeti.MappingCylinder.proj f) := by
  sorry

end TauCetiRoadmap.CellLikeMapsAndNearHomeomorphisms
