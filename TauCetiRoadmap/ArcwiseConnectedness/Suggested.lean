module

public import Mathlib

/-!
# Arcwise connectedness: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib, each with `sorry`; it introduces no definitions
other than an abbreviation for the hypothesis of Layer 3.
The README's remaining targets, API lists, routes and Checks are not restated, and the forms
below are suggestions, not an exhaustive checklist.

An arc is given by an injective `Path`; no predicate for arcs is introduced. The unit interval is
Mathlib's `unitInterval`, definitionally `Set.Icc (0 : ℝ) 1`. A subset `D` of a linear order is
order-dense when `∀ a b, a < b → ∃ d ∈ D, a < d ∧ d < b`.

The calculus of injective paths that the README takes from Tau Ceti (`Path.injective_trans`,
`Path.injective_symm_iff`, `Path.exists_last_mem_of_isClosed`) is not at the pinned Tau Ceti
revision; nothing here depends on it, and this file imports Mathlib only.
-/

@[expose] public section

namespace TauCetiRoadmap.ArcwiseConnectedness

open Set Function Topology

/-! ## Layer 1: the unit interval as an ordered set -/

/-- 1.1 An order isomorphism of preorders induces one of their Dedekind completions, compatible
with the principal cuts. -/
theorem exists_dedekindCut_orderIso {α β : Type*} [Preorder α] [Preorder β] (e : α ≃o β) :
    ∃ E : DedekindCut α ≃o DedekindCut β,
      ∀ a, E (DedekindCut.principal a) = DedekindCut.principal (e a) := sorry

/-- 1.1 A complete linear order is the Dedekind completion of each of its order-dense subsets:
the map sending a cut of `D` to the supremum of its left side is surjective. -/
theorem surjective_factorEmbedding_subtype {α : Type*} [CompleteLinearOrder α] {D : Set α}
    (hdense : ∀ a b : α, a < b → ∃ d ∈ D, a < d ∧ d < b) :
    Surjective (DedekindCut.factorEmbedding (OrderEmbedding.subtype (· ∈ D))) := sorry

/-- 1.1 Extension: an order isomorphism between order-dense subsets of two complete linear orders
extends uniquely to an order isomorphism of the orders. -/
theorem existsUnique_orderIso_extending {α β : Type*} [CompleteLinearOrder α]
    [CompleteLinearOrder β] {D : Set α} {E : Set β}
    (hD : ∀ a b : α, a < b → ∃ d ∈ D, a < d ∧ d < b)
    (hE : ∀ a b : β, a < b → ∃ d ∈ E, a < d ∧ d < b) (ι : D ≃o E) :
    ∃! F : α ≃o β, ∀ d : D, F d = ι d := sorry

/-- 1.2 **Cantor's characterisation of the interval.** A nontrivial linear order in which every
set has a least upper bound and which has a countable order-dense subset is order isomorphic to
`[0, 1]`. -/
theorem nonempty_orderIso_Icc_of_isLUB {α : Type*} [LinearOrder α] [Nontrivial α]
    (hsup : ∀ s : Set α, ∃ a, IsLUB s a) {D : Set α} (hD : D.Countable)
    (hdense : ∀ a b : α, a < b → ∃ d ∈ D, a < d ∧ d < b) :
    Nonempty (α ≃o Icc (0 : ℝ) 1) := sorry

/-- 1.2 The form of Cantor's characterisation for a `CompleteLinearOrder`. -/
theorem nonempty_orderIso_Icc {α : Type*} [CompleteLinearOrder α] [Nontrivial α] {D : Set α}
    (hD : D.Countable) (hdense : ∀ a b : α, a < b → ∃ d ∈ D, a < d ∧ d < b) :
    Nonempty (α ≃o Icc (0 : ℝ) 1) := sorry

/-- 1.2 The topological form: with its order topology such an order is homeomorphic to the unit
interval. -/
theorem nonempty_homeomorph_unitInterval {α : Type*} [CompleteLinearOrder α] [Nontrivial α]
    [TopologicalSpace α] [OrderTopology α] {D : Set α} (hD : D.Countable)
    (hdense : ∀ a b : α, a < b → ∃ d ∈ D, a < d ∧ d < b) :
    Nonempty (α ≃ₜ unitInterval) := sorry

/-- 1.2 **The arc among ordered spaces.** A nontrivial linear order with its order topology that
is compact, connected and separable is homeomorphic to the unit interval. -/
theorem nonempty_homeomorph_unitInterval_of_compactSpace {α : Type*} [LinearOrder α]
    [Nontrivial α] [TopologicalSpace α] [OrderTopology α] [CompactSpace α] [ConnectedSpace α]
    [TopologicalSpace.SeparableSpace α] : Nonempty (α ≃ₜ unitInterval) := sorry

/-- 1.2 **Cantor's characterisation of the line.** A nonempty linear order without least or
greatest element in which every nonempty set that is bounded above has a least upper bound, and
which has a countable order-dense subset, is order isomorphic to `ℝ`. -/
theorem nonempty_orderIso_real_of_isLUB {α : Type*} [LinearOrder α] [Nonempty α] [NoMinOrder α]
    [NoMaxOrder α] (hsup : ∀ s : Set α, s.Nonempty → BddAbove s → ∃ a, IsLUB s a) {D : Set α}
    (hD : D.Countable) (hdense : ∀ a b : α, a < b → ∃ d ∈ D, a < d ∧ d < b) :
    Nonempty (α ≃o ℝ) := sorry

/-- 1.2 The form of the characterisation of the line for a
`ConditionallyCompleteLinearOrder`. -/
theorem nonempty_orderIso_real {α : Type*} [ConditionallyCompleteLinearOrder α] [NoMinOrder α]
    [NoMaxOrder α] [Nonempty α] {D : Set α} (hD : D.Countable)
    (hdense : ∀ a b : α, a < b → ∃ d ∈ D, a < d ∧ d < b) :
    Nonempty (α ≃o ℝ) := sorry

/-- 1.2 The topological form for the line. -/
theorem nonempty_homeomorph_real {α : Type*} [ConditionallyCompleteLinearOrder α] [NoMinOrder α]
    [NoMaxOrder α] [Nonempty α] [TopologicalSpace α] [OrderTopology α] {D : Set α}
    (hD : D.Countable) (hdense : ∀ a b : α, a < b → ∃ d ∈ D, a < d ∧ d < b) :
    Nonempty (α ≃ₜ ℝ) := sorry

/-! ## Layer 2: collapsing subintervals -/

/-- 2.1 **Collapsing maps.** For a family of pairwise disjoint closed subintervals of the unit
interval of positive length, none of which is the whole interval, there is a continuous
nondecreasing surjection of the unit interval onto itself that identifies two distinct points
exactly when they lie in one interval of the family. -/
theorem exists_collapsing {ι : Type*} (a b : ι → unitInterval) (hab : ∀ i, a i < b i)
    (hdisj : Pairwise (Disjoint on fun i ↦ Icc (a i) (b i)))
    (hne : ∀ i, ¬ (a i = 0 ∧ b i = 1)) :
    ∃ q : unitInterval → unitInterval, Continuous q ∧ Monotone q ∧ Surjective q ∧
      ∀ s t, s < t → (q s = q t ↔ ∃ i, a i ≤ s ∧ t ≤ b i) := sorry

/-! ## Layer 3: cutting loops out of a path -/

section General

variable {X : Type*} [TopologicalSpace X]

/-- Conventions. The hypothesis "`f` permits loop deletion", written out: if loops of `f` have
ends arbitrarily close to `s` and `t` from inside `[s, t]`, then `f s = f t`. It is an
abbreviation for this file's statements, not a definition asked of the library. -/
abbrev PermitsLoopDeletion (f : unitInterval → X) : Prop :=
  ∀ s t : unitInterval, s < t →
    (∀ ε > (0 : ℝ), ∃ s' t' : unitInterval, s ≤ s' ∧ s' < t' ∧ t' ≤ t ∧
      (s' : ℝ) - s < ε ∧ (t : ℝ) - t' < ε ∧ f s' = f t') → f s = f t

/-- 3.1 Every continuous map of the unit interval into a Hausdorff space permits loop deletion. -/
theorem permitsLoopDeletion_of_t2Space [T2Space X] {f : unitInterval → X} (hf : Continuous f) :
    PermitsLoopDeletion f := sorry

/-- 3.1 Every continuous map of the unit interval into a space in which the range of every path
is closed permits loop deletion. -/
theorem permitsLoopDeletion_of_isClosed_range
    (hX : ∀ (a b : X) (γ : Path a b), IsClosed (range γ)) {f : unitInterval → X}
    (hf : Continuous f) : PermitsLoopDeletion f := sorry

/-- 3.1 **Maximal loop cancellation.** For a map `f` of the unit interval that permits loop
deletion, continuous or not, there is a closed set `A` containing both ends such that `f` takes
equal values at two distinct points of `A` exactly when no point of `A` lies strictly between
them. -/
theorem exists_isClosed_forall_eq_iff {f : unitInterval → X} (hld : PermitsLoopDeletion f) :
    ∃ A : Set unitInterval, IsClosed A ∧ 0 ∈ A ∧ 1 ∈ A ∧
      ∀ s ∈ A, ∀ t ∈ A, s < t → (f s = f t ↔ Ioo s t ∩ A = ∅) := sorry

/-- 3.2 **A path contains an arc**, general form: a path between two distinct points that permits
loop deletion contains the range of an injective path between them. -/
theorem exists_injective_path_range_subset_of_loopDeletion {x y : X} (γ : Path x y)
    (hld : PermitsLoopDeletion γ) (hxy : x ≠ y) :
    ∃ γ' : Path x y, Injective γ' ∧ range γ' ⊆ range γ := sorry

/-- 3.2 **A path contains an arc**, for Hausdorff spaces. -/
theorem exists_injective_path_range_subset [T2Space X] {x y : X} (γ : Path x y) (hxy : x ≠ y) :
    ∃ γ' : Path x y, Injective γ' ∧ range γ' ⊆ range γ := sorry

/-- 3.2 **A path contains an arc**, for spaces in which the range of every path is closed. -/
theorem exists_injective_path_range_subset_of_isClosed_range
    (hX : ∀ (a b : X) (γ : Path a b), IsClosed (range γ)) {x y : X} (γ : Path x y)
    (hxy : x ≠ y) : ∃ γ' : Path x y, Injective γ' ∧ range γ' ⊆ range γ := sorry

/-! ## Layer 4: arcs and arcwise connectedness -/

/-- 4.1 Subarcs: a subpath of an injective path between two distinct parameters is injective. -/
theorem injective_subpath {x y : X} {γ : Path x y} (hγ : Injective γ) {s t : unitInterval}
    (hst : s ≠ t) : Injective (γ.subpath s t) := sorry

/-- 4.1 Two distinct points of an arc are joined by an arc inside it. -/
theorem exists_injective_path_range_subset_of_mem_range {x y : X} {γ : Path x y}
    (hγ : Injective γ) {p q : X} (hp : p ∈ range γ) (hq : q ∈ range γ) (hpq : p ≠ q) :
    ∃ δ : Path p q, Injective δ ∧ range δ ⊆ range γ := sorry

/-- 4.1 Chains: injective paths `γ 0, …, γ n`, each from `c i` to `c (i + 1)`, consecutive ones
meeting exactly at the common end and the others not at all, concatenate to an injective path
whose range is the union of their ranges. -/
theorem exists_injective_path_of_chain {n : ℕ} (c : Fin (n + 2) → X)
    (γ : ∀ i : Fin (n + 1), Path (c i.castSucc) (c i.succ)) (hγ : ∀ i, Injective (γ i))
    (hmeet : ∀ i j : Fin (n + 1), i < j →
      range (γ i) ∩ range (γ j) = if (i : ℕ) + 1 = j then {c i.succ} else ∅) :
    ∃ γ' : Path (c 0) (c (Fin.last (n + 1))), Injective γ' ∧ range γ' = ⋃ i, range (γ i) :=
  sorry

/-- 4.1 First hitting: a path that meets a closed set has a first parameter in it. -/
theorem exists_first_mem_of_isClosed {x y : X} (γ : Path x y) {K : Set X} (hK : IsClosed K)
    (hne : (range γ ∩ K).Nonempty) :
    ∃ t : unitInterval, γ t ∈ K ∧ ∀ r : unitInterval, r < t → γ r ∉ K := sorry

/-- 4.1 First hitting, for arcs: an injective path that starts outside a closed set and meets it
contains an injective path from its start to a point of the set that meets the set only there. -/
theorem exists_injective_subpath_inter_eq_singleton {x y : X} {γ : Path x y} (hγ : Injective γ)
    {K : Set X} (hK : IsClosed K) (hx : x ∉ K) (hne : (range γ ∩ K).Nonempty) :
    ∃ z ∈ K, ∃ γ' : Path x z, Injective γ' ∧ range γ' ⊆ range γ ∧ range γ' ∩ K = {z} := sorry

/-- 4.1 A subset homeomorphic to the unit interval is the range of an injective path between the
points corresponding to `0` and `1`. No separation hypothesis is needed. -/
theorem exists_injective_path_range_eq_of_homeomorph {A : Set X} (e : A ≃ₜ unitInterval) :
    ∃ γ : Path (e.symm 0 : X) (e.symm 1 : X), Injective γ ∧ range γ = A := sorry

/-- 4.1 In a Hausdorff space a set is the range of an injective path if and only if it is
homeomorphic to the unit interval. -/
theorem exists_injective_path_range_eq_iff [T2Space X] {A : Set X} :
    (∃ (x y : X) (γ : Path x y), Injective γ ∧ range γ = A) ↔ Nonempty (A ≃ₜ unitInterval) :=
  sorry

end General

section Hausdorff

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- 4.2 Two distinct points joined by a path are joined by an injective path. -/
theorem Joined.exists_injective_path {x y : X} (h : Joined x y) (hxy : x ≠ y) :
    ∃ γ : Path x y, Injective γ := sorry

/-- 4.2 Two distinct points joined by a path in a set are joined by an injective path in that
set. -/
theorem JoinedIn.exists_injective_path {F : Set X} {x y : X} (h : JoinedIn F x y) (hxy : x ≠ y) :
    ∃ γ : Path x y, Injective γ ∧ range γ ⊆ F := sorry

/-- 4.2 **A path-connected Hausdorff space is arcwise connected.** -/
theorem exists_injective_path [PathConnectedSpace X] {x y : X} (hxy : x ≠ y) :
    ∃ γ : Path x y, Injective γ := sorry

/-- 4.2 The local form: in a locally path-connected Hausdorff space every point has arbitrarily
small open neighbourhoods any two distinct points of which are joined by an injective path inside
the neighbourhood. -/
theorem exists_isOpen_forall_exists_injective_path [LocallyPathConnectedSpace X] {x : X}
    {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∀ y ∈ V, ∀ z ∈ V, y ≠ z →
      ∃ γ : Path y z, Injective γ ∧ range γ ⊆ V := sorry

/-- 4.2 A connected open subset of a locally path-connected Hausdorff space is arcwise
connected. Such a set is path-connected by Mathlib's `IsOpen.isConnected_iff_isPathConnected`, so
`JoinedIn.exists_injective_path` applies. -/
theorem IsOpen.exists_injective_path_of_isConnected [LocallyPathConnectedSpace X] {U : Set X}
    (hU : IsOpen U) (hc : IsConnected U) {y z : X} (hy : y ∈ U) (hz : z ∈ U) (hyz : y ≠ z) :
    ∃ γ : Path y z, Injective γ ∧ range γ ⊆ U := sorry

end Hausdorff

end TauCetiRoadmap.ArcwiseConnectedness
