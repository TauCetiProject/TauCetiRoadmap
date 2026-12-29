module

public import Mathlib
public import TauCeti.Topology.JordanCurve.Basic

/-!
# CutPointsAndDendrites: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's definitions and its theorems against the pinned Mathlib and Tau Ceti, each
theorem with `sorry`; the forms are suggestions.

Every named target of the README has a signature here, in the README's order of layers and
sections; each docstring gives its section.

The headline theorems, against which the finished roadmap is tested, are:

* boundary bumping: `closure_connectedComponentIn_inter_closure_compl_nonempty` (§1.1);
* non-cut points: `exists_ne_isPreconnected_compl_singleton` and
  `IsPreconnected.eq_univ_of_forall_isPreconnected_compl_singleton` (§2.1);
* the arc: `exists_homeomorph_unitInterval_of_forall_isPreconnected_compl_iff` (§3.2);
* the circle: `nonempty_homeomorph_circle_of_forall_not_isPreconnected_compl_pair` (§3.3);
* local path connectedness: `locallyPathConnectedSpace_of_isCompletelyMetrizableSpace` (§4.1);
* order and components: `DendriteSpace.hasMengerOrderLE_iff` (§6.2);
* branch points: `DendriteSpace.countable_setOf_not_hasMengerOrderLE_two` (§6.3);
* the characterisations of dendrites: `dendriteSpace_iff_forall_exists_separates`,
  `dendriteSpace_iff_forall_isPreconnected_inter` and
  `dendriteSpace_iff_forall_not_isPreconnected_or_hasMengerOrderLE_one` (§6.4).

The other theorems support these or complete the API. Some only unfold a definition and serve as
sanity checks of it: `Set.Separates.symm`, `Set.Separates.notMem_left`,
`Set.Separates.notMem_right` and `Set.Separates.ne` for `Set.Separates` (§0.1), and
`HasMengerOrderLE.mono` for `HasMengerOrderLE` (§6.1). The instance
`DendriteSpace.pathConnectedSpace` (§5.1) follows at once from the instance before it.

Unicoherence is the class `UnicoherentSpace` of the roadmap UnicoherentSpaces, which is not in Tau
Ceti at the pinned revision, and this file imports no other roadmap's module. So the instance of
§5.4, that a dendrite is unicoherent, has no signature here. Hereditary unicoherence (§6.5) is
written out, and its form in terms of the class has no signature either.
-/

@[expose] public section

namespace TauCetiRoadmap.CutPointsAndDendrites

open Set Topology TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ## Layer 0: separation -/

/-- `Set.Separates s p q`: the complement of `s` is the union of two sets, one containing `p` and
the other `q`, neither of which meets the closure of the other (§0.1). -/
def _root_.Set.Separates (s : Set X) (p q : X) : Prop :=
  ∃ u v : Set X, p ∈ u ∧ q ∈ v ∧ u ∪ v = sᶜ ∧ Disjoint (closure u) v ∧ Disjoint u (closure v)

/-- Separation in terms of clopen subsets of the complement (§0.1). -/
theorem _root_.Set.separates_iff_exists_isClopen {s : Set X} {p q : X} :
    Set.Separates s p q ↔ ∃ (hp : p ∈ sᶜ) (hq : q ∈ sᶜ) (a : Set (sᶜ : Set X)),
      IsClopen a ∧ ⟨p, hp⟩ ∈ a ∧ ⟨q, hq⟩ ∉ a := by
  sorry

/-- A separating set does not contain the first point (§0.1). -/
theorem _root_.Set.Separates.notMem_left {s : Set X} {p q : X} (h : Set.Separates s p q) :
    p ∉ s := by
  sorry

/-- A separating set does not contain the second point (§0.1). -/
theorem _root_.Set.Separates.notMem_right {s : Set X} {p q : X} (h : Set.Separates s p q) :
    q ∉ s := by
  sorry

/-- Separated points are distinct (§0.1). -/
theorem _root_.Set.Separates.ne {s : Set X} {p q : X} (h : Set.Separates s p q) : p ≠ q := by
  sorry

/-- A larger set that avoids the two points still separates them (§0.1). -/
theorem _root_.Set.Separates.mono {s t : Set X} {p q : X} (h : Set.Separates s p q) (hst : s ⊆ t)
    (hp : p ∉ t) (hq : q ∉ t) : Set.Separates t p q := by
  sorry

/-- Separation pulls back along continuous maps (§0.1). -/
theorem _root_.Set.Separates.preimage {f : Y → X} (hf : Continuous f) {t : Set X} {p q : Y}
    (h : Set.Separates t (f p) (f q)) : Set.Separates (f ⁻¹' t) p q := by
  sorry

/-- Separation is invariant under homeomorphisms (§0.1). -/
theorem _root_.Homeomorph.separates_image_iff (e : X ≃ₜ Y) {s : Set X} {p q : X} :
    Set.Separates (e '' s) (e p) (e q) ↔ Set.Separates s p q := by
  sorry

/-- Separation by a closed set in terms of open sets (§0.1). -/
theorem _root_.IsClosed.separates_iff_exists_isOpen {s : Set X} (hs : IsClosed s) {p q : X} :
    Set.Separates s p q ↔ ∃ u v : Set X,
      IsOpen u ∧ IsOpen v ∧ Disjoint u v ∧ u ∪ v = sᶜ ∧ p ∈ u ∧ q ∈ v := by
  sorry

/-- Separation is symmetric in the two points (§0.1). -/
theorem _root_.Set.Separates.symm {s : Set X} {p q : X} (h : Set.Separates s p q) :
    Set.Separates s q p := by
  sorry

/-- A preconnected set that contains two points meets every set separating them (§0.1). -/
theorem _root_.Set.Separates.inter_nonempty {s c : Set X} {p q : X} (h : Set.Separates s p q)
    (hc : IsPreconnected c) (hp : p ∈ c) (hq : q ∈ c) : (c ∩ s).Nonempty := by
  sorry

/-- The complement of a set is not preconnected if and only if the set separates two points
(§0.1). -/
theorem not_isPreconnected_compl_iff_exists_separates {s : Set X} :
    ¬ IsPreconnected sᶜ ↔ ∃ p q, Set.Separates s p q := by
  sorry

/-- In a locally connected space a closed set separates two points outside it if and only if they
lie in different components of its complement (§0.1). -/
theorem _root_.IsClosed.separates_iff_notMem_connectedComponentIn [LocallyConnectedSpace X]
    {s : Set X} (hs : IsClosed s) {p q : X} (hp : p ∉ s) (hq : q ∉ s) :
    Set.Separates s p q ↔ q ∉ connectedComponentIn sᶜ p := by
  sorry

/-- **The separation order.** In a preconnected space, `p`, `q` and the points that separate `p`
from `q` are linearly ordered: `x < y` when `x = p ≠ y` or `x` separates `p` from `y` (§0.2). -/
theorem exists_linearOrder_separates [PreconnectedSpace X] (p q : X) :
    ∃ _ : LinearOrder {x : X // x = p ∨ x = q ∨ Set.Separates {x} p q},
      ∀ x y : {x : X // x = p ∨ x = q ∨ Set.Separates {x} p q},
        x < y ↔ (x : X) = p ∧ (y : X) ≠ p ∨ Set.Separates {(x : X)} p y := by
  sorry

/-- In a `T₁` space the order topology of the separation order is coarser than the subspace
topology (§0.2). -/
theorem subtype_topology_le_topology_of_lt_iff_separates [PreconnectedSpace X] [T1Space X] (p q : X)
    (o : LinearOrder {x : X // x = p ∨ x = q ∨ Set.Separates {x} p q})
    (h : ∀ x y : {x : X // x = p ∨ x = q ∨ Set.Separates {x} p q},
      x < y ↔ (x : X) = p ∧ (y : X) ≠ p ∨ Set.Separates {(x : X)} p y) :
    (instTopologicalSpaceSubtype :
      TopologicalSpace {x : X // x = p ∨ x = q ∨ Set.Separates {x} p q}) ≤
        Preorder.topology _ := by
  sorry

/-! ## Layer 1: boundary bumping -/

/-- **Boundary bumping**, for an arbitrary proper subset of a compact connected Hausdorff space
(§1.1). -/
theorem closure_connectedComponentIn_inter_closure_compl_nonempty [CompactSpace X]
    [PreconnectedSpace X] [T2Space X] {s : Set X} (hs : s ≠ univ) {x : X} (hx : x ∈ s) :
    (closure (connectedComponentIn s x) ∩ closure sᶜ).Nonempty := by
  sorry

/-- Boundary bumping for a closed set (§1.1). -/
theorem _root_.IsClosed.connectedComponentIn_inter_frontier_nonempty [CompactSpace X]
    [PreconnectedSpace X] [T2Space X] {s : Set X} (hsc : IsClosed s) (hs : s ≠ univ) {x : X}
    (hx : x ∈ s) : (connectedComponentIn s x ∩ frontier s).Nonempty := by
  sorry

/-- Boundary bumping in terms of the frontier, for an arbitrary proper subset (§1.1). -/
theorem closure_connectedComponentIn_inter_frontier_nonempty [CompactSpace X]
    [PreconnectedSpace X] [T2Space X] {s : Set X} (hs : s ≠ univ) {x : X}
    (hx : x ∈ s) : (closure (connectedComponentIn s x) ∩ frontier s).Nonempty := by
  sorry

/-- Every component of the closure of a proper subset meets the frontier of the subset (§1.1). -/
theorem connectedComponentIn_closure_inter_frontier_nonempty [CompactSpace X]
    [PreconnectedSpace X] [T2Space X] {s : Set X} (hs : s ≠ univ) {x : X}
    (hx : x ∈ closure s) : (connectedComponentIn (closure s) x ∩ frontier s).Nonempty := by
  sorry

/-- A proper subcontinuum can be enlarged inside any open set containing it (§1.1). -/
theorem exists_isClosed_isConnected_ssuperset [CompactSpace X] [PreconnectedSpace X] [T2Space X]
    {k u : Set X} (hkc : IsClosed k) (hk : IsConnected k) (hk' : k ≠ univ) (hu : IsOpen u)
    (hku : k ⊆ u) : ∃ l, IsClosed l ∧ IsConnected l ∧ k ⊂ l ∧ l ⊆ u := by
  sorry

/-- Boundary bumping in a preconnected, locally connected space: no compactness and no separation
axiom (§1.2). -/
theorem closure_connectedComponentIn_inter_closure_compl_nonempty_of_locallyConnectedSpace
    [PreconnectedSpace X] [LocallyConnectedSpace X] {s : Set X} (hs : s ≠ univ) {x : X}
    (hx : x ∈ s) : (closure (connectedComponentIn s x) ∩ closure sᶜ).Nonempty := by
  sorry

/-- **Irreducible subcontinua.** In a compact Hausdorff space every closed preconnected set
containing `s` contains a minimal one (§1.3). -/
theorem exists_minimal_isClosed_isPreconnected [CompactSpace X] [T2Space X] {s l : Set X}
    (hlc : IsClosed l) (hl : IsPreconnected l) (hsl : s ⊆ l) :
    ∃ k ⊆ l, Minimal (fun k : Set X ↦ IsClosed k ∧ IsPreconnected k ∧ s ⊆ k) k := by
  sorry

/-- A preconnected regular space in which every point has arbitrarily small open neighbourhoods with
finite frontier is locally connected (§1.4). -/
theorem locallyConnectedSpace_of_forall_finite_frontier [PreconnectedSpace X] [RegularSpace X]
    (h : ∀ x : X, ∀ w ∈ 𝓝 x, ∃ v ⊆ w, IsOpen v ∧ x ∈ v ∧ (frontier v).Finite) :
    LocallyConnectedSpace X := by
  sorry

/-- A compact connected Hausdorff space that is not locally connected has a nondegenerate
subcontinuum which is approximated by connected sets disjoint from it (§1.5). -/
theorem exists_nontrivial_forall_exists_isConnected_disjoint [CompactSpace X]
    [PreconnectedSpace X] [T2Space X] (h : ¬ LocallyConnectedSpace X) :
    ∃ k : Set X, IsClosed k ∧ IsConnected k ∧ k.Nontrivial ∧
      ∀ u v : Set X, IsOpen u → IsOpen v → (k ∩ u).Nonempty → (k ∩ v).Nonempty →
        ∃ c : Set X, IsConnected c ∧ Disjoint c k ∧ (c ∩ u).Nonempty ∧ (c ∩ v).Nonempty := by
  sorry

/-! ## Layer 2: cut points and non-cut points -/

/-- In a compact connected `T₁` space each side of a cut point contains a non-cut point
(§2.1). -/
theorem exists_mem_isPreconnected_compl_singleton [CompactSpace X] [PreconnectedSpace X] [T1Space X]
    {x : X} {u v : Set X} (hu : IsOpen u) (hv : IsOpen v) (hun : u.Nonempty) (huv : Disjoint u v)
    (h : u ∪ v = {x}ᶜ) : ∃ y ∈ u, IsPreconnected ({y}ᶜ : Set X) := by
  sorry

variable (X) in
/-- **Existence of non-cut points.** A compact connected `T₁` space with more than one point has
two non-cut points (§2.1). -/
theorem exists_ne_isPreconnected_compl_singleton [CompactSpace X] [PreconnectedSpace X] [T1Space X]
    [Nontrivial X] :
    ∃ x y : X, x ≠ y ∧ IsPreconnected ({x}ᶜ : Set X) ∧ IsPreconnected ({y}ᶜ : Set X) := by
  sorry

/-- In a compact preconnected `T₁` space the only preconnected set containing all non-cut points is
the whole space (§2.1). -/
theorem _root_.IsPreconnected.eq_univ_of_forall_isPreconnected_compl_singleton [CompactSpace X]
    [PreconnectedSpace X] [T1Space X] {s : Set X} (hs : IsPreconnected s)
    (h : ∀ x : X, IsPreconnected ({x}ᶜ : Set X) → x ∈ s) : s = univ := by
  sorry

/-- In a separable preconnected `T₁` space only countably many points of a set `m` cut the space
without cutting `m` (§2.2). -/
theorem countable_setOf_not_isPreconnected_compl_and_isPreconnected_sdiff [PreconnectedSpace X]
    [T1Space X] [SeparableSpace X] (m : Set X) :
    {x ∈ m | ¬ IsPreconnected ({x}ᶜ : Set X) ∧ IsPreconnected (m \ {x})}.Countable := by
  sorry

/-- Among uncountably many disjoint closed sets, each with disconnected complement, in a separable
preconnected space, one has others on both of its sides (§2.3). -/
theorem exists_isOpen_union_eq_compl_of_uncountable [PreconnectedSpace X] [SeparableSpace X]
    {ι : Type*} [Uncountable ι] {c : ι → Set X} (hc : ∀ i, IsClosed (c i))
    (hcd : Pairwise fun i j ↦ Disjoint (c i) (c j))
    (h : ∀ i, ¬ IsPreconnected (c i)ᶜ) :
    ∃ i, ∃ u v : Set X, IsOpen u ∧ IsOpen v ∧ Disjoint u v ∧ u ∪ v = (c i)ᶜ ∧
      (∃ j, (c j ∩ u).Nonempty) ∧ ∃ j, (c j ∩ v).Nonempty := by
  sorry

/-! ## Layer 3: the arc and the circle -/

/-- **The order theorem.** A compact connected `T₁` space with exactly two non-cut points carries
the order topology of a linear order with these two points as its ends (§3.1). -/
theorem exists_linearOrder_orderTopology_of_forall_isPreconnected_compl_iff [CompactSpace X]
    [PreconnectedSpace X]
    [T1Space X] {a b : X} (h : ∀ x : X, IsPreconnected ({x}ᶜ : Set X) ↔ x = a ∨ x = b) :
    ∃ _ : LinearOrder X, OrderTopology X ∧ ∀ x : X, a ≤ x ∧ x ≤ b := by
  sorry

/-- **Characterisation of the arc.** A separable compact connected `T₁` space with exactly two
non-cut points is homeomorphic to the unit interval (§3.2). -/
theorem exists_homeomorph_unitInterval_of_forall_isPreconnected_compl_iff [CompactSpace X]
    [PreconnectedSpace X] [T1Space X]
    [SeparableSpace X] {a b : X} (hab : a ≠ b)
    (h : ∀ x : X, IsPreconnected ({x}ᶜ : Set X) ↔ x = a ∨ x = b) :
    ∃ e : X ≃ₜ unitInterval, e a = 0 ∧ e b = 1 := by
  sorry

/-- **Characterisation of the circle.** A separable compact connected `T₁` space with more than one
point, in which the complement of every two-point set is disconnected, is homeomorphic to the
circle (§3.3). -/
theorem nonempty_homeomorph_circle_of_forall_not_isPreconnected_compl_pair [CompactSpace X]
    [PreconnectedSpace X] [T1Space X]
    [SeparableSpace X] [Nontrivial X]
    (h : ∀ x y : X, x ≠ y → ¬ IsPreconnected ({x, y}ᶜ : Set X)) : Nonempty (X ≃ₜ Circle) := by
  sorry

/-- A Hausdorff monotone image of the unit interval with more than one point is an arc (§3.4). -/
theorem exists_homeomorph_unitInterval_of_isPreconnected_fiber [T2Space Y] [Nontrivial Y]
    {f : unitInterval → Y} (hf : Continuous f) (hs : Function.Surjective f)
    (hm : ∀ y, IsPreconnected (f ⁻¹' {y})) :
    ∃ e : Y ≃ₜ unitInterval, e (f 0) = 0 ∧ e (f 1) = 1 := by
  sorry

/-- A Hausdorff monotone image of the circle with more than one point is a circle (§3.4). -/
theorem nonempty_homeomorph_circle_of_isPreconnected_fiber [T2Space Y] [Nontrivial Y]
    {f : Circle → Y} (hf : Continuous f) (hs : Function.Surjective f)
    (hm : ∀ y, IsPreconnected (f ⁻¹' {y})) :
    Nonempty (Y ≃ₜ Circle) := by
  sorry

/-! ## Layer 4: locally connected complete metric spaces -/

variable (X) in
/-- A completely metrizable, locally connected space is locally path-connected (§4.1). -/
theorem locallyPathConnectedSpace_of_isCompletelyMetrizableSpace [IsCompletelyMetrizableSpace X]
    [LocallyConnectedSpace X] : LocallyPathConnectedSpace X := by
  sorry

/-- **Arcwise connectedness.** Two distinct points of a connected, locally connected, completely
metrizable space are the ends of an arc (§4.2). -/
theorem exists_injective_path_of_isCompletelyMetrizableSpace [IsCompletelyMetrizableSpace X]
    [PreconnectedSpace X] [LocallyConnectedSpace X] {x y : X} (hxy : x ≠ y) :
    ∃ γ : Path x y, Function.Injective γ := by
  sorry

/-- A connected, locally connected, completely metrizable space that is irreducible between two
points is an arc with these ends (§4.2). -/
theorem exists_injective_path_range_eq_univ_of_forall_isClosed [IsCompletelyMetrizableSpace X]
    [PreconnectedSpace X] [LocallyConnectedSpace X] {x y : X} (hxy : x ≠ y)
    (h : ∀ k : Set X, IsClosed k → IsPreconnected k → x ∈ k → y ∈ k → k = univ) :
    ∃ γ : Path x y, Function.Injective γ ∧ range γ = univ := by
  sorry

/-- In a connected open subset of a locally connected, completely metrizable space, two distinct
points are the ends of an arc (§4.2). -/
theorem exists_injective_path_range_subset_of_isOpen [IsCompletelyMetrizableSpace X]
    [LocallyConnectedSpace X] {u : Set X} (hu : IsOpen u) (huc : IsPreconnected u) {x y : X}
    (hx : x ∈ u) (hy : y ∈ u) (hxy : x ≠ y) :
    ∃ γ : Path x y, Function.Injective γ ∧ range γ ⊆ u := by
  sorry

/-! ## Layer 5: dendrites -/

/-- A dendrite is a compact, connected, locally connected, metrizable space that contains no
simple closed curve (§5.1). -/
class DendriteSpace (X : Type*) [TopologicalSpace X] : Prop extends CompactSpace X,
    ConnectedSpace X, LocallyConnectedSpace X, MetrizableSpace X where
  /-- A dendrite contains no simple closed curve. -/
  not_isJordanCurve : ∀ c : Set X, ¬ TauCeti.IsJordanCurve c

/-- Being a dendrite is invariant under homeomorphisms (§5.1). -/
theorem _root_.Homeomorph.dendriteSpace [DendriteSpace X] (e : X ≃ₜ Y) : DendriteSpace Y := by
  sorry

variable (X) in
/-- A one-point space is a dendrite (§5.1). -/
theorem DendriteSpace.of_subsingleton [Subsingleton X] [Nonempty X] : DendriteSpace X := by
  sorry

/-- The unit interval is a dendrite (§5.1). -/
instance dendriteSpace_unitInterval : DendriteSpace unitInterval := by
  sorry

/-- A dendrite is completely metrizable (§5.1). -/
instance (priority := 100) DendriteSpace.isCompletelyMetrizableSpace [DendriteSpace X] :
    IsCompletelyMetrizableSpace X := by
  sorry

/-- A dendrite is locally path-connected (§5.1). -/
instance (priority := 100) DendriteSpace.locallyPathConnectedSpace [DendriteSpace X] :
    LocallyPathConnectedSpace X := by
  sorry

/-- A dendrite is path-connected (§5.1). -/
instance (priority := 100) DendriteSpace.pathConnectedSpace [DendriteSpace X] :
    PathConnectedSpace X := by
  sorry

/-- In a Hausdorff space without simple closed curves, two arcs with the same ends are equal as
sets (§5.2). -/
theorem range_eq_of_forall_not_isJordanCurve [T2Space X]
    (h : ∀ c : Set X, ¬ TauCeti.IsJordanCurve c) {x y : X} {γ δ : Path x y}
    (hγ : Function.Injective γ) (hδ : Function.Injective δ) : range γ = range δ := by
  sorry

/-- The arc between two points of a dendrite consists of its ends and the points that separate them
(§5.3). -/
theorem DendriteSpace.range_eq_setOf_separates [DendriteSpace X] {x y : X} {γ : Path x y}
    (hγ : Function.Injective γ) : range γ = {z | z = x ∨ z = y ∨ Set.Separates {z} x y} := by
  sorry

/-- A preconnected subset of a dendrite contains the arc between any two of its points (§5.3). -/
theorem DendriteSpace.range_subset_of_isPreconnected [DendriteSpace X] {s : Set X}
    (hs : IsPreconnected s) {x y : X} (hx : x ∈ s) (hy : y ∈ s) {γ : Path x y}
    (hγ : Function.Injective γ) : range γ ⊆ s := by
  sorry

/-- In a dendrite any intersection of preconnected sets is preconnected (§5.4). -/
theorem DendriteSpace.isPreconnected_sInter [DendriteSpace X] {S : Set (Set X)}
    (h : ∀ s ∈ S, IsPreconnected s) : IsPreconnected (⋂₀ S) := by
  sorry

/-- Every preconnected subset of a dendrite is locally connected (§5.4). -/
theorem DendriteSpace.locallyConnectedSpace_subtype [DendriteSpace X] {s : Set X}
    (hs : IsPreconnected s) : LocallyConnectedSpace s := by
  sorry

/-- Every subcontinuum of a dendrite is a dendrite (§5.4). -/
theorem DendriteSpace.subtype [DendriteSpace X] {k : Set X} (hkc : IsClosed k)
    (hk : IsConnected k) : DendriteSpace k := by
  sorry

/-- In a dendrite, the closure of a preconnected set meets a preconnected set disjoint from it in
at most one point (§5.5). -/
theorem DendriteSpace.subsingleton_closure_inter [DendriteSpace X] {s t : Set X}
    (hs : IsPreconnected s) (ht : IsPreconnected t) (hst : Disjoint s t) :
    (closure s ∩ t).Subsingleton := by
  sorry

/-- Every point of a dendrite has arbitrarily small connected open neighbourhoods with finite
frontier (§5.5). -/
theorem DendriteSpace.exists_isOpen_isConnected_finite_frontier [DendriteSpace X] {x : X}
    {w : Set X} (hw : w ∈ 𝓝 x) :
    ∃ v ⊆ w, IsOpen v ∧ IsConnected v ∧ x ∈ v ∧ (frontier v).Finite := by
  sorry

/-- A Hausdorff monotone image of a dendrite is a dendrite (§5.6). -/
theorem DendriteSpace.of_isPreconnected_fiber [DendriteSpace X] [T2Space Y]
    {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) (hm : ∀ y, IsPreconnected (f ⁻¹' {y})) : DendriteSpace Y := by
  sorry

/-! ## Layer 6: the order of a point, and characterisations of dendrites -/

/-- The point `x` has order at most `n`: it has arbitrarily small open neighbourhoods whose
frontier has at most `n` points (§6.1). -/
def HasMengerOrderLE (x : X) (n : ℕ) : Prop :=
  ∀ w ∈ 𝓝 x, ∃ v ⊆ w, IsOpen v ∧ x ∈ v ∧ (frontier v).encard ≤ n

/-- Order at most `n` implies order at most every larger number (§6.1). -/
theorem HasMengerOrderLE.mono {x : X} {m n : ℕ} (h : HasMengerOrderLE x m) (hmn : m ≤ n) :
    HasMengerOrderLE x n := by
  sorry

/-- The order of a point does not increase in a subspace (§6.1). -/
theorem HasMengerOrderLE.subtype {s : Set X} {x : s} {n : ℕ} (h : HasMengerOrderLE (x : X) n) :
    HasMengerOrderLE x n := by
  sorry

/-- In a regular space the order of a point is the same in an open subspace (§6.1). -/
theorem _root_.IsOpen.hasMengerOrderLE_subtype_iff [RegularSpace X] {u : Set X} (hu : IsOpen u)
    {x : u} {n : ℕ} : HasMengerOrderLE x n ↔ HasMengerOrderLE (x : X) n := by
  sorry

/-- The order of a point is invariant under homeomorphisms (§6.1). -/
theorem _root_.Homeomorph.hasMengerOrderLE_iff (e : X ≃ₜ Y) {x : X} {n : ℕ} :
    HasMengerOrderLE (e x) n ↔ HasMengerOrderLE x n := by
  sorry

/-- A point of a connected `T₁` space with more than one point does not have order `0` (§6.1). -/
theorem not_hasMengerOrderLE_zero [PreconnectedSpace X] [T1Space X] [Nontrivial X] (x : X) :
    ¬ HasMengerOrderLE x 0 := by
  sorry

/-- In a compact preconnected Hausdorff space the complement of a point of order at most `n` has at
most `n` components (§6.2). -/
theorem HasMengerOrderLE.enatCard_connectedComponents_le [CompactSpace X] [PreconnectedSpace X]
    [T2Space X]
    {x : X} {n : ℕ} (h : HasMengerOrderLE x n) :
    ENat.card (ConnectedComponents ({x}ᶜ : Set X)) ≤ n := by
  sorry

/-- **Order and components.** A point of a dendrite has order at most `n` if and only if its
complement has at most `n` components (§6.2). -/
theorem DendriteSpace.hasMengerOrderLE_iff [DendriteSpace X] {x : X} {n : ℕ} :
    HasMengerOrderLE x n ↔ ENat.card (ConnectedComponents ({x}ᶜ : Set X)) ≤ n := by
  sorry

/-- The points of order at most `1` of a dendrite are its non-cut points (§6.3). -/
theorem DendriteSpace.hasMengerOrderLE_one_iff_isPreconnected [DendriteSpace X] {x : X} :
    HasMengerOrderLE x 1 ↔ IsPreconnected ({x}ᶜ : Set X) := by
  sorry

/-- The points of order at most `1` of a dendrite are those that are interior to no arc (§6.3). -/
theorem DendriteSpace.hasMengerOrderLE_one_iff_forall_path [DendriteSpace X] {x : X} :
    HasMengerOrderLE x 1 ↔
      ∀ (a b : X) (γ : Path a b), Function.Injective γ → x ∈ range γ → x = a ∨ x = b := by
  sorry

variable (X) in
/-- A dendrite with more than one point has two end points (§6.3). -/
theorem DendriteSpace.exists_ne_hasMengerOrderLE_one [DendriteSpace X] [Nontrivial X] :
    ∃ x y : X, x ≠ y ∧ HasMengerOrderLE x 1 ∧ HasMengerOrderLE y 1 := by
  sorry

variable (X) in
/-- **Branch points.** A dendrite has only countably many points of order greater than `2`
(§6.3). -/
theorem DendriteSpace.countable_setOf_not_hasMengerOrderLE_two [DendriteSpace X] :
    {x : X | ¬ HasMengerOrderLE x 2}.Countable := by
  sorry

/-- **Dendrites by separation.** A metric continuum is a dendrite if and only if every two points
are separated by a third (§6.4). -/
theorem dendriteSpace_iff_forall_exists_separates [CompactSpace X] [ConnectedSpace X]
    [MetrizableSpace X] :
    DendriteSpace X ↔ ∀ x y : X, x ≠ y → ∃ z, Set.Separates {z} x y := by
  sorry

/-- **Dendrites by intersections.** A metric continuum is a dendrite if and only if every two
preconnected subsets have a preconnected intersection (§6.4). -/
theorem dendriteSpace_iff_forall_isPreconnected_inter [CompactSpace X] [ConnectedSpace X]
    [MetrizableSpace X] :
    DendriteSpace X ↔
      ∀ s t : Set X, IsPreconnected s → IsPreconnected t → IsPreconnected (s ∩ t) := by
  sorry

/-- **Dendrites by cut points and end points.** A metric continuum is a dendrite if and only if
every point is a cut point or has order at most `1` (§6.4). -/
theorem dendriteSpace_iff_forall_not_isPreconnected_or_hasMengerOrderLE_one [CompactSpace X]
    [ConnectedSpace X] [MetrizableSpace X] :
    DendriteSpace X ↔ ∀ x : X, ¬ IsPreconnected ({x}ᶜ : Set X) ∨ HasMengerOrderLE x 1 := by
  sorry

/-- A locally connected metric continuum is a dendrite if and only if arcs are determined by their
ends (§6.5). -/
theorem dendriteSpace_iff_forall_range_eq [CompactSpace X] [ConnectedSpace X]
    [LocallyConnectedSpace X] [MetrizableSpace X] :
    DendriteSpace X ↔ ∀ (x y : X) (γ δ : Path x y),
      Function.Injective γ → Function.Injective δ → range γ = range δ := by
  sorry

/-- A locally connected metric continuum is a dendrite if and only if it is hereditarily
unicoherent: every two closed preconnected sets have a preconnected intersection (§6.5). -/
theorem dendriteSpace_iff_forall_isClosed_isPreconnected_inter [CompactSpace X] [ConnectedSpace X]
    [LocallyConnectedSpace X] [MetrizableSpace X] :
    DendriteSpace X ↔ ∀ s t : Set X, IsClosed s → IsClosed t → IsPreconnected s →
      IsPreconnected t → IsPreconnected (s ∩ t) := by
  sorry

end TauCetiRoadmap.CutPointsAndDendrites

end
