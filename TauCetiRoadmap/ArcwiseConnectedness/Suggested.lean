module

public import Mathlib

/-!
# Arcwise connectedness: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib, each with `sorry`; it introduces no definitions.
The README's remaining targets, API lists, routes and Checks are not restated, and the forms
below are suggestions, not an exhaustive checklist.

An arc is given by an injective `Path`; no predicate for arcs is introduced. The unit interval is
Mathlib's `unitInterval`, definitionally `Set.Icc (0 : ℝ) 1`. A subset `D` of a linear order
"meets every nonempty open interval" when `∀ a b, a < b → ∃ d ∈ D, a < d ∧ d < b`.
-/

@[expose] public section

namespace TauCetiRoadmap.ArcwiseConnectedness

open Set Function Topology

/-! ## Layer 1: the unit interval as an ordered set -/

/-- 1.1 **Cantor's characterisation of the interval.** A nontrivial, densely ordered, complete
linear order with a countable subset meeting every nonempty open interval is order isomorphic to
`[0, 1]`. -/
theorem nonempty_orderIso_Icc {α : Type*} [CompleteLinearOrder α] [DenselyOrdered α]
    [Nontrivial α] {D : Set α} (hD : D.Countable)
    (hdense : ∀ a b : α, a < b → ∃ d ∈ D, a < d ∧ d < b) :
    Nonempty (α ≃o Icc (0 : ℝ) 1) := sorry

/-- 1.1 The topological form: with its order topology such an order is homeomorphic to the unit
interval. -/
theorem nonempty_homeomorph_unitInterval {α : Type*} [CompleteLinearOrder α] [DenselyOrdered α]
    [Nontrivial α] [TopologicalSpace α] [OrderTopology α] {D : Set α} (hD : D.Countable)
    (hdense : ∀ a b : α, a < b → ∃ d ∈ D, a < d ∧ d < b) :
    Nonempty (α ≃ₜ unitInterval) := sorry

/-- 1.1 **Cantor's characterisation of the line.** A nonempty, densely ordered, conditionally
complete linear order without least or greatest element and with a countable subset meeting every
nonempty open interval is order isomorphic to `ℝ`. -/
theorem nonempty_orderIso_real {α : Type*} [ConditionallyCompleteLinearOrder α]
    [DenselyOrdered α] [NoMinOrder α] [NoMaxOrder α] [Nonempty α] {D : Set α} (hD : D.Countable)
    (hdense : ∀ a b : α, a < b → ∃ d ∈ D, a < d ∧ d < b) :
    Nonempty (α ≃o ℝ) := sorry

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

section Hausdorff

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- 3.1 **Maximal loop cancellation.** For a continuous map `f` of the unit interval into a
Hausdorff space there is a closed set `A` containing both ends such that `f` takes equal values
at two distinct points of `A` exactly when no point of `A` lies strictly between them. -/
theorem exists_isClosed_forall_eq_iff {f : unitInterval → X} (hf : Continuous f) :
    ∃ A : Set unitInterval, IsClosed A ∧ 0 ∈ A ∧ 1 ∈ A ∧
      ∀ s ∈ A, ∀ t ∈ A, s < t → (f s = f t ↔ Ioo s t ∩ A = ∅) := sorry

/-- 3.2 **A path contains an arc.** A path between two distinct points of a Hausdorff space
contains the range of an injective path between them. -/
theorem exists_injective_path_range_subset {x y : X} (γ : Path x y) (hxy : x ≠ y) :
    ∃ γ' : Path x y, Injective γ' ∧ range γ' ⊆ range γ := sorry

/-! ## Layer 4: arcs and arcwise connectedness -/

/-- 4.1 A set is the range of an injective path if and only if it is homeomorphic to the unit
interval. -/
theorem exists_injective_path_range_eq_iff {A : Set X} :
    (∃ (x y : X) (γ : Path x y), Injective γ ∧ range γ = A) ↔ Nonempty (unitInterval ≃ₜ A) :=
  sorry

/-- 4.1 Concatenation: two injective paths that meet only at the common end concatenate to an
injective path. -/
theorem injective_trans {x y z : X} {γ : Path x y} {δ : Path y z} (hγ : Injective γ)
    (hδ : Injective δ) (h : range γ ∩ range δ = {y}) : Injective (γ.trans δ) := sorry

/-- 4.1 First hitting: an injective path that starts outside a closed set and meets it contains
an injective path from its start to a point of the set that meets the set only there. -/
theorem exists_injective_subpath_inter_eq_singleton {x y : X} {γ : Path x y} (hγ : Injective γ)
    {K : Set X} (hK : IsClosed K) (hx : x ∉ K) (hne : (range γ ∩ K).Nonempty) :
    ∃ z ∈ K, ∃ γ' : Path x z, Injective γ' ∧ range γ' ⊆ range γ ∧ range γ' ∩ K = {z} := sorry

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
small neighbourhoods any two distinct points of which are joined by an injective path inside the
neighbourhood. -/
theorem exists_mem_nhds_forall_exists_injective_path [LocallyPathConnectedSpace X] {x : X}
    {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, V ⊆ U ∧ ∀ y ∈ V, ∀ z ∈ V, y ≠ z →
      ∃ γ : Path y z, Injective γ ∧ range γ ⊆ V := sorry

/-- 4.2 A connected open subset of a locally path-connected Hausdorff space is arcwise
connected. -/
theorem IsOpen.exists_injective_path_of_isConnected [LocallyPathConnectedSpace X] {U : Set X}
    (hU : IsOpen U) (hc : IsConnected U) {y z : X} (hy : y ∈ U) (hz : z ∈ U) (hyz : y ≠ z) :
    ∃ γ : Path y z, Injective γ ∧ range γ ⊆ U := sorry

end Hausdorff

end TauCetiRoadmap.ArcwiseConnectedness
